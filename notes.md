# sysadmin lab notes

## week 1


### Problem: shared directory file had the wrong group
-**Symptom:** alice's files were not editable by bob
- **Diagnosis: ran 'ls -l /srv/devshare' and saw group 'alice'
- **Root cause: ** setgit bit was not set on the directory
- **Fix: ** 'chmod 2770 /srv/devshare' so new files inherit group 'developers'

### Problem systemctl restart nginx failed
- **Sysptom:** "Unit nginx.service could not be found"
- **Diagnosis:** 'rpm -q nginx' showed the package was not installed
- **Root cause:** install nginx failed before / could be not registered /no internet
- **Fix:** I installed the nginx again

### Problem: carol could run any sudo commend
- **Symptom:** 'sudo systemctl stop nginx' worked for carol, but it should have been denied
- **Diagonsis:** 'sudo -l -U carol' showed full access; found a broad rule in /etc/sudoers
- **Root cause:** carol was added as a superuser in the main sudoers file, overriding the restricted rule
- **Fix:** removed the broad rule with editing /etc/sudoers file with vi command

###Problem: "command not found" on a pipe chain
- **Symptom:** 'bash: <word>: command not found'
- **Diagnosis:** read the exact word in the error and compared it with the command I meant
- **Root cause:** typo (missing space between a command and its option)
- **Fix:** corrected the command and ran the chain one stage at a time


### Script: "create_users.sh"
- Reads usernames from a file, skips blank lines, creates only missing users
- Idempotent: second run changes nothing
- Learned: $1 is the first argument, -z checks for empty, done < "$1" feeds the file to the loop

### Service: hello.service
- Create a script and a systemd unit; used daemon-reload so systemd read the new file
- start runs it now, enable runs it at boot
- Restart=always: killed the process and sysstemd restart it with a new PID
- systemctl stop is intentional, so it stays stopped


### Timer: hello-timer
- Two units with the same name: .service (ExecStart, the job) and .timer (OnCalendar, the schedule)
- Enable the .timer, not the .service
- Shell features like >> need /bin/bash -c in ExecStart
- Persistent=true runs a missed job when the machine comes back on


## Week 2

### Packages: dnf vs rpm
- dnf downloads and resolves dependencies; rpm works on single files and the installed database
- rpm -qf shows which package owns a file

### Service: hello.service
- daemon-reload makes systemd re-read unit files; start runs now, enable runs at boot
- Restart=always restarted the process after I killed it

### Scheduling: cron and timers
- Cron uses 24-hour time: 30 2 * * * is 2:30 AM
- Timers are two units (.service and .timer); enable the .timer
- Persistent=true catches up on missed runs; timers log to the journal

### Script: cleanup_logs.sh
- find -mtime +7 matches files older than 7 days; preview before -delete
- Cron needs the full path to the script


### Disk: added and mounted a second disk
- fdisk to partition, mkfs.xfs to format, mount to attach
- /etc/fstab uses the UUID because device names like sdb can change
- mount -a tests fstab before rebooting, so a typo can't break boot

### Disk: permanent mount verified
- Rebooted and /mnt/data mounted automatically from the fstab UUID line
- Unmounted folder looks empty; data stays safe on the disk and returns after mount


### LVM: created and extended a volume
- Layers: PV (disk) → VG (pool) → LV (slice) → filesystem → mount
- lvextend grows the volume; xfs_growfs grows the XFS filesystem
- XFS can grow but not shrink


### Warning: tar: Removing leading '/' from member names
- Not an error: tar strips the leading / for safety
- Used relative paths and restored to a temp folder to verify

## Week 3

### Disks and storage
- fdisk, mkfs.xfs, mount; /etc/fstab with UUID (device names can change); mount -a tests before reboot
- LVM: PV, VG, LV; lvextend grows the volume, xfs_growfs grows the filesystem; XFS can't shrink
- df shows filesystem usage; du shows what uses it
- tar warning "removing leading /" is normal; list a backup (tar -tzf) and test the restore
