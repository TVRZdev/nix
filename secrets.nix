let
  keys = import ./hosts/keys.nix;
  recipients = {
    icho = [keys.icho keys.tvrz];
    pawass = [keys.pawass keys.tvrz];
  };
in {
  # --- Icho ---
  "secrets/icho/mpc-bot-env.age".publicKeys = recipients.icho;
  "secrets/icho/caddy-cloudflare-env.age".publicKeys = recipients.icho;

  # --- Pawass ---
  "secrets/pawass/zipline.env.age".publicKeys = recipients.pawass;
}
