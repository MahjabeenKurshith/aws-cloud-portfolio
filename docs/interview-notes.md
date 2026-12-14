# Interview Notes

## 60-second project explanation

"I worked on an AWS EC2 Linux server administration lab using Ubuntu. I focused on the day-to-day tasks expected in junior cloud operations: secure remote access through Security Groups, Linux user and group management, file ownership and permissions, process and systemd service inspection, resource monitoring, and log troubleshooting. I also wrote Bash scripts to make health checks repeatable and documented the architecture, security choices, and operational runbooks."

Adapt the verbs to match what you personally completed.

## Questions to prepare

**Why restrict SSH to a `/32` source?**  
A `/32` represents one IPv4 address. Restricting the source reduces the number of hosts that can attempt an SSH connection.

**Why might EC2 Instance Connect need a separate Security Group rule?**  
Browser-based EC2 Instance Connect traffic originates from AWS-managed service address ranges. The appropriate regional prefix list may need to be allowed on TCP/22.

**What does `chmod 640` mean?**  
Owner has read/write, group has read, and others have no permissions.

**What is the difference between `chmod` and `chown`?**  
`chmod` changes permission bits; `chown` changes file owner and optionally group.

**Why use `usermod -aG`?**  
It appends a supplementary group without replacing existing supplementary group memberships.

**What is the difference between `systemctl` and `journalctl`?**  
`systemctl` manages and inspects systemd units; `journalctl` queries logs stored by journald.

**What is the difference between SIGTERM and SIGKILL?**  
SIGTERM requests graceful termination; SIGKILL forcibly stops a process and cannot be caught or handled.

**Why is `chmod 777` usually a bad idea?**  
It grants read, write, and execute permissions to everyone, increasing the risk of unauthorized modification or execution.

**What does `df -h` show?**  
Filesystem capacity and usage in human-readable units. `df -ih` shows inode usage.

## Be ready to explain

- One real access problem you diagnosed and how you fixed it.
- Why inbound and outbound Security Group rules differ.
- How you verified a user's group membership.
- How you proved a permission rule worked.
- What your health-check script measures.
- What you would improve for production (IAM roles, patching, monitoring/alerts, backups, least privilege, private networking, and infrastructure as code).
