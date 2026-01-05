# backup_db.sh
#!/bin/bash

DB_NAME="my_project_db"
DB_USER="deploy_user"
DB_PASS="Chimu@1657"
BACKUP_DIR="/var/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

mkdir -p $BACKUP_DIR
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_backup_$TIMESTAMP.sql"

echo "Starting database backup..."
mysqldump -u $DB_USER -p$DB_PASS $DB_NAME > $BACKUP_FILE
echo "Backup completed: $BACKUP_FILE"

if ! mysqldump -u $DB_USER -p$DB_PASS $DB_NAME > $BACKUP_FILE 2>> $LOG_FILE; then
    echo "Backup failed at $(date). Check logs for details." | mail -s "Database Backup Failed" $EMAIL
    exit 1
fi
