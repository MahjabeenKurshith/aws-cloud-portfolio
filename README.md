# AWS EC2 Linux Server Administration

A practical cloud-operations portfolio project demonstrating how to provision, secure, administer, and troubleshoot an Ubuntu server on Amazon EC2.

> **Project status:** Portfolio lab blueprint with reusable scripts and verification procedures. Replace the clearly marked evidence placeholders with outputs and screenshots from your own AWS environment before describing the work as personally completed.

## What this project demonstrates

- AWS EC2 fundamentals and Security Group design
- Secure administrative access using SSH / EC2 Instance Connect
- Linux users, groups, ownership, and permissions
- Process and systemd service management
- CPU, memory, disk, and inode monitoring
- Log inspection and basic troubleshooting
- Bash scripting and operational documentation
- Git-based change tracking

## Architecture

```text
Administrator
    |
    | SSH TCP/22 (restricted source)
    v
AWS Security Group
    |
    v
EC2 instance (Ubuntu 24.04 LTS)
    |
    +-- Linux users and groups
    +-- Application / practice files
    +-- systemd services
    +-- system and authentication logs
    +-- monitoring scripts
```

## Repository layout

```text
aws-ec2-linux-server-portfolio/
├── README.md
├── docs/
│   ├── architecture.md
│   ├── aws-setup-and-security.md
│   ├── linux-administration.md
│   ├── troubleshooting.md
│   ├── interview-notes.md
│   └── evidence-checklist.md
├── scripts/
│   ├── server_health.sh
│   ├── disk_alert.sh
│   └── collect_diagnostics.sh
├── systemd/
│   ├── sample-status.service
│   └── sample-status.sh
├── config/
│   └── sshd-hardening-example.conf
└── .gitignore
```

## Prerequisites

- An AWS account
- An Ubuntu EC2 instance (Ubuntu 22.04 or 24.04 LTS)
- An SSH client or EC2 Instance Connect
- Basic Linux command-line knowledge

## Implementation workflow

1. Launch one small Ubuntu EC2 instance. Choose an instance type eligible under the current account terms; eligibility and charges vary.
2. Create a dedicated Security Group. Allow inbound TCP/22 only from your current public IP (`/32`) or the AWS-managed EC2 Instance Connect prefix list for the instance's Region when using browser-based EC2 Instance Connect.
3. Keep the default outbound rule only if required for package downloads and outbound connectivity. Review it for production workloads.
4. Connect and record the OS, kernel, hostname, uptime, CPU, memory, disk, and network interface information.
5. Create a non-privileged Linux user and a team group. Verify membership and least-privilege access.
6. Practise file ownership and permissions in a dedicated lab directory. Never experiment on system files.
7. Inspect processes and manage only a process you started for the lab.
8. Inspect systemd services and logs. Do not stop critical system services.
9. Run the scripts in `scripts/` and review their output.
10. Add your own evidence to `docs/evidence-checklist.md`, then commit and push the repository.

## Run the scripts

```bash
chmod +x scripts/*.sh
./scripts/server_health.sh
./scripts/disk_alert.sh
./scripts/collect_diagnostics.sh
```

`collect_diagnostics.sh` writes a timestamped report under `/tmp`. Review it before sharing; diagnostic output can contain hostnames, IP addresses, usernames, and other environment details.

## Security notes

- Never expose SSH to `0.0.0.0/0` for routine administration.
- Never upload private keys, passwords, access tokens, account IDs, or unredacted sensitive logs.
- Do not grant routine users unrestricted `sudo` access.
- Avoid `chmod 777`.
- Stop or terminate cloud resources when they are no longer needed. A stopped EC2 instance can still incur EBS storage charges; check current AWS pricing and Free Tier terms.

## Evidence and honesty

This repository contains project documentation, examples, and scripts. It does not prove that a live AWS deployment has been performed. Add genuine screenshots and sanitized command outputs from your own instance before marking implementation tasks complete.

Suggested evidence:
- EC2 instance details with account identifiers hidden
- Security Group inbound rules with source ranges visible but no sensitive identifiers
- `cat /etc/os-release`, `uptime`, `free -h`, `df -h`
- `id <lab-user>` and `stat <lab-file>`
- A successful health-script run
- A sample systemd service status and journal output

## Interview summary

"I built a hands-on Linux server administration lab on an Ubuntu EC2 instance. The work covers secure remote access, least-privilege user and group administration, file permissions, process and service management, system resource checks, and log-based troubleshooting. I used Bash scripts to automate repeatable health checks and documented the security decisions and verification steps."

Only use "built", "configured", or "implemented" for tasks you have actually completed. Otherwise say "designed", "documented", or "practised locally".
