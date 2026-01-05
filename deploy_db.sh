#!/bin/bash
DB_NAME="my_project_db"
DB_USER="deploy_user"
DB_PASS="Chimu@1657"
LOG_FILE="/var/log/db_deploy.log"
EMAIL="yogeshwarshinde157@gmail.com"

echo "Deployment started at $(date)" >> $LOG_FILE

# Execute deployment
if ! mysql -u $DB_USER -p$DB_PASS $DB_NAME < schema.sql 2>> $LOG_FILE; then
    echo "Deployment failed at $(date). Check logs for details." | mail -s "Database Deployment Failed" $EMAIL
    exit 1
fi

echo "Deployment completed successfully at $(date)" >> $LOG_FILE
