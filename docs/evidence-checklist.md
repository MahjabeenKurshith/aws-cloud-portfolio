# Evidence Checklist

Add genuine evidence from your own environment. Redact account IDs, public IPs if desired, private hostnames, usernames where appropriate, and all secrets.

- [ ] EC2 instance overview (state and status checks)
- [ ] Security Group inbound rules showing restricted SSH access
- [ ] Ubuntu release and kernel version
- [ ] Uptime, memory, disk, inode, CPU, and network interface outputs
- [ ] `id labuser` showing group membership
- [ ] `stat` output for a lab file
- [ ] Process inspection and graceful termination of a test process
- [ ] `systemctl status` for a safe service
- [ ] Relevant journal output with sensitive data removed
- [ ] Output from `server_health.sh`
- [ ] Output from `disk_alert.sh`

## Evidence record template

For each item, record:
- Date:
- Environment (Region and OS; do not publish account identifiers):
- Task:
- Command or console action:
- Result:
- What I learned:
- Screenshot / sanitized output filename:
