# Linux Basics Practical Assignment

**Submitted by:** Kajal Shukla  
**Environment:** Ubuntu 26.04.1 LTS on Windows Subsystem for Linux 2 (WSL 2)

## Overview

This project documents seven Linux command-line practicals:

1. Create a directory and file; rename the file with `mv`.
2. View `/etc/passwd` using `cat`, `head` and `tail`; count lines with `wc -l`.
3. Search for `root` using `grep`.
4. Compress and extract a directory using `zip` and `unzip`.
5. Download a text file using `wget`.
6. Set read-only permissions using `chmod 444`.
7. Set and verify an environment variable using `export`, `echo` and `printenv`.

## Project structure

```text
Linux_Basics_Kajal_Shukla/
├── Documentation/
│   └── Linux_Basics_Documentation.docx
├── GitHub_Link.txt
├── GITHUB_SETUP.md
├── README.md
├── Screenshots/
├── Source_Code/
│   ├── commands.txt
│   └── linux_basics.sh
├── robots.txt
├── sample.txt
├── secure.txt
├── test_dir/
│   └── renamed_example.txt
├── test_dir.zip
└── unzipped_dir/
    └── test_dir/
        └── renamed_example.txt
```

## Prerequisites

Ubuntu on WSL 2, plus `zip`, `unzip` and `wget`. Install the utilities with:

```bash
sudo apt update
sudo apt install zip unzip wget -y
```

The `tree` command is optional for visual directory verification. Install it with `sudo apt install tree -y`.

## Run the practical script

From the project root:

```bash
bash Source_Code/linux_basics.sh
```

The script uses the project directory for its generated archive and sample download. It creates the permission-test file in the Linux home directory (`$HOME/secure.txt`) so that the `chmod 444` result can be verified on the native Linux filesystem. The environment variable is exported for the script and its child process; it does not persist in the calling terminal after the script exits.

## Evidence

The `Screenshots/` directory contains terminal captures for the seven exercises. The Word document in `Documentation/` explains each task and embeds these screenshots.

## GitHub repository

The GitHub repository URL has **not yet been supplied**. Create a public repository (suggested name: `linux-basics-practical`), push this folder, then replace the pending value in `GitHub_Link.txt` with the actual repository URL before submitting.

Suggested commands after creating an empty GitHub repository:

```bash
git init
git add .
git commit -m "Add Linux basics practical assignment"
git branch -M main
git remote add origin https://github.com/<YOUR_GITHUB_USERNAME>/linux-basics-practical.git
git push -u origin main
```

Replace the placeholder username and URL with your real GitHub details. Do not submit the placeholder as the repository link.
