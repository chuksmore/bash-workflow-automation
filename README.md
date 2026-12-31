# Bash Workflow Automation Tool

## Project Overview

This project demonstrates a Bash-based file organization workflow. It automatically processes files from a designated source directory, identifies file types, and moves files into appropriate destination folders.

## Features

- Creates destination directories automatically.
- Organizes files based on their extensions.
- Supports text, CSV, Markdown, and log files.
- Records workflow activities with timestamps.
- Prevents existing files from being overwritten.
- Reports workflow completion and processing errors.

## Technologies Used

- Bash
- Git Bash
- Windows
- Visual Studio Code

## Project Structure

```text
bash-workflow-automation/
├── organize_files.sh
├── README.md
├── workflow.log
├── sample_files/
└── organized_files/
    ├── text/
    ├── csv/
    ├── markdown/
    ├── logs/
    └── other/
```

## How to Run

1. Install Git for Windows.
2. Open the project directory in VS Code.
3. Open a Git Bash terminal.
4. Execute:

```bash
bash organize_files.sh
```

5. Review the organized files and `workflow.log`.

## Testing

The workflow was tested with sample text, CSV, Markdown, and log files. The script successfully organized the files into their corresponding directories.

## Project Type

Independent technical portfolio project.