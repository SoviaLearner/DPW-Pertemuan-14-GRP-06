# Panduan Port PostgreSQL GRP-06

Jika komputer memiliki PostgreSQL Windows yang sudah memakai port `5432`,
CampusFlow memakai port host `55432` untuk koneksi dari PowerShell.

- Koneksi dari komputer: `127.0.0.1:55432`
- Koneksi antarkontainer Docker: `postgres:5432`
- Database eksperimen: `warehouse_exp_db`
- User eksperimen: `warehouse_user`

Tes koneksi dari folder proyek:

```powershell
python -c "import psycopg2; c=psycopg2.connect(host='127.0.0.1', port=55432, dbname='warehouse_exp_db', user='warehouse_user', password='warehouse_secret123'); print('POSTGRES_HOST_LOGIN_OK'); c.close()"
```

Jangan mengubah `POSTGRES_PORT=5432` di `.env` karena nilai tersebut dipakai
oleh layanan Docker untuk berkomunikasi melalui jaringan internal.
