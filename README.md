# Linux Toolkit 🐧

A lightweight, menu-driven command-line toolkit for everyday Linux diagnostics and safe maintenance. Built with Bash and designed for Ubuntu, Debian, Zorin OS, and other common Linux distributions.

![Platform](https://img.shields.io/badge/platform-Linux-FCC624?logo=linux&logoColor=black)
![Language](https://img.shields.io/badge/language-Bash-4EAA25?logo=gnubash&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-blue)

## Features

- **System summary:** distribution, hostname, kernel, CPU, uptime, memory and disk information.
- **Resource usage:** load averages, RAM and filesystem usage.
- **Process viewer:** top processes by memory consumption.
- **Network diagnostics:** interface addresses, routes, connectivity and DNS configuration.
- **DNS lookup:** resolve a domain using available system tools.
- **Ping test:** basic reachability test.
- **Package manager detection:** recognizes APT, DNF, Pacman and Zypper.
- **Safe maintenance:** optionally clear downloaded APT package archives after confirmation.

## Requirements

- Linux
- Bash 4+
- Standard system utilities; optional commands such as `ip`, `curl`, `ping`, `lscpu`, and `free` improve output.
- `sudo` is needed only if you choose to clean the APT cache.

No Python, third-party package, daemon, or background service is required.

## Quick start

```bash
git clone https://github.com/naitiksinghnegi/Linux-Toolkit.git
cd Linux-Toolkit
chmod +x linux-toolkit install.sh uninstall.sh
./linux-toolkit
```

## Install for your user

```bash
./install.sh
linux-toolkit
```

The installer places the executable in `~/.local/bin` and does not require root access. If the command is not found, add that directory to your PATH:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Commands

| Command | Description |
|---|---|
| `linux-toolkit` | Open interactive menu |
| `linux-toolkit system` | System summary |
| `linux-toolkit resources` | CPU, memory and disk overview |
| `linux-toolkit processes` | Top memory-consuming processes |
| `linux-toolkit network` | Network diagnostics |
| `linux-toolkit dns example.com` | DNS lookup |
| `linux-toolkit ping example.com` | Four-packet connectivity test |
| `linux-toolkit packages` | Detect package manager |
| `linux-toolkit clean` | Confirmed APT cache cleanup |
| `linux-toolkit help` | Show help |

## Safety

Diagnostics are read-only. The cleanup command is limited to the APT package archive cache and asks for confirmation before running `sudo apt-get clean`. The toolkit does not automatically update packages, change network settings, delete user files, or run commands as root.

## Uninstall

From the cloned project directory:

```bash
./uninstall.sh
```

## Project structure

```text
Linux-Toolkit/
├── linux-toolkit
├── install.sh
├── uninstall.sh
├── lib/
│   ├── utils.sh
│   ├── system.sh
│   ├── network.sh
│   └── maintenance.sh
├── .gitignore
├── LICENSE
└── README.md
```

## Contributing

Issues and pull requests are welcome. Keep features safe by default, document platform requirements, and avoid destructive operations without explicit confirmation.

## License

Released under the MIT License. See [LICENSE](LICENSE).
