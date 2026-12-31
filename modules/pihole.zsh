source "$HOME/.dotfiles/lib/profile.zsh"

config() {
  if is_raspberry_pi; then
    "$HOME/.dotfiles/bin/link" "config/pihole/compose.yaml" "$XDG_CONFIG_HOME/pihole/compose.yaml"
  fi
}

install() {
  if is_raspberry_pi; then
    # Restrict access to the .env file to its owner.
    chmod 600 "$XDG_CONFIG_HOME/pihole/.env"

    # Keep the Raspberry Pi's DNS independent of Pi-hole to avoid circular dependencies.
    sudo tailscale set --accept-dns=false

    mkdir -p "$XDG_DATA_HOME/pihole"
    docker compose -f "$XDG_CONFIG_HOME/pihole/compose.yaml" up -d
  fi
}

update() {
  if is_raspberry_pi; then
    local compose="$XDG_CONFIG_HOME/pihole/compose.yaml"

    docker compose -f "$compose" pull
    docker compose -f "$compose" up -d --wait
  fi
}
