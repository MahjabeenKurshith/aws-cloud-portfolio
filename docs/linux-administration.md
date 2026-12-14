# Linux Administration Runbook

Commands below are examples for Ubuntu. Run them on a lab instance and capture your own results.

## 1. Identify the host

```bash
whoami
hostnamectl
cat /etc/os-release
uname -r
uptime
```

## 2. Inspect resources

```bash
free -h
df -h
df -ih
lsblk
lscpu
ip -br addr
```

## 3. Update package metadata

```bash
sudo apt update
apt list --upgradable
```

`apt update` refreshes package indexes; it does not itself upgrade installed packages.

## 4. Users and groups

```bash
sudo groupadd operators
sudo adduser labuser
sudo usermod -aG operators labuser
id labuser
getent group operators
```

Use `usermod -aG` to append supplementary group membership. Omitting `-a` can replace the user's supplementary group list.

## 5. Permissions

```bash
mkdir -p ~/permission-lab
printf 'Permission test\\n' > ~/permission-lab/example.txt
sudo chown ubuntu:operators ~/permission-lab/example.txt
sudo chmod 640 ~/permission-lab/example.txt
stat ~/permission-lab/example.txt
```

Permission digits: read = 4, write = 2, execute = 1. `640` means owner `rw-`, group `r--`, others `---`.

## 6. Processes

```bash
ps aux
top
sleep 300 &
LAB_PID=$!
ps -p "$LAB_PID" -o pid,ppid,stat,cmd
kill "$LAB_PID"
```

Only terminate processes you own or are explicitly authorized to manage. `kill` sends SIGTERM by default, allowing graceful shutdown.

## 7. Services and logs

```bash
systemctl --type=service --state=running
systemctl status ssh
journalctl -u ssh --since "1 hour ago"
```

Do not stop SSH or other critical services on a remote server unless you have an alternate recovery path.

## 8. SSH configuration review

```bash
sudo sshd -t
sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication|pubkeyauthentication'
```

Validate configuration before reloading SSH. A bad SSH configuration can lock you out.
