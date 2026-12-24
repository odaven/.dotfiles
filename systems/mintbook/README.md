# MintBook setup

Install Linux Mint on the MacBook Pro, then run the bootstrap as your normal user.
The bootstrap installs the Pi's tools, Docker and Tailscale, links the dotfiles,
and changes the login shell to zsh. It also removes the user's existing shell
startup files and history, as in the Pi setup. Docker group membership takes
effect after logging out and back in.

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
