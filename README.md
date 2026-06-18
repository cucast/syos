# SYOS - Self-built Operating System

**GPL License | PRs Welcome**

SYOS is a Linux-compatible operating system crafted entirely from scratch. It serves as an educational platform for delving into operating system internals, toolchain development, and system architecture.

---

## Features

- Linux kernel 7.0.8  
- GNU C Library (glibc) 2.43  
- GCC 16.1.0  
- systemd 260.1  
- x86_64 architecture support  
- Bootable ISO image  

---

## Requirements

- Linux host (Debian/Ubuntu recommended)  
- 20GB+ free disk space  
- 4GB+ RAM  
- QEMU (optional)  

---

## Quick Start

Download the ISO from [Releases](#).

Test with QEMU:
```bash
qemu-system-x86_64 -cdrom SYOS-1.0.0.iso -m 2G
```

Clone and build:
```bash
git clone https://github.com/yourusername/SYOS.git
cd SYOS
```

---

## Project Structure

```
SYOS/
├── sysroot/         Root filesystem
├── sources/         Source packages
└── SYOS-1.0.0.iso   Bootable ISO
```

---

## Build Instructions

Install dependencies:
```bash
sudo apt update
sudo apt install build-essential bison flex texinfo grub-pc-bin xorriso
```

Build the system (see project documentation for details).

Test the ISO:
```bash
qemu-system-x86_64 -cdrom SYOS-1.0.0.iso -m 2G -nographic
```

Login:
- Username: `root`
- Password: (none, press Enter)

---

## Contributing

We welcome contributions!

**How to contribute:**
1. Fork the repository  
2. Create a branch: `git checkout -b feature/your-feature`  
3. Commit: `git commit -m 'Add feature'`  
4. Push: `git push origin feature/your-feature`  
5. Open a Pull Request  

**Guidelines:**
- Use English for commit messages  
- Maintain consistent code style  
- Link related issues in PR description  

---

## License

GPL. See [LICENSE](LICENSE) for details.

---

## Acknowledgments

- Linux Kernel  
- GNU Toolchain  
- systemd  
- Linux From Scratch  

---

## About the Author

I am a student. This system was built through exploration and experimentation. While a complete build guide may not be available, feel free to reach out with questions.

**Contact:** 1799785725@qq.com

---

**SYOS — Build your own OS. Learn the internals.**
