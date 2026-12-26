# agentbox-nixos

The template every agentbox starts from: a NixOS configuration for a persistent systemd-nspawn container on se0 that an AI agent owns and manages from its own copy of this repository. se0's side (the container, bridge, DNS zone, public routing and the agent runner) lives in [nixos-dotfiles](https://github.com/hilorioze/nixos-dotfiles).

[AGENTS.md](AGENTS.md) and [docs/](docs) describe the agentbox from the inside.

## A new agentbox

1. Add the machine to the end of se0's `virtualisation.agentbox.machines` in nixos-dotfiles: its name, the prefix of its tailnet preauth key and its SSH host key.
2. Create the private repository `agentbox-<name>` from this one, keeping this repository as the `upstream` remote.
3. Replace every `CHANGEME` (`rg CHANGEME`): the machine name and the owner's timezone in `host/default.nix`, the age recipients in `.sops.yaml`, the runner's key and the deploy key in `host/users/agent.nix`, and the secrets, encrypting each `secrets.yaml` with sops afterwards.
4. Rewrite this README for the agentbox: its name and what it adds to the template.
5. Put the other halves into nixos-dotfiles' secrets. se0 gets the agentbox's age key and TSIG secret under `services/agentbox/machines/<name>/`, the agent's Telegram bot token, chat and allowed users, the runner's SSH key and the same mcpproxy API key under `services/hermes/agents/<name>/`, a Fernet key as `services/hermes/provider-keys/<name>`, and its cliproxyapi key as `services/cliproxyapi/users/hermes-<name>/inference-key`. It also gets the bcrypt hash of the tailnet preauth key as `services/headscale/preauth-keys/agentbox-<name>/bcrypt-hash`. cex-nixos and fakesynology-nixos get the bcrypt hash of the agent's `credentials/cookie-browser/password` as `services/cookie-browser/users/agentbox-<name>/hashed-password`.
6. Add the public half of the agent's `credentials/github/deploy-key` to the repository as a deploy key with write access, and give se0's bootstrap token read access to the repository's contents.
7. Add the bot's id to `hosts/se0/features/services/bots/telegram-bot-api.nix` in nixos-dotfiles and log the bot out of Telegram's own server (`https://api.telegram.org/bot<token>/logOut`).
8. Add the agentbox's browser to `hosts/se0/features/services/authentik/agentbox-browser.yaml` in nixos-dotfiles, bound to its owner and to authentik's admins, and its provider to `embedded-outpost.yaml`.
