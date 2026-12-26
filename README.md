# Linux Terminal & OS Internals Masterclass — Companion Repo (`ialksng`)

All verified C syscall demos, Bash automation scripts, and cheat sheets from the **Linux Terminal & OS Internals One-Stop Masterclass** by **Alok Singh (`ialksng`)**.

## Quick Verify
```bash
chmod +x verify_all.sh
./verify_all.sh
```

Tested on `Linux 7.0.0-48-generic` (`gcc -std=c11 -Wall -Wextra -Wpedantic -Werror -O1 -pthread` & `bash -n` + live execution): **`PASS=10 FAIL=0`**.

## Contents
- `c_internals/` — `01_fork_exec_wait.c`, `02_pipe_ipc.c`, `03_mmap_page.c`, `04_pthread_mutex.c`, `05_signal_handler.c`, `06_inode_hard_sym.c`
- `bash_scripts/` — `01_strict_basics.sh`, `02_log_analyzer.sh`, `03_sys_health.sh`, `04_safe_cleanup.sh` (allowlist + `--dry-run` default!)
- `cheatsheets/LINUX_OS_CHEATSHEET.md` — 1-page terminal, signals, permissions & SRE command card
- `verify_all.sh` — automated test runner

## Connect — Alok Singh (`@ialksng`)
- Website: [ialksng.me](https://ialksng.me) · YouTube: [@ialksng](https://youtube.com/@ialksng) · GitHub: [github.com/ialksng](https://github.com/ialksng)
- LinkedIn: [linkedin.com/in/ialksng](https://linkedin.com/in/ialksng) · X: [x.com/ialksng](https://x.com/ialksng) · Instagram: [instagram.com/ialksng](https://instagram.com/ialksng) · Threads: [threads.com/@ialksng](https://threads.com/@ialksng) · Facebook: [facebook.com/ialksng](https://facebook.com/ialksng)

## License
MIT License — see `LICENSE`.
