# MintBook setup

MacBookPro14,1

<https://support.apple.com/en-us/108052>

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
