# Day 01 — Linux Command Notes (2026-12-26)

## Basic Navigation & File Commands

| Command | Description | Example |
| --- | --- | --- |
| `pwd` | Print working directory (current path) | `pwd` |
| `ls` | List files and folders (`-la` shows hidden files & details) | `ls -la` |
| `cd` | Change directory | `cd sql` / `cd ..` |
| `mkdir` | Create a new directory | `mkdir notes` |
| `touch` | Create an empty file (or update timestamp) | `touch myfile.txt` |
| `cat` | Display file contents | `cat day01-commands.md` |
| `cp` | Copy files or directories (`-r` for folders) | `cp a.txt b.txt` |
| `mv` | Move or rename files | `mv old.txt new.txt` |
| `rm` | Remove files (`-r` for folders) | `rm temp.txt` |
| `clear` | Clear the terminal screen (shortcut: `Ctrl + L`) | `clear` |

## Key Concepts
- **Absolute path:** Starts from root `/` (e.g., `/home/user/notes.txt`).
- **Relative path:** Starts from the current directory (e.g., `./notes.txt` or `../sql/`).
