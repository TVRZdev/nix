# ❄️ os-nix-config

> the commit history is short because this Nix config used to live in another repo, which no longer exists

| hostname | role |
| --- | --- |
| `keyaki` | My work PC |
| `sugi` | example meta-config |

#

| path | purpose |
| --- | --- |
| `flake.nix` | inputs and host definitions |
| `hosts/<hostname>/default.nix` | host entry point |
| `hosts/<hostname>/hardware.nix` | hardware and filesystems |
| `hosts/<hostname>/modules/` | system services and features |
| `hosts/<hostname>/home/` | Home Manager configuration for desktop hosts |
| `packages/clientside/` | shared desktop packages |
| `hosts/keys.nix` | public host keys |
