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
