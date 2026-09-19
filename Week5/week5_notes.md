# Week 5 – Boot Process and Service Management

## Part 1 – Exploring the Boot Process

### Check Current Boot Target

```bash
systemctl get-default
```

Checks the current default boot target.

### List Available Targets

```bash
systemctl list-units --type=target
```

Lists the available systemd target units.

### Switch to Rescue Mode

```bash
sudo systemctl isolate rescue.target
```

Switches the system to rescue mode for maintenance.

### Return to Normal Mode

```bash
sudo systemctl isolate multi-user.target
```

Returns the system to the normal multi-user target.

---

## Part 2 – Service Management

### Check Running Services

```bash
systemctl list-units --type=service --state=running
```

Lists currently running services.

### Check SSH Service

```bash
systemctl status ssh
```

Displays the current status of the SSH service.

### Start, Stop, and Restart SSH

```bash
sudo systemctl start ssh
sudo systemctl stop ssh
sudo systemctl restart ssh
```

Starts, stops, or restarts the SSH service.

### Enable or Disable SSH at Boot

```bash
sudo systemctl enable ssh
sudo systemctl disable ssh
```

Enables or disables SSH from starting automatically at boot.

### Verify SSH

```bash
systemctl is-enabled ssh
```

Checks whether the SSH service is enabled at boot.

---

## Part 3 – Troubleshooting Services

### Stop SSH Service

```bash
sudo systemctl stop ssh
```

Stops the SSH service to simulate a service failure.

### Check SSH Status

```bash
systemctl status ssh
```

Checks whether the SSH service is inactive.

### Check SSH Logs

```bash
journalctl -u ssh --since "5 minutes ago"
```

Displays recent logs for the SSH service.

### Start SSH Service

```bash
sudo systemctl start ssh
```

Starts the SSH service again.

---



---

## Part 4 – Student Exercise

### Install Apache and vsftpd

```bash
sudo apt update
sudo apt install apache2 vsftpd -y
```

Updates the package list and installs Apache and vsftpd.

### Enable Apache at Boot

```bash
sudo systemctl enable apache2
```

Ensures Apache starts automatically when the server boots.

### Disable vsftpd at Boot

```bash
sudo systemctl disable vsftpd
```

Prevents vsftpd from starting automatically at boot.

### Reboot the VM

```bash
sudo reboot
```

Reboots the Ubuntu Server to verify the service settings.

### Verify Apache

```bash
systemctl is-enabled apache2
```

Expected result:

```text
enabled
```

### Verify vsftpd

```bash
systemctl is-enabled vsftpd
```

Expected result:

```text
disabled
```
