# Architecture and Design

## Components

| Component | Responsibility |
|---|---|
| Administrator workstation | Initiates remote administration |
| EC2 instance | Hosts the Ubuntu Linux server |
| Security Group | Stateful virtual firewall controlling instance traffic |
| SSH / EC2 Instance Connect | Administrative access path |
| Ubuntu users and groups | Identity and access control on the OS |
| systemd | Service lifecycle management |
| journald / log files | Operational and troubleshooting records |
| Bash scripts | Repeatable health checks and diagnostics |

## Network flow

1. Administrator initiates an SSH connection on TCP port 22.
2. The EC2 Security Group evaluates the inbound rule.
3. If the source and port are allowed, the connection reaches the instance.
4. Linux authentication verifies the account and key/session.
5. Linux permissions and sudo policy determine what the authenticated user can do.

Security Groups are stateful: response traffic for an allowed connection is automatically permitted. This does not mean every outbound connection is safe; outbound rules should match workload requirements.

## Design decisions

- Use a restricted SSH source rather than opening SSH to the internet.
- Separate ordinary administration from application/service accounts.
- Use a dedicated lab directory for permission experiments.
- Collect only the operational information needed for diagnosis.
- Prefer graceful process termination (`SIGTERM`) before considering forceful termination.
