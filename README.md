# Backup Script

A Bash script that compresses a folder into a timestamped .tar.gz archive.

## Usage
./backup.sh source_folder backup_folder

## What it does
- Checks that the source folder exists
- Creates the backup folder if needed
- Creates a compressed archive named with the current date and time
- Writes SUCCESS or FAILED to backup.log

## Error handling
- Missing arguments: prints usage and exits
- Source not found: prints an error and exits
- tar failure: logs FAILED and exits with code 1
