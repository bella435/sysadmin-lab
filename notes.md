# sysadmin lab notes

## week 1


### Problem: shared directory file had the wrong group
-**Symptom:** alice's files were not editable by bob
- **Diagnosis: ran 'ls -l /srv/devshare' and saw group 'alice'
- **Root cause: ** setgit bit was not set on the directory
- **Fix: ** 'chmod 2770 /srv/devshare' so new files inherit group 'developers'
