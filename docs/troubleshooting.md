# Troubleshooting Playbook

## EC2 Instance Connect cannot connect

**Possible causes**
- Inbound TCP/22 is not allowed from the EC2 Instance Connect service.
- Wrong regional managed prefix list.
- Instance is not reachable or the SSH service is unhealthy.
- Network ACL or route configuration blocks traffic.

**Checks**
1. Confirm the instance is running and status checks pass.
2. Confirm the Security Group is attached to the instance's network interface.
3. Confirm inbound TCP/22 allows your IP for direct SSH and/or the regional EC2 Instance Connect prefix list for browser access.
4. Check OS-level SSH service only if another access path is available.

## SSH connection times out

- Check the source IP has not changed.
- Check inbound TCP/22 and the route table / public reachability.
- Check network ACL rules.
- Confirm the instance has a public IPv4 address if connecting over the public internet.

## Permission denied

- Check `id username`.
- Check ownership and mode with `stat file`.
- Check parent-directory traversal permissions with `namei -l /path/to/file`.
- Check whether the user needs a new login session after group membership changes.

## Disk space issue

```bash
df -h
sudo du -xhd1 /var 2>/dev/null | sort -h
```

Do not delete logs or system files blindly. Identify the source and use the appropriate log rotation or package cleanup procedure.

## Service failure

```bash
systemctl status service-name
journalctl -u service-name -n 100 --no-pager
```

Read the error before restarting. Restarting without understanding the cause can hide useful evidence or interrupt users.
