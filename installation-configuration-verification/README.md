# PostgreSQL Installation, Configuration & Verification on Linux Server

Beginner-to-intermediate practical using AWS EC2, Amazon Linux 2023, MobaXterm and PostgreSQL 17.

## Practical tasks
1. Prepare the Linux server and record OS, hostname, IP, CPU, RAM and disk information.
2. Install PostgreSQL 17 using Amazon Linux 2023 packages.
3. Initialize a new cluster, enable/start PostgreSQL and verify its service/process.
4. Connect with psql and inspect server version, databases, roles and connection details.
5. Locate and explain postgresql.conf, pg_hba.conf and pg_ident.conf.

## Repository contents
- `commands/task1-linux-checks.sh`: read-only Linux inventory checks.
- `commands/task2-5-postgresql-commands.txt`: installation, service, psql and configuration commands.
- `notebooks/PostgreSQL_Project_Overview.ipynb`: notebook for Google Colab or Kaggle.
- `docs/guide-content.md`: practical guide summary and screenshot checklist.
- `screenshots/evidence/README.md`: instructions for adding your own evidence.

The editable Word guide and ZIP package are available as downloadable files in the ChatGPT conversation where this repository was prepared. Add the Word file under `docs/` and your own screenshots under `screenshots/evidence/` after downloading them.

## Quick start (Amazon Linux 2023)
```bash
cat /etc/os-release
hostname
hostname -I
lscpu
free -h
df -h
sudo dnf update -y
sudo dnf list postgresql17*
sudo dnf install -y postgresql17 postgresql17-server
psql --version
sudo postgresql-setup --initdb
sudo systemctl enable --now postgresql
sudo systemctl status postgresql
sudo -iu postgres psql
```

Inside psql:
```sql
SELECT version();
\l
\du
\conninfo
\q
```

Configuration file paths:
```bash
sudo -iu postgres psql -c "SHOW config_file;"
sudo -iu postgres psql -c "SHOW hba_file;"
sudo -iu postgres psql -c "SHOW ident_file;"
```

## Security rules
- Allow inbound SSH TCP 22 from **My IP** only.
- Do not use an inbound rule allowing all traffic from the internet.
- Keep PostgreSQL port 5432 private for this local-server practical.
- Never commit .pem keys, passwords, AWS access keys, tokens or unredacted connection strings.
- Screenshots in your evidence folder must be your own current lab output. Do not present reference images as proof.

## Screenshot checklist
EC2 instance details; MobaXterm SSH session (hide sensitive details); Linux system information; PostgreSQL installation/version; service status; psql version/databases/roles/connection; configuration file paths.

## Important
Run the Linux commands on your EC2 instance through MobaXterm. Colab and Kaggle notebooks are documentation/learning environments; they do not host this EC2 PostgreSQL server.
