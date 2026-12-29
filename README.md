# backup-server-deploy

Shell scripts preparing a Raspberry Pi as a home backup server: two USB hard
drives in a RAID 1 array, formatted as ext4, and the tools needed to build
the backup software. The backup software itself is installed separately.

## Hardware and OS

The scripts were written for and tested on:

- Raspberry Pi 5 Model B
- Raspberry Pi OS based on Debian 13 (trixie)
- two USB hard drives, used as the two members of the RAID 1 array and
  identified by their persistent names in `/dev/disk/by-id/`

## Repository layout

```
scripts/
  server/
    server.sh                   entry point, runs the four scripts below in order
    update_repository_index.sh  updates the package index
    set_wifi_powersave.sh       disables WiFi power saving
    set_raid.sh                 builds the RAID 1 array and mounts it
    set_build_tools.sh          installs the build tools
```

## Warning

`scripts/server/set_raid.sh` **erases both hard drives** without asking.

The scripts are a **one-shot deployment** for a freshly installed Raspberry Pi. They are not meant to be run a second time on the same system.

## Server deployment

`scripts/server/set_raid.sh` only accepts the two drives named by `dev_id_1` and `dev_id_2`, and stops before erasing anything if one of them is not connected. For other drives, set these two variables to the `ata-...` names listed for the whole drives (not the `-part1` entries) by:

```bash
ls -l /dev/disk/by-id/
```

Then, on a fresh Raspberry Pi OS installation, with both drives plugged in and a user able to run `sudo`:

```bash
scp -r scripts/server/ <user>@<pi>:~/deploy/
ssh <user>@<pi>
cd ~/deploy/server
./server.sh
```

`server.sh` only prompts for the `sudo` password, and runs unattended from there. The RAID array is usable as soon as the script returns, while the initial synchronisation of the two drives continues in the background for several hours. Its progress is shown by `cat /proc/mdstat`.

The result is:

- a RAID 1 array `/dev/md0` on the first partition of each of the two drives, with an ext4 filesystem labelled `raid` mounted at `/mnt/raid`
- the build tools `git`, `make`, `dpkg-dev`, `binutils`, `curl` and `uv`, the latter installed in `~/.local/bin` for the user running the script
- WiFi power saving disabled, which otherwise freezes SSH sessions after a few minutes of inactivity

### What each script does

- `update_repository_index.sh` updates the package index.
- `set_wifi_powersave.sh` writes a NetworkManager drop-in disabling WiFi power saving.
- `set_raid.sh <mount dir>` installs mdadm, checks that the two expected drives are connected, wipes both drives, creates one RAID partition per drive, builds the RAID 1 array, formats it as ext4 and mounts it through `/etc/fstab` by filesystem UUID.
- `set_build_tools.sh` installs `git`, `make`, `dpkg-dev`, `binutils` and `curl` with `apt`, then a pinned version of `uv` with its official standalone installer, and stops with an error if `uv` does not run.
