#!/bin/bash
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

SOURCE="$HOME/backup-system/source"
BACKUP_DIR="$HOME/backup-system/backups/
$DATE"
LOGFILE="$HOME/backup-system/logs/
backup_$DATE.log"

mkdir -p "$SOURCE"
mkdir -p "$BACKUP_DIR"
mkdir -p "$(dirname $LOGFILE)"

echo "=======Backup dimulai: $DATE==========" | tee -a
 "$LOGFILE"

if cp -r "$SOURCE"/* "$BACKUP_DIR/" 2>>"$LOGFILE"; then
echo "Backup Berhasil Disimpan di:$BACKUP_DIR" | tee -a "$LOGFILE"
else
echo "backup gagal!" | tee -a 
"$LOGFILE"
fi

echo "===== BACKUP SELESAI: $DATE =====" | tee -a "$LOGFILE"

