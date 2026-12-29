# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2026-12-29

The project changes scope and name: it no longer deploys a NAS but prepares a
Raspberry Pi as a backup server, and is renamed from `nas-deploy` to
`backup-server-deploy`. The backup software is installed separately.

### Added

- Build tools installation step: `scripts/server/set_build_tools.sh` installs
  `git`, `make`, `dpkg-dev`, `binutils` and `curl` with `apt`, and `uv` 0.7.13
  with its official standalone installer. `scripts/server/server.sh` runs it
  after the RAID step.

### Changed

- **Breaking:** the RAID array mount point moved from `/mnt/nas-raid` to
  `/mnt/raid`, and the filesystem label from `nas-raid` to `raid`.
- `scripts/server/server.sh` no longer prompts for a user name and a password;
  only `sudo` asks for a password.

### Removed

- Samba share: `scripts/server/set_smb.sh`.
- NAS group and user: `scripts/server/set_users.sh`.
- Client script `scripts/client/mount_shared.sh`.

## [1.0.0] - 2026-12-27

### Added

- Server deployment scripts for a Raspberry Pi NAS: `scripts/server/server.sh`
  orchestrates the creation of the NAS group and user, the WiFi power-save
  configuration, the RAID 1 array on the two USB disks, and the Samba share.
- Package index update step, run by `scripts/server/server.sh` before any
  package installation.
- Identification of the two RAID drives by their persistent names in
  `/dev/disk/by-id/`: `scripts/server/set_raid.sh` stops before erasing
  anything if one of the expected drives is not connected.
- Client script `scripts/client/mount_shared.sh` mounting the Samba share on a Linux
  machine through `fstab` with a systemd automount.
