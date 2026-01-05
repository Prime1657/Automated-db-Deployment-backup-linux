# Automated Database Deployment and Backup System (Linux + SQL)

## Project Overview
This project automates database deployment and backup operations using Linux shell scripting and SQL.
It simulates real-world DevOps database automation without using cloud tools.

## Technologies Used
- Linux (Ubuntu / WSL)
- Bash Shell Scripting
- MySQL
- SQL
- Cron Jobs
- Mailutils (Email Alerts)

## Features
- Automated database schema deployment
- Scheduled database backups using cron
- Timestamped backup files
- Logging of deployment and backup status
- Email notification on failure

## Project Structure
scripts/  → Bash automation scripts  
sql/      → Database schema  
logs/     → Log files  

## How It Works
1. `deploy_db.sh` deploys schema using MySQL
2. `backup_db.sh` takes scheduled backups using `mysqldump`
3. Cron automates execution
4. Logs and email alerts track success/failure

## How to Run
```bash
chmod +x scripts/*.sh
./scripts/deploy_db.sh
./scripts/backup_db.sh


