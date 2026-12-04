# Linux Automated Backup to Google Drive

A Bash automation script that organizes files into categorized directories, synchronizes them locally using `rsync`, and uploads them to Google Drive using `rclone`.

## Features

- Organizes documents, images, and screenshots.
- Synchronizes files using `rsync`.
- Uploads files to Google Drive using `rclone`.
- Supports automatic scheduling with cron.
- Supports execution logs.

## Requirements

- Linux
- `rsync`
- `rclone`
- Google Drive account

## Installation

Clone the repository:

```bash
git https://github.com/mehdixx593-rgb/automatic-backup.git
cd YOUR_PROJECT_DIRECTORY(you have to create your own)
```

Install dependencies (Debian/Kali/Ubuntu):

```bash
sudo apt update
sudo apt install rsync
```

Install [rclone](https://rclone.org/install/):

```bash
sudo apt install rclone
```

Make the script executable:

```bash
chmod +x sync.sh
```

## Google Drive Configuration

This project uses rclone to connect to Google Drive.

Start configuration:

```bash
rclone config
```

1. Select `n` to create a new remote.
2. Enter `googledrive` as the remote name.
3. Select Google Drive as the storage provider.
4. Follow the authentication instructions.
5. Save the configuration.

Verify the connection:

```bash
rclone listremotes
rclone lsd googledrive:
```

Create the destination folder:

```bash
rclone mkdir googledrive:Backup
```

The remote name must match the name configured in rclone.

## Configuration

Configure the source and local synchronization directories in `sync.sh`.

Example:

```bash
DIR="$HOME/backup"
DRIVE_DIR="$HOME/drive"
```

- `DIR`: Directory containing files to organize.
- `DRIVE_DIR`: Local synchronization destination.

The Google Drive destination is:

```text
googledrive:Backup
```

Update these paths to match your environment.

## Usage

Run the script manually:

```bash
./sync.sh
```

Upload files using rclone:

```bash
rclone copy "$DRIVE_DIR/" googledrive:Backup --update
```

Preview an upload without transferring files:

```bash
rclone copy "$DRIVE_DIR/" googledrive:Backup --update --dry-run
```

**Note:** `rclone copy` does not delete unrelated files in the destination. `--update` skips files when the destination copy is newer.

## Automatic Scheduling with Cron

Open your crontab:

```bash
crontab -e
```

Add this entry to run the script every Monday at 5:00 AM:

```cron
0 5 * * 1 /absolute/path/to/sync.sh >> /absolute/path/to/sync.log 2>&1
```

Cron schedule format:

```text
minute hour day-of-month month day-of-week
```

Examples:

| Schedule | Description |
|---|---|
| `0 5 * * 1` | Every Monday at 5:00 AM |
| `0 8 * * *` | Every day at 8:00 AM |
| `*/10 * * * *` | Every 10 minutes |
| `30 2 * * *` | Every day at 2:30 AM |

Check scheduled jobs:

```bash
crontab -l
```

Check cron service:

```bash
systemctl status cron
```

For Ethiopian local time, configure the system timezone:

```bash
sudo timedatectl set-timezone Africa/Addis_Ababa
```

Cron uses the system's configured local timezone unless explicitly configured otherwise.

## Logs

The cron entry stores standard output and errors in `sync.log`.

View the log:

```bash
cat sync.log
```

Monitor it:

```bash
tail -f sync.log
```

## Important Notes

- Run the script manually before scheduling it.
- Cron must run under the same user whose rclone configuration contains the Google Drive remote.
- Use absolute paths in scheduled scripts.
- The file organizer uses `mv`, which moves files rather than copying them.
- Keep your rclone configuration and authentication credentials private.
- Never commit credentials, tokens, or private backup data to GitHub.

## Technologies

- Bash
- Linux
- find
- rsync
- rclone
- cron
- Google Drive
