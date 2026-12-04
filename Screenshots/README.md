# Live evaluation

The [backup demonstration](backup_demo.png) was captured after running the script and opening its archive on a GitHub-hosted Ubuntu machine. The [GitHub profile screenshot](github_profile.png) shows Vanshika’s public profile. The [LinkedIn profile screenshot](linkedin_profile.png) shows the university and technical headline.

## Reproduce on the evaluation workstation

Open an Ubuntu terminal with Git, curl, jq and Python 3 installed. From your home folder:

```bash
git clone https://github.com/vanshikaa5772-ai/DeveloperPortfolio.git
cd DeveloperPortfolio
./Linux/collect.sh
./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh "$PWD"
python3 API/profile_summary.py
git log --oneline
```

Check the reported CPU, RAM and disk against the evaluation machine. A virtual disk may only expose its virtual rotational flag. Review the command output before publishing local evidence because it contains home-directory names and process arguments. The API folder includes the exact curl and jq commands for the live demonstration.
