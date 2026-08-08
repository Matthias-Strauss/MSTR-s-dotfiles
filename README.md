# Portable CachyOS dotfiles

A selective, rerunnable setup for a **networked CachyOS** installation. It is not an offline package cache: native/AUR packages, GitHub templates, Bun, Rust, models, Neovim, and Noctalia downloads require network access.

## Prerequisites and entry points

Use a normal sudo-capable user on CachyOS with a writable home directory and working package repositories. An online clone needs `git`; a USB/local copy does not.

```bash
git clone <your-private-or-exported-repository-url> ~/dotfiles
cd ~/dotfiles && ./bootstrap.sh
# or copy this repository from USB, then run the same command
```

The TTY selector defaults to `portable-desktop`. It asks for a profile, optional additive components, and data such as Git identity and keyboard layout. `--non-interactive` always needs `--profile` or `--components`.

```bash
./bootstrap.sh --profile minimal --non-interactive
./bootstrap.sh --profile portable-desktop --git-name 'Portable Test' --git-email portable@example.invalid --keyboard-layout de --non-interactive
./bootstrap.sh --profile developer --non-interactive
./bootstrap.sh --profile workstation --components laptop-power,amd-graphics,native-build-tuning,limine-btrfs
./bootstrap.sh --list
./bootstrap.sh --profile portable-desktop --components amd-graphics --dry-run
```

`workstation` deliberately excludes hardware, build, and boot tuning. `limine-btrfs` requires Btrfs `/` mounted from `/@` and a vfat ESP mounted at `/boot`.

## Components

| Component | Depends on | Packages/source | Side effects |
|---|---|---|---|
| core | — | pacman | shell, Git, chezmoi, Paru config |
| system-tools | — | pacman | recovery/filesystem tools |
| desktop | core | pacman | Hyprland and desktop projection |
| noctalia | desktop | pacman + AUR | portable seed, plugins |
| applications | desktop | pacman + AUR | application projection |
| development | core | pacman | Bun/Rust/toolchains |
| neovim | development | pacman + GitHub | AstroNvim, Lazy sync |
| containers | core | pacman | user Podman socket when available |
| assistant | development | pacman + Bun | OMP and models |
| greeter | noctalia | pacman + AUR | privileged greeter files; enables greetd only |
| laptop-power | desktop | pacman | power packages, Limine options when selected |
| display-ddc | noctalia | pacman | DDC/CI follow-up |
| amd-graphics | desktop | pacman | AMD graphics, Limine option when selected |
| native-build-tuning | development | config only | host-native `/etc/makepkg.conf` |
| limine-btrfs | system-tools | pacman | validated `/etc/default/limine` |

Profiles: `minimal = core`; `portable-desktop = core,desktop,noctalia`; `developer = portable-desktop + development,neovim,containers`; `workstation = core,system-tools,desktop,noctalia,applications,development,neovim,containers,assistant,greeter`.

Selection/exclusion controls installation and managed projection; it is **not an uninstaller**. Reruns are idempotent. Existing Noctalia state is locally owned and never overwritten; later add-ons print the required Pulse, Mini Docker, or Templates UI follow-up.

## After bootstrap

Reboot manually. Greetd is enabled but not started. First Noctalia greeter synchronization prompts through polkit; a later `chezmoi apply` reconciles plugins. `gh auth login` and OMP `/login openai-codex` remain interactive.

## Privacy and publication

Before publishing, install `gitleaks` (included in `core`, or install it directly) and run:

```bash
./scripts/check-portability.sh
./scripts/check-portability.sh --history
./scripts/export-public-repo.sh /path/to/new-public-repository
```

The exporter creates a clean, uncommitted `main` history root and never modifies this private repository or pushes a remote. A historical secret requires rotation and `--acknowledge-private-history`; `private_` in chezmoi names controls permissions, not encryption.
