# Guide summary and screenshot evidence checklist

## 1. Linux server preparation
Run in the MobaXterm SSH terminal:
```bash
cat /etc/os-release
hostname
hostnamectl
hostname -I
ip addr
lscpu
free -h
df -h
lsblk
sudo dnf update -y
```

## 2. Install PostgreSQL 17
```bash
sudo dnf list postgresql17*
sudo dnf install -y postgresql17 postgresql17-server
psql --version
```

## 3. Initialize and start the database service
Initialize only once on a new, empty cluster:
```bash
sudo postgresql-setup --initdb
sudo systemctl enable --now postgresql
sudo systemctl status postgresql
ps -ef | grep '[p]ostgres'
sudo systemctl is-enabled postgresql
```

## 4. Verify using psql
```bash
sudo -iu postgres psql
```
Then:
```sql
SELECT version();
\l
\du
\conninfo
\q
```

## 5. Locate configuration files
```bash
sudo -iu postgres psql -c "SHOW config_file;"
sudo -iu postgres psql -c "SHOW hba_file;"
sudo -iu postgres psql -c "SHOW ident_file;"
```
- postgresql.conf: main server settings such as port, memory and connection limits.
- pg_hba.conf: client authentication rules.
- pg_ident.conf: maps operating-system usernames to PostgreSQL usernames for supported authentication methods.

## Evidence to capture
1. AWS EC2 instance details (hide account-sensitive information).
2. Successful MobaXterm SSH connection (hide sensitive details).
3. OS, hostname, IP, CPU, RAM and disk outputs.
4. PostgreSQL package installation and psql version.
5. PostgreSQL service active/running and process list.
6. psql SELECT version(), \l, \du and \conninfo.
7. SHOW config_file, SHOW hba_file and SHOW ident_file outputs.

Use Windows Snipping Tool or Win+Shift+S. Save your own current screenshots in screenshots/evidence/. Reference images are examples only, not proof of your own execution.
