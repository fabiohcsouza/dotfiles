# macOS test VM

macOS 15 (Sequoia) in Docker (`dockurr/macos`, KVM). Ports are open on 127.0.0.1
only. The disk (up to 64 GB) stays in `~/vms/macos/storage/`: deleting it deletes
the Mac.

Apple's license allows macOS only on Apple hardware.

## Start

```bash
mkdir -p ~/vms/macos/storage
```

```bash
docker compose -f ~/dotfiles/vms/macos/compose.yml up -d
```

Open <http://127.0.0.1:8007>. The first start downloads macOS, then:

1. In **Disk Utility**, select the largest `Apple Inc. VirtIO Block Media` disk and
   **Erase** it as APFS. Close the window.
2. **Reinstall macOS** on that disk.
3. Skip Migration Assistant and the Apple ID, and create the account.

## Stop

```bash
docker compose -f ~/dotfiles/vms/macos/compose.yml down
```

It holds 4 GB of RAM while on: stop it when you are done. On an AMD processor, do
not go past 8 GB during the install.
