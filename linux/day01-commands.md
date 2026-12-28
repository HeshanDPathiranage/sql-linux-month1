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




# Day 01 — Linux Command Notes (2026-12-28)

## Keywords & Flags Breakdown

| Command / Flag | Full Form / Meaning | What It Does | Example |
| --- | --- | --- | --- |
| `pwd` | Print Working Directory | Shows the full path of your current folder | `pwd` |
| `ls` | List | Lists files and folders in a directory | `ls sql/` |
| `ls -la` | `-l` (long) + `-a` (all) | Shows permissions, owner, size, date, and hidden files (`.` / `..`) | `ls -la sql/` |
| `cd` | Change Directory | Moves into another folder (space required before `..`) | `cd ~/linux-day1-lab` / `cd ..` |
| `mkdir` | Make Directory | Always creates a **folder**, even if the name ends in `.sql` or `.txt` | `mkdir backup` |
| `mkdir -p` | `-p` (parents) | Creates missing parent folders automatically; no error if folder exists | `mkdir -p ~/linux-day1-lab/sql/notes` |
| `touch` | Touch | Creates an empty file (or updates modified time); does not create folders | `touch sql/day01.sql temp.txt` |
| `cp` | Copy | Copies a file from `<source>` to `<destination>` | `cp sql/day01.sql backup/day01_copy.sql` |
| `cp -r` | `-r` (recursive) | Copies a **folder** and everything inside it | `cp -r sql/notes backup/` |
| `mv` | Move | Moves and/or renames files and folders | `mv sql/day01.sql sql/dvdrental.sql` |
| `rm` | Remove | Permanently deletes a **file** (no Trash / Recycle Bin) | `rm sql/notes/old_temp.txt` |
| `rm -r` | `-r` (recursive) | Permanently deletes a **folder** and everything inside it | `rm -r backup` |
| `cat` | Concatenate | Prints file contents in the terminal | `cat day01-commands.md` |
| `clear` | Clear | Clears the terminal screen (`Ctrl + L`) | `clear` |

## Important Symbols

| Symbol | Meaning | Example |
| --- | --- | --- |
| `~` | Home directory (`/home/heshan`) | `~/linux-day1-lab` |
| `/` | Root directory (top of OS) or folder separator | `/dvdrental.sql` (root) vs `sql/dvdrental.sql` (relative) |
| `.` | Current directory | `ls -la .` |
| `..` | Parent directory (one level up) | `cd ..` |
| `#` | Comment (ignored by terminal) | `# create empty files` |
| `space` | Separates command, flags, and multiple arguments | `touch a.txt b.txt` (creates 2 separate files) |
| `d` vs `-` | First character in `ls -la` permissions (`d` = directory, `-` = file) | `drwxrwxr-x` (folder), `-rw-rw-r--` (file) |

## Day 01 Lab Commands Sequence

    # 1. Move into the lab workspace
    cd ~/linux-day1-lab
    pwd

    # 2. Clean up mistyped files/folders created in Home
    rm ~/temp.txt ~/tempt.txt temp.text
    rm -r ~/sql

    # 3. Create day01.sql file inside sql/ and verify
    touch sql/day01.sql
    ls -la sql/

    # 4. Copy file and copy folder recursively
    cp sql/day01.sql backup/day01_copy.sql
    cp -r sql/notes backup/
    ls -la backup/

    # 5. Rename and move files
    mv sql/day01.sql sql/dvdrental.sql
    mv temp.txt sql/notes/old_temp.txt
    ls -la sql/ sql/notes/

    # 6. Delete file and delete backup folder recursively
    rm sql/notes/old_temp.txt
    rm -r backup
    ls -la sql/ sql/notes/

## Practical Lessons from Lab (Errors & Fixes)
- **Space instead of `/`:** `touch linux-day1-lab temp.txt` treats them as two separate arguments and creates `temp.txt` in the current folder instead of inside `linux-day1-lab/`.
- **Exact extensions matter:** `temp.txt` and `temp.text` are treated as two different files.
- **Space after `cd`:** `cd..` gives `command not found`; always type `cd ..`.
- **Missing `-r` flag:** `cp` skips directories (`omitting directory`) and `rm` refuses to delete them unless `-r` is added.
- **`mkdir` vs `touch`:** `mkdir -p ~/sql/sql-day01/day01.sql` creates a *folder* named `day01.sql`, not a file. Use `touch` for files.
- **Wrong directory / missing `~`:** Always check the terminal prompt (`~$` vs `~/linux-day1-lab$`). Starting a path with `/` without `~` (e.g., `/linux-day1-lab/...`) looks in the OS root, not `/home/heshan`.
- **`Permission denied` on `mv`:** Writing `mv sql/day01.sql /dvdrental.sql` tries to move the file to OS root (`/`). Remove the leading `/` and keep the folder name (`sql/dvdrental.sql`) — do not use `sudo`.
- **Moving out by mistake:** `mv sql/day01.sql dvdrental.sql` drops `sql/` from the destination, so it renames *and* moves the file out into the current folder (`~/linux-day1-lab/`).
- **Avoid typos:** Press `Tab` after typing the first 2–3 letters of a file or folder name to auto-complete it (prevents typos like `bacukup`, `dvdrentail`, `tempt.txt`).
- **Safety check:** `rm` and `rm -r` bypass Trash permanently — run `pwd` and `ls` before deleting.
