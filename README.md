# Delminio — the client

Shared memory for your AI coding agents: Claude Code, Codex, Qwen Code and OpenCode. This repository holds everything Delminio runs on your computer, so you can read it before you connect. The service itself runs on Delminio Cloud, in the EU, or on your own server with Delminio Enterprise. Its code is not here.

Published at [git.delminio.com/delminio-client](https://git.delminio.com/delminio-client) and on [github.com/delminio-dev/delminio-client](https://github.com/delminio-dev/delminio-client), updated with every release: same code, same signature.

```
git clone https://git.delminio.com/delminio-client
git clone https://github.com/delminio-dev/delminio-client
```

## Read before you connect

Connecting a project means asking your agent to follow [`agent/aggancia.en.md`](agent/aggancia.en.md). That file is here: read it first. It lists every command the agent will run. Nothing in your project's code is changed, and nothing needs administrator rights. `delminio disconnect` puts your settings back as they were.

File names are in Italian, as the service serves them: `aggancia` means connect, and `FIRMA` is the signed manifest.

## Every file is signed

The client installs a file only if it is listed in the release manifest, signed with Delminio's release key. That key is not on the server: a file changed on the server, Delminio Cloud included, never reaches your computer. When a new version comes out, the client checks the signature again before installing anything.

The release key:

```
rilasci@delminio.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOpJpAP6o9ATpruI8Stf85bQMwgmrVlsmY3JSvkDDwl0
```

The same key is printed on [delminio.com/en/security](https://delminio.com/en/security). Compare the two.

## Verify a release yourself

```
curl -fsSO https://<your-delminio>/static/kit/FIRMA
curl -fsSO https://<your-delminio>/static/kit/FIRMA.sig
printf 'rilasci@delminio.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOpJpAP6o9ATpruI8Stf85bQMwgmrVlsmY3JSvkDDwl0\n' > allowed_signers
ssh-keygen -Y verify -f allowed_signers -I rilasci@delminio.com -n delminio-kit -s FIRMA.sig < FIRMA
sha256sum aggancia.sh    # the result must appear in FIRMA
```

`<your-delminio>` is `app.delminio.com` on Delminio Cloud, or your own server.

## What it installs

In the project, kept out of git through `.git/info/exclude`:

| File | What it does |
|---|---|
| `.claude/delminio.sh` | The Delminio client: it talks to Delminio when the agent starts and while it works, and carries commands such as `delminio disconnect`. It holds Delminio's address and the path of the token, not the token |
| `.claude/lanciatori.sh`, `.claude/ganci-git.sh`, `.claude/worktree.sh`, `.claude/consumi.py` | Pieces of the Delminio client, which it reads when they are needed: how each CLI starts, the git hooks, a session's worktree and the token count of a conversation |
| `.claude/cantiere.py`, `.claude/backlog.py` | The Backlog client (`delminio backlog`) |
| `.claude/eseguibili.py` | The client that writes the agents' commands on the computer |
| `.claude/cassaforte.py` | The safe's client, which hands a command the secrets requested from the administrator |
| `.claude/firme.py` | The change sign-off client: the person's words in the commit message, and the `delminio signoffs` commands |
| `.claude/plugin.py` | The client that installs the Delminio plugin in the CLIs |
| `.claude/squadra.py` | The team client: its skills, commands, agents, MCP servers and plugins, and the approval they ask for on this computer |
| `.claude/settings.local.json` | Claude Code's local settings: Delminio's hooks next to yours, the plugin switched on in this project, the CLI's notes folder moved to Delminio's copy of the memories, which of Claude Code's built-in skills the model sees and the confirmation before another agent or a workflow (only what you have not already chosen yourselves) |
| `.claude/rules/delminio.md` | A rule for the agent: what to tell you if Delminio does not answer |
| `.claude/commands/`, `.codex/hooks.json`, `.qwen/settings.json`, `.qwen/commands/` | The hooks and the `/opening` and `/closing` commands for Claude Code, Codex and Qwen Code, when a CLI does not take them from the plugin |
| `.opencode/plugins/delminio.js` | Only where OpenCode is: Delminio's plugin for OpenCode, with the memory, the messages and the `/opening` and `/closing` commands. Outside git |
| The git hooks `commit-msg`, `post-commit` and `post-rewrite` | They send a session's handoff to Delminio to be checked, and add the line `Delminio-Session: S<N>` to each commit (not in public repositories; spaces in Italian write `Delminio-Sessione`, and both are read). When a commit is redone (a rebase, an amend) they tell Delminio which one, so the [review](https://delminio.com/en/guide/memory-review) does not count the same lines twice. A hook of yours that was already there is not replaced: the connection tells you the line to add |
| A few marks inside `.git/` | Where the safety copy is, whether the repository is public, the checks you have accepted |

On your computer, in your home folder:

| Where | What |
|---|---|
| `~/.config/delminio/<project>.token` | This computer's **token**: the key the client uses to talk to Delminio. Only you can read the file (600, in a 700 folder) |
| `~/.config/delminio/eseguibili.json`, `~/.config/delminio/ruoli/` | Which agent commands Delminio wrote here, and the channels of a role's agents |
| `~/.local/bin/` | The agents' commands (for example `opus5.5`, `sol6.2`) and the `delminio` command |
| `~/.local/share/claude/versions`, `~/.local/share/codex/versions`, `~/.local/share/qwen-code/versions` | The CLI versions chosen in the Agents view, downloaded from the official address and checked against their checksum, next to yours: your `claude` does not move |
| `~/.local/share/delminio/<fingerprint>/memoria` | The copy of the memories repository, which Claude Code reads as its index. Only if the computer can read the repository: without it, the index comes from Delminio in the opening |
| `~/.local/share/delminio/backup/` | The safety copy of what was there before the connection (only you can read it) |
| `~/.local/share/delminio/plugin` | The Delminio plugin for the CLIs |
| `~/.local/share/delminio/codex/<agent>` | The folder of each Codex agent: your login is linked there, not copied |
| `~/.local/share/delminio/opencode/` | The OpenCode versions chosen in the Agents view, checked against the npm registry's integrity, and the mark on the conversations to delete, if you chose it. Your OpenCode and its data (`~/.local/share/opencode`) are not touched |
| `~/.codex/config.toml` | Only if you use the Codex app and said yes to `delminio app-codex`: Delminio's plugin, its marketplace and the permission for its two tools. The rest of the file does not change ([The desktop apps](https://delminio.com/en/guide/desktop-apps)) |
| `~/.claude.json` | Only if Claude Code does not take the plugin: the line of Delminio's server for this project, without the token (the client reads it from its file) |
| `~/.cache/delminio-*` | Temporary work: the state of the sessions, the commands waiting |

The token in `~/.config/delminio/` is readable only by you: treat it like a password.

## What leaves your computer

- **To Delminio, with every message you send the agent:** the message and the end of the agent's previous answer, to find the relevant memories. Not kept.
- **To Delminio, while a session works:** the model name and the token counts, kept for 90 days.
- **To Delminio, at the end of a session:** the handoff, to be checked, and the commit references (hash and repository). Never your code.
- **To your git:** the shared memories, with the deploy key you gave it.

Nothing else is read from your conversations. The full list, server side included: [Your data](https://delminio.com/en/guide/your-data).

## Report a security issue

Email [security@delminio.com](mailto:security@delminio.com). See [`SECURITY.md`](SECURITY.md).

Docs: https://delminio.com/en/guide · Changes: [`CHANGELOG.md`](CHANGELOG.md) · Licence: [`LICENCE`](LICENCE): you may read and verify this code, not reuse it ⚖️
