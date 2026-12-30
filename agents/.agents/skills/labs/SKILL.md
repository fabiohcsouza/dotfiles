---
name: labs
description: My test labs in ~/dotfiles/vms - Windows 11 and macOS VMs, servers to test against (SIP, RTP, mail) and services I run (Windmill, Sencho, 9Router, LiteLLM, Stalwart, Bulwark, Vaultwarden), in Docker. Use when something must be checked on Windows, macOS or against a real server, instead of reporting that it cannot be tested here, or when one of these services comes up.
---

`~/dotfiles/vms/README.md` lists the labs. Each lab has a `README.md` covering
requirements, start, use, check and stop. Read the one you need before running
it.

1. Check `docker ps` first. If it is already running, another session may be
   using it: share it, do not restart or stop it.
2. If a requirement is missing (key, folder, variable), its `README.md` says how
   to create it.
3. Start the lab, wait until its check passes, run the test, and read the lab's
   logs on failure.
4. Stop only what you started, using the command in its `README.md`. Never
   delete `~/vms/<lab>/` (disks, keys and passwords live there). Never run
   `down -v` on a service: its volumes hold my data.

If no lab fits, name the missing one. When the user asks for a new lab, add a
folder in `~/dotfiles/vms/` with `compose.yml`, `README.md`, and a row in the
list.

The repo is public: keys, passwords, disks, captures and real addresses stay in
`~/vms/<lab>/`, outside the repo.
