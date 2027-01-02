# Verify Delminio's client

What the client writes on your computer, what leaves it, and how to check that the files you got are the ones Delminio signed. Back to the [README](README.md).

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
curl -fsSO https://<your-delminio>/static/kit/aggancia.sh
printf 'rilasci@delminio.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOpJpAP6o9ATpruI8Stf85bQMwgmrVlsmY3JSvkDDwl0\n' > allowed_signers
ssh-keygen -Y verify -f allowed_signers -I rilasci@delminio.com -n delminio-kit -s FIRMA.sig < FIRMA
sha256sum aggancia.sh    # the result must appear in FIRMA
```

`<your-delminio>` is `app.delminio.com` on Delminio Cloud, or your own server.

## Verify the Delminio image

Delminio itself, the server you install with Delminio Enterprise, is a container image in our registry, `registry.delminio.com`, readable with the username and password you get from us. Besides the release signature written in your contract, every image is signed with [cosign](https://github.com/sigstore/cosign), and carries two signed attestations: its list of components and its build provenance. The cosign public key:

```
-----BEGIN PUBLIC KEY-----
MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAETPU176LEY0Al6uYVDrVC0Swz+VcS
pKV5ZijJ50d7lKJgU++x8wvtLXQVVgsdyeLXz0Pm0XEZk5nhCCSHt/C5xw==
-----END PUBLIC KEY-----
```

The same key is printed on [delminio.com/en/security](https://delminio.com/en/security). Compare the two, save it as `delminio-cosign.pub`, then:

```
docker login registry.delminio.com
cosign verify --key delminio-cosign.pub registry.delminio.com/delminio:<version>
cosign verify-attestation --key delminio-cosign.pub --type cyclonedx registry.delminio.com/delminio:<version>
cosign verify-attestation --key delminio-cosign.pub --type slsaprovenance1 registry.delminio.com/delminio:<version>
```

`<version>` is the number (`2.24.1`) or `latest`. The signatures are also recorded in Sigstore's public transparency log (Rekor), which keeps their hash, the signature and our public key, never the image. If you mirror the image into a registry of yours, verify it here first: not every copy tool carries the signatures along.

### The list of components

A CycloneDX SBOM made with [syft](https://github.com/anchore/syft): the operating system packages and the Python libraries in the image, with their versions and licences. `cosign verify-attestation` prints it in the attestation's payload.

### Build provenance

The provenance follows the [SLSA Provenance v1](https://slsa.dev/spec/v1.0/provenance) format. It is a format, not a claim: it doesn't state a SLSA level. It says what the release knows:

- `externalParameters`: the build code (`2026.12.16-f068d7e`, the day and the commit), the version number and the Dockerfile;
- `resolvedDependencies`: the commit of Delminio's source, which is closed, and the base image with its digest;
- `runDetails.metadata`: when the image was built.

### Who builds Delminio

Delminio is built on our own machine, from the commit named in the provenance, by our release script. It is published only after it has passed its tests on a separate test machine. The images aren't built by a hosted CI, so there is no third-party build attestation: the signature says the image comes from us.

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
| `.claude/commands/`, `.codex/hooks.json`, `.qwen/settings.json`, `.qwen/commands/` | The hooks and the `/opening` and `/closing` commands for Claude Code, Codex and Qwen Code, when a CLI does not take them from the plugin; for OpenCode and Grok Build they are in the two rows below |
| `.opencode/plugins/delminio.js` | Only where OpenCode is: Delminio's plugin for OpenCode, with the memory, the messages and the `/opening` and `/closing` commands. Outside git |
| `.grok/plugins/delminio/`, `.grok/rules/delminio.md`, `.grok/config.toml` | Only where Grok Build is: Delminio's plugin for your own `grok`, the rule that has it read the opening and the file that turns the plugin on. A `.grok/config.toml` of yours is not touched. Outside git |
| The git hooks `commit-msg`, `post-commit` and `post-rewrite` | They send a session's handoff to Delminio to be checked, and add the line `Delminio-Session: S<N> @<stamp>` to each commit (not in public repositories; the stamp, eight characters, says which Delminio the session belongs to, because the same repository can also be on another Delminio, which numbers its own sessions from S1; spaces in Italian write `Delminio-Sessione`, and both are read). When a commit is redone (a rebase, an amend) they tell Delminio which one, so the [review](https://delminio.com/en/guide/memory-review) does not count the same lines twice. A hook of yours that was already there is not replaced: the connection tells you the line to add |
| A few marks inside `.git/` | Where the safety copy is, whether the repository is public, the checks you have accepted |

On your computer, in your home folder:

| Where | What |
|---|---|
| `~/.config/delminio/<project>.token` | This computer's **token**: the key the client uses to talk to Delminio. Only you can read the file (600, in a 700 folder) |
| `~/.config/delminio/<project>.url` | Which Delminio that token belongs to: used when you disconnect a project |
| `~/.config/delminio/eseguibili.json`, `~/.config/delminio/ruoli/` | Which agent commands Delminio wrote here, and the channels of a role's agents |
| `~/.local/bin/` | The agents' commands (for example `opus`, `sol`) and the `delminio` command |
| `~/.local/share/claude/versions`, `~/.local/share/codex/versions`, `~/.local/share/qwen-code/versions` | The CLI versions chosen in the Agents view, downloaded from the official address and checked against their checksum, next to yours: your `claude` does not move |
| `~/.local/share/delminio/<fingerprint>/memoria` | The copy of the memories repository, which Claude Code reads as its index. Only if the computer can read the repository: without it, the index comes from Delminio in the opening |
| `~/.local/share/delminio/backup/` | The safety copy of what was there before the connection (only you can read it) |
| `~/.local/share/delminio/plugin` | The Delminio plugin for the CLIs |
| `~/.local/share/delminio/codex/<agent>` | The folder of each Codex agent: your login is linked there, not copied |
| `~/.local/share/delminio/opencode/` | The OpenCode versions chosen in the Agents view, checked against the npm registry's integrity, and the mark on the conversations to delete, if you chose it. Your OpenCode and its data (`~/.local/share/opencode`) are not touched |
| `~/.local/share/delminio/grok/` | The Grok Build versions chosen in the Agents view, checked against the checksum its maker publishes, and each agent's folder. Your sign-in stays in `~/.grok`, and Grok reads it from there |
| `~/.codex/config.toml` | Only if you use the Codex app and said yes to `delminio app-codex`: Delminio's plugin, its marketplace and the permission for its two tools. The rest of the file does not change ([The desktop apps](https://delminio.com/en/guide/desktop-apps)) |
| `~/.claude.json` | Only if Claude Code does not take the plugin: the line of Delminio's server for this project, without the token (the client reads it from its file) |
| `~/.local/state/delminio/errori-strumenti.jsonl` | The tool calls that failed, for `delminio errors`. It never leaves the computer |
| `~/.cache/delminio-*` | Temporary work: the state of the sessions, the commands waiting |

The token in `~/.config/delminio/` is readable only by you: treat it like a password.

Your agent sees Delminio as an MCP server with two tools, one that reads and one that writes. These are the names each CLI shows when it asks for a permission:

| CLI | The two tools |
|---|---|
| Claude Code | `mcp__plugin_delminio_memoria__delminio` and `mcp__plugin_delminio_memoria__delminio_write`; without the plugin `mcp__memoria__delminio` and `mcp__memoria__delminio_write` |
| Codex | `delminio` and `delminio_write`, in the `mcp__memoria` group |
| Qwen Code | `mcp__memoria__delminio` and `mcp__memoria__delminio_write` |
| OpenCode | `memoria_delminio` and `memoria_delminio_write` |
| Grok Build | `memoria__delminio` and `memoria__delminio_write` |

Scripts that a project keeps in `.delminio/` run on your computer with your permissions. Only the ones you wrote run on their own. One that arrives in someone else's commit stays off until you've read it and run `delminio accept`.

## What leaves your computer

- **To Delminio, with every message you send the agent:** the message and the end of the agent's previous answer, to find the relevant memories. Not kept.
- **To Delminio, while a session works:** the model name, the token counts and the type of activity that uses them (reading, searching, git, tests), never the command; kept for 90 days.
- **To Delminio, at the end of a session:** the handoff, to be checked, and the commit references (hash and repository). Never your code.
- **To Delminio, when an agent starts:** whether the folder already holds a project, whether it has a CI, a service or database migrations, and whether there are other repositories of the same owner next to it. They are yeses and noes: no file or folder names.
- **To Delminio, about the skills on this computer:** for the skills, commands, agents, plugins and MCP servers of your CLIs, the name, the description and the folder, to show them in the app. For a command with no description, its first line. For an MCP server, also its command or address, without the values of the variables, without what follows the “?” in the address, and with anything that looks like a key masked, in the command and in the address alike. Their text arrives only when someone asks to bring them into the team.
- **To Delminio, when you use it:** the files you and an agent exchange, kept for 7 days.
- **To your git:** the shared memories, with the deploy key you gave it.

Nothing else is read from your conversations, unless your admin turned on change sign-off in that repository. There, Delminio records a fingerprint of each message you write to the agent, and your words go into the commit message. For each commit it also records the files changed, the checks run with their outcome, and the sign-offs. If your admin has marked the repository as public in Delminio, your words stay out of the commit, and Delminio keeps them instead. Without that mark, they go into it.

The full list, server side included: [Your data](https://delminio.com/en/guide/your-data).

Security issues: [security@delminio.com](mailto:security@delminio.com) · [`SECURITY.md`](SECURITY.md)
