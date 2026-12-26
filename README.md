# Linux System Audit Tool

A Python-based Linux system administration and defensive security project. The tool is being developed to collect useful information about a Linux machine, inspect local accounts and file permissions, review running processes, and produce an audit report.

> **Project status:** Work in progress. The current version collects basic system information. User/group auditing, file-permission checks, process inspection, and report generation are planned development stages.

## Project objectives

The aim is to build a practical tool that helps a Linux administrator understand the state of a machine and identify items that may need further investigation.

The planned tool will:

- Collect operating-system, kernel, hostname, architecture, Python-version, and date/time information.
- Identify the current account and inspect local user and group information.
- Inspect selected files and directories, including ownership and permission bits.
- List running processes and selected process details.
- Save collected information to a timestamped report.
- Handle missing files, unavailable commands, and other expected errors gracefully.

This is an educational and defensive administration project. It is not a complete vulnerability scanner or a substitute for a professional security assessment.

## Technology

- **Language:** Python 3
- **Environment:** Ubuntu on Windows Subsystem for Linux 2 (WSL2), or a native Linux installation
- **Editor:** Visual Studio Code (optional)
- **Libraries:** Python standard library initially; no third-party packages are required for the current stage

## Current features

The first version (`src/system_audit.py`) collects and displays:

- Hostname
- Current username
- Operating system name and release
- Machine architecture
- Python version
- Local date and time, including timezone information where available

## Project structure

```text
linux_audit_project/
├── README.md
├── src/
│   └── system_audit.py
├── data/       # Sample or input data used during development
├── reports/    # Generated audit reports (planned)
└── scripts/    # Optional Bash practice scripts
```

The folders may be empty until the corresponding project stages are implemented.

## Requirements

- Ubuntu or another Linux environment
- Python 3.10 or later is recommended
- A terminal

Check whether Python 3 is installed:

```bash
python3 --version
```

If Python is not installed on Ubuntu, install it with:

```bash
sudo apt update
sudo apt install python3
```

## Run the project

1. Open an Ubuntu terminal.
2. Move into the project directory:

   ```bash
   cd ~/linux_audit_project
   ```

3. Run the current audit script:

   ```bash
   python3 src/system_audit.py
   ```

You can also run the same command from the integrated terminal in VS Code, provided VS Code is connected to **WSL: Ubuntu**.

## Example output

The exact values depend on the computer and environment:

```text
========================================
LINUX SYSTEM AUDIT TOOL
========================================
Hostname: your-hostname
Current User: your-username
Operating System: Linux
Operating System Release: your-kernel-release
Architecture: x86_64
Python Version: 3.x.x
Date and Time: YYYY-MM-DD HH:MM:SS
```

## Development roadmap

The project will be expanded in the following stages:

1. **System information collection** — operating system, kernel, hostname, architecture, and uptime.
2. **User and group auditing** — current identity, local account records, and group membership.
3. **File and permission auditing** — inspect selected paths, file types, ownership, and permissions.
4. **Process monitoring** — list processes and inspect selected process details.
5. **Report generation** — save findings in timestamped text reports.
6. **Input validation and error handling** — handle invalid paths, permission errors, and failed commands.
7. **Interactive menu** — allow the operator to choose which audit sections to run.
8. **Testing and documentation** — test expected behaviour and document limitations.

## WSL2 notes and limitations

When this project runs inside Ubuntu on WSL2, it reports on the Linux environment provided by WSL. It does not automatically perform a full audit of the underlying Windows host. Some Linux services, devices, process details, and system interfaces may behave differently under WSL2 than on a standalone Linux server.

Some account and process information may require additional permissions. Run the tool as a normal user first. Use elevated privileges only when a specific audit task requires them and you understand why.

## Safe and responsible use

Use this tool only on systems you own or are explicitly authorised to administer. Treat account details, process information, and generated reports as potentially sensitive. Review report contents before sharing them, and do not store passwords, authentication tokens, or other secrets in reports.

## Learning goals

This project is also a hands-on way to practise:

- Python modules, imports, functions, dictionaries, and loops
- Linux users, groups, processes, files, and permissions
- Calling Linux utilities from Python when appropriate
- File handling, timestamps, validation, and exception handling
- Building a maintainable command-line application

## Author

Created as a practical Linux administration and defensive security learning project.
