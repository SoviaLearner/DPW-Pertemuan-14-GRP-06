<#[
.SYNOPSIS
    Menjalankan C01-C04 individu Sovia di folder terisolasi lalu membuat laporan + evidence PNG.
#>
[CmdletBinding()]
param(
    [ValidatePattern("^GRP-0[1-7]$")]
    [string]$GroupId = "GRP-06",
    [ValidateSet("M1","M2","M3","M4")]
    [string]$MemberId = "M1",
    [string]$StudentId = "3324600007",
    [string]$StudentName = "Sovia Wahyuningtyas",
    [switch]$SkipExperiments
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$UasRoot = Split-Path -Parent $ScriptDir
$RepoRoot = Split-Path -Parent $UasRoot
$Dataset = Join-Path $UasRoot "01-ENVIRONMENT\generated\$GroupId\${GroupId}_DS-$GroupId.csv"
$IndRoot = Join-Path $UasRoot "INDIVIDUAL-CHALLENGES"

if (-not (Test-Path $Dataset)) {
    throw "Dataset tidak ditemukan: $Dataset"
}

function Invoke-PythonExperiment {
    param([string]$Scenario, [int]$Repetitions, [string]$OutputRoot, [switch]$Resume)
    $args = @(
        "-m", "experiments.run_experiment",
        "--group-id", $GroupId,
        "--dataset-path", $Dataset,
        "--scenario", $Scenario,
        "--repetitions", "$Repetitions",
        "--mode", "validation",
        "--output-root", $OutputRoot,
        "--member-id", $MemberId
    )
    if ($Resume) { $args += "--resume" }
    Push-Location $RepoRoot
    try {
        & python @args
        if ($LASTEXITCODE -ne 0) { throw "Experiment $Scenario gagal dengan exit code $LASTEXITCODE" }
    } finally { Pop-Location }
}

if (-not $SkipExperiments) {
    Write-Host "[C01] E1 Accuracy + E3 Consistency" -ForegroundColor Cyan
    Invoke-PythonExperiment "E1" 1 (Join-Path $IndRoot "C01-FAULT-DIAGNOSIS\work") -Resume
    Invoke-PythonExperiment "E3" 1 (Join-Path $IndRoot "C01-FAULT-DIAGNOSIS\work") -Resume

    Write-Host "[C02] Preflight dan E0 recovery terisolasi" -ForegroundColor Cyan
    $c02Preflight = Join-Path $IndRoot "C02-PIPELINE-RECOVERY\preflight_before"
    & powershell -ExecutionPolicy Bypass -File (Join-Path $ScriptDir "uas-preflight.ps1") -CheckDocker -StudentUasRoot $c02Preflight
    if ($LASTEXITCODE -ne 0) { throw "Preflight C02 gagal" }
    $c02Work = Join-Path $IndRoot "C02-PIPELINE-RECOVERY\work"
    Invoke-PythonExperiment "E0" 5 $c02Work -Resume
    $run04Manifest = Join-Path $c02Work "$GroupId\SCN-E0-BASE\run_04\run_manifest.json"
    if (Test-Path $run04Manifest) { Remove-Item -LiteralPath $run04Manifest -Force }
    Invoke-PythonExperiment "E0" 5 $c02Work -Resume

    Write-Host "[C03] E2 Completeness + E4 Timeliness" -ForegroundColor Cyan
    $c03Work = Join-Path $IndRoot "C03-DATA-QUALITY-TRADEOFF\work"
    Invoke-PythonExperiment "E2" 5 $c03Work -Resume
    Invoke-PythonExperiment "E4" 5 $c03Work -Resume

    Write-Host "[C04] Reproducibility Seed A dan Seed B" -ForegroundColor Cyan
    $c04 = Join-Path $IndRoot "C04-REPRODUCIBILITY"
    $cfgPath = Join-Path $UasRoot "config\group_config.json"
    $seedBPath = Join-Path $c04 "seedB_config.json"
    $cfg = Get-Content $cfgPath -Raw | ConvertFrom-Json
    $cfg.generation_seed = [int]$cfg.generation_seed + 100
    $cfg | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $seedBPath -Encoding utf8
    $generator = Join-Path $ScriptDir "uas-generate-data.ps1"
    foreach ($pair in @(
        @{ Config=$cfgPath; Out=(Join-Path $c04 "run_seedA_1") },
        @{ Config=$cfgPath; Out=(Join-Path $c04 "run_seedA_2") },
        @{ Config=$seedBPath; Out=(Join-Path $c04 "run_seedB") }
    )) {
        $existing = Get-ChildItem -LiteralPath $pair.Out -Filter "*dataset_manifest.json" -File -ErrorAction SilentlyContinue
        if (-not $existing) {
            & powershell -ExecutionPolicy Bypass -File $generator -GroupConfigPath $pair.Config -OutputDir $pair.Out
            if ($LASTEXITCODE -ne 0) { throw "Generator C04 gagal untuk $($pair.Out)" }
        }
    }
}

Write-Host "[REPORT] Membuat laporan Markdown dan evidence PNG..." -ForegroundColor Cyan
Push-Location $RepoRoot
try {
    & python (Join-Path $ScriptDir "sovia-individual-report.py") `
        --group-id $GroupId --member-id $MemberId --student-id $StudentId `
        --student-name $StudentName --uas-root $UasRoot
    if ($LASTEXITCODE -ne 0) { throw "Analyzer laporan gagal" }
} finally { Pop-Location }

Write-Host "[VERIFY] Memeriksa kelengkapan individual evidence..." -ForegroundColor Cyan
& powershell -ExecutionPolicy Bypass -File (Join-Path $ScriptDir "uas-collect-individual.ps1") `
    -GroupId $GroupId -StudentId $StudentId
if ($LASTEXITCODE -ne 0) { throw "Verifikasi/package individual belum lengkap" }

Write-Host "[DONE] Individual Sovia selesai." -ForegroundColor Green
Write-Host "Laporan: $IndRoot\INDIVIDUAL-SUMMARY.md"
Write-Host "Evidence PNG: $IndRoot\C01-FAULT-DIAGNOSIS, ... , C04-REPRODUCIBILITY"
Write-Host "ZIP: $UasRoot\submissions\${GroupId}_${StudentId}_INDIVIDUAL_CHALLENGE.zip"
