
#!/usr/bin/env bash

# Bash Workflow Automation Tool
# Organizes sample files by file type.

set -u

# Locate the project directory.
PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

SOURCE_DIR="$PROJECT_DIR/sample_files"
OUTPUT_DIR="$PROJECT_DIR/organized_files"
LOG_FILE="$PROJECT_DIR/workflow.log"

# Write a message to the log and terminal.
log_message() {
    local message="$1"
    printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$message" \
        | tee -a "$LOG_FILE"
}

# Check that the sample folder exists.
if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "Error: Sample folder not found: $SOURCE_DIR"
    exit 1
fi

# Create destination folders.
mkdir -p "$OUTPUT_DIR"/{text,csv,markdown,logs,other}

log_message "Workflow started."

# Process files in the sample folder.
for file in "$SOURCE_DIR"/*; do

    # Skip if there are no files to process.
    [[ -f "$file" ]] || continue

    filename="$(basename "$file")"
    extension="${filename##*.}"

    case "${extension,,}" in
        txt)
            destination="$OUTPUT_DIR/text"
            ;;
        csv)
            destination="$OUTPUT_DIR/csv"
            ;;
        md)
            destination="$OUTPUT_DIR/markdown"
            ;;
        log)
            destination="$OUTPUT_DIR/logs"
            ;;
        *)
            destination="$OUTPUT_DIR/other"
            ;;
    esac

    # Avoid overwriting an existing file.
    if [[ -e "$destination/$filename" ]]; then
        log_message "Skipped existing file: $filename"
        continue
    fi

    if mv -- "$file" "$destination/"; then
        log_message "Organized: $filename"
    else
        log_message "ERROR: Could not organize $filename"
    fi

done

log_message "Workflow completed."
