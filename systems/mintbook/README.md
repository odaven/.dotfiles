# MintBook setup

The bootstrap scripts are commented out for review and do not install or configure
anything. They document the Pi-based setup planned for Linux Mint, including
Docker, Tailscale and the dotfiles. Review each command before enabling it.
The local bootstrap includes removal of shell startup files and history.

## After cloning the repository

```sh
~/.dotfiles/systems/mintbook/bootstrap
```

## Install remotely

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/odaven/.dotfiles/master/systems/mintbook/bootstrap-remote)"
```

The remote installer requires `~/.dotfiles` not to exist. The remote URL works
once this configuration is available on the repository's `master` branch.
