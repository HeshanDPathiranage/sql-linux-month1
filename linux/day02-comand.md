# Linux CLI Practice — File Editing, Viewing & Inspection

## Environment
- **OS:** Ubuntu Linux (VMware VM — `heshan-VMware-Virtual-Platform`)
- **Working Directory:** `~/linux-day2-lab`
- **Date:** December 31, 2026

---

## Commands Practiced

| Command | Example Run | Purpose / Result |
|---------|-------------|------------------|
| `mkdir -p` | `mkdir -p ~/linux-day2-lab` | Creates directory (and parent directories if missing) |
| `cd` | `cd ~/linux-day2-lab/` | Changes current working directory into the lab folder |
| `nano` | `nano notes.txt` | Opens terminal text editor to create/edit `notes.txt` |
| `seq` + `>` | `seq 1 30 > numbers.txt` | Generates numbers 1–30 and redirects output into `numbers.txt` |
| `cat` | `cat notes.txt` | Prints entire contents of a small file to the terminal |
| `head` | `head -n 5 numbers.txt` | Displays the first 5 lines (`1`–`5`) |
| `less` | `less numbers.txt` | Views longer files page by page (`q` to quit) |
| `tail` | `tail -n 5 numbers.txt` | Displays the last 5 lines (`26`–`30`) |
| `ls -la` | `ls -la` | Lists all files (including hidden `.` and `..`) with permissions, owner, size, and timestamps |

---

## Terminal Workflow

```bash
mkdir -p ~/linux-day2-lab
cd ~/linux-day2-lab/
nano notes.txt              # Save: Ctrl + O → Enter | Exit: Ctrl + X
seq 1 30 > numbers.txt
cat notes.txt
head -n 5 numbers.txt
less numbers.txt            # Press 'q' to exit
tail -n 5 numbers.txt
ls -la
