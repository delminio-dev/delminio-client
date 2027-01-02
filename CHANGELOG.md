# Changelog

What's new in Delminio, week by week: the main changes first, then every version. Delminio Cloud and your own installations share the same numbers; yours is in [Settings → Plan and billing](https://delminio.com/en/guide/licence).


## Week of 28 December 2026

Delminio also works with **Grok Build**, which brings together Grok's CLI and Cursor's: with your own `grok` as it is, or with a Delminio agent. **Change sign-offs** can be checked with the tools companies already use: an in-toto attestation for every commit and the report in .json too, and Delminio Enterprise is also signed with cosign, with SBOM and provenance. The **first start** begins with a single question, and the rest arrives when the project gives a reason for it. The Dashboard shows the tasks assigned to you, and anyone who loses their phone and recovery code can start the vault over. In Delminio Cloud you can also sign in with Google and with GitHub.

### 2.45.0 — 2 January 2027

- **New**: [change sign-offs](https://delminio.com/en/guide/change-sign-off) are in every space and on every plan, included, and off until the admin turns them on. Before, you asked for them with the licence.
- **New**: a zone can ask for a single sign-off, from the person who guided the agent. On your own, on the files you choose, the merge waits for you; the report says that one person answers for it.
- **Improved**: there are now three plans, **Free**, **Pro** and **Enterprise**. Pro is for one person or for a team, and the Team plan is gone. During the beta everything stays on and free.
- **Improved**: the sign-off terms say what is written to GitHub and who runs the tests. If you had already turned sign-offs on, you accept the terms again.
- **Fixed**: the result of a sign-off check is deleted after 90 days, even in spaces that no longer use the check.
- **Fixed**: two openings at the same moment, in a space just created, no longer give an error.

### 2.44.0 — 2 January 2027

- **Improved**: a new version of Claude Code, Codex, Qwen Code, OpenCode or Grok Build is suggested only if it works with Delminio, and [once a week at most](https://delminio.com/en/guide/agents#updating-the-cli) for each CLI. Every night we try the newly released ones: the agent starts with its role, the memory answers, the checks stop a forbidden command. Before, the notice could come back every day.
- **Improved**: you choose an agent's version in two ways, **Stay on one version** or **Updates itself**. By default it stays, and the **Update** button changes it. Numbers no longer say “not yet tested”, which looked like a fault: a ⚠️ marks only the ones that don't work with Delminio.
- **New**: if an agent is still on a version later found not to work with Delminio, the [Dashboard](https://delminio.com/en/guide/dashboard) says so, and **Update** moves it to one that works.

### 2.43.0 — 2 January 2027

- **New**: the [sign-off check in the CI](https://delminio.com/en/guide/change-sign-off#in-a-ci) can no longer be bypassed from a pull request. On GitHub Delminio's app writes it, on Forgejo (from version 15) the approval of a “delminio” user opens it, and the file on the main branch always counts. Before, anyone who opened a pull request could change that file and turn it green. If you already use it, run `delminio signoffs ci` again.
- **New**: on GitHub the check turns green on its own at the last signature, without running the CI again, and there is no longer any key to paste among the secrets.
- **Improved**: the check before a merge recomputes the chain and the device signature of every change, as the report does. And the CI verifies the signature of the script it downloads from Delminio before running it.
- **Fixed**: a [protected decision](https://delminio.com/en/guide/protected-decisions#a-check-before-the-command) with its own check before the command also stops when the command is hidden: a git alias, `bash -c`, a variable. Before, the check only received the line as written, and a `git pf` got through. The checks you already have work as they are.
- **Fixed**: a connection interrupted halfway no longer leaves an empty file in the project folder, and the next one removes any left behind. Before, `git status` kept showing it.
- **New**: an [external agent](https://delminio.com/en/guide/external-agents#the-closing-in-detail) starts again from what it has left. In each of its tasks it keeps a **REMAINING** note that other agents can't shorten: at startup it finds it under every task, even one on hold, and the closing stops if it is missing. Before, at startup it only saw the titles, and written work got lost.
- **Changed**: when plans start, the Free plan will have two agents at once instead of three, and will include the [reviews](https://delminio.com/en/guide/memory-review) of memory and code. During the beta everything stays switched on, with no limits.
- **Improved**: you stay [signed in](https://delminio.com/en/guide/account#security) to Delminio as long as you use it. The sign-in ends after 30 days without opening Delminio, and after 90 days you sign in again in any case. Before, it lasted three days, and in Delminio Cloud you waited for a code by email every time. From **Security** you see where you are signed in and sign out everywhere else.

### 2.42.0 — 1 January 2027

- **New**: you can now sign up for Delminio Cloud from the [Android app](https://delminio.com/en/guide/account#account) too. Tap **Create your space**, type your email and the code we send you: your space is ready in about a minute. It also works in the browser, without Google or GitHub. Before, people without an account waited for a code that never came.
- **Improved**: on a phone, the first steps tell you that the rest happens on your computer, and where to pick up.
- **Improved**: on Android, in Delminio Cloud, **Install the app** takes you to the [Play Store](https://delminio.com/en/guide/phone-app). On iPhone you still add the app to your Home Screen.
- **Fixed**: the button in the invitation email still works after you have signed in from another device, and takes you to your space. Before, it said the invitation had already been used.

### 2.41.5 — 1 January 2027

- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard), among a session's heaviest sources, work commands are split by kind: reading, searching, git, tests, scripts, machines. Before, they were a single entry, often the biggest one. Delminio only receives the kind, never the command.
- **Improved**: when you ask an agent how many tokens the sessions have used, the answer is one line per session and takes up much less context. Ask for one by name to see its details.
- **Improved**: agents read the whole [memory](https://delminio.com/en/guide/memories) they are working on, instead of opening one piece at a time: they don't miss a rule, and overall they spend the same or less.

### 2.41.4 — 1 January 2027

- **Fixed**: when you change where a [team plugin](https://delminio.com/en/guide/plugins) comes from, computers move to the new one once the person has accepted it. Before, people who already had it stayed on the previous one, and on Grok Build the agent could start without it.

### 2.41.3 — 31 December 2026

- **Improved**: the [Sign-offs](https://delminio.com/en/guide/change-sign-off) view says at once what it is, a check in your CI that stops the merge, and each card takes one or two lines. The rest opens in the guide, at the right paragraph, from the book symbol.
- **Improved**: the guide explains how to connect your [git account in the app](https://delminio.com/en/guide/change-sign-off#your-git-account-in-the-app) to read a commit before signing it, and says that the key to the [vault](https://delminio.com/en/guide/vault#delegates) is also on the delegates' phones.
- **Fixed**: in the exceptions and in the CI keys, on the phone, the name is no longer squeezed into a narrow column next to the date.

### 2.41.2 — 31 December 2026

- **Fixed**: a secret deleted on its own can be recovered from the [trash](https://delminio.com/en/guide/vault#the-trash) even if the vault is deleted or made again afterwards. Before, it stayed in the list, but nothing could open it any more.
- **Fixed**: in Delminio Enterprise, an admin who doesn't have access to the [Vault](https://delminio.com/en/guide/vault#another-admin) yet can no longer add a delegate, who received the key in their place.
- **Improved**: in Delminio Enterprise, when you change the [password](https://delminio.com/en/guide/access#the-teams-accounts) of someone who opens the Vault, Delminio asks for your passkey. Without that confirmation, their new devices don't receive the key; the ones already in keep working.
- **Fixed**: in Delminio Enterprise, the number on the Vault in the menu counts only what is waiting for you. Before, it also counted devices that were already in.
- **Fixed**: a very long command, checked by the [protected decisions](https://delminio.com/en/guide/protected-decisions), no longer slows Delminio down for everyone.

### 2.41.1 — 30 December 2026

- **Improved**: the two default [reviews](https://delminio.com/en/guide/memory-review) have names that don't get mixed up: the “codebase review” and the one of the “memories”. The first was called “memory review”, and they looked like the same one. If you had given it a name of your own, it stays.
- **Fixed**: when it suggests a review, the agent calls it by its name. Before, from the second time on, the name didn't reach it, and two different reviews looked the same to you.

### 2.41.0 — 30 December 2026

- **New**: a request for a secret reaches the person who started the agent, if they can grant it: their phone rings, and the other [admins](https://delminio.com/en/guide/vault#when-an-agent-asks) aren't disturbed. If they open the Vault they find it folded, with the name of who decides it.
- **New**: a [delegate](https://delminio.com/en/guide/vault#what-changes-for-the-delegate) works on their own. They add their own secrets, accept the ones their agent deposits, delete and recover them; their second phone receives the key from the first.
- **New**: in Delminio Enterprise you can invite a person as a delegate from the start: the link carries the Vault's key too.
- **Improved**: anyone who has entered the Vault sees it straight away, with the requests at the top. Before, the notifications screen covered everything until they completed or skipped it.
- **Improved**: if your devices don't receive notifications, the Vault tells you, even when another admin receives them.
- **Improved**: when a vault has been deleted and made again, the agent asks you and carries on with a single command. Before, it told you to delete a file, which also held the vaults of other spaces.
- **Improved**: when a [protected decision](https://delminio.com/en/guide/protected-decisions#exceptions) blocks a commit or a command, you no longer get a notification for every stop. The agent fixes it and carries on; if the work has to go through as it is, it asks for the exception and writes you the reason. Anyone who commits by hand asks for it in the app.
- **Improved**: an exception request closes by itself when the same files pass the check, or when the decision no longer blocks. Before, it stayed open, and approving it later let the next mistake through.
- **Fixed**: when a decision blocks a commit or a command, the agent also receives the alternative written in the decision. Before, it only received it for third-party data.

### 2.40.0 — 30 December 2026

- **New**: what you delete from the [Vault](https://delminio.com/en/guide/vault#the-trash), a secret or the whole vault, stays in a trash for 30 days, encrypted. A device that held the key, or the recovery code, brings it back.
- **Improved**: deleting the vault is at the bottom of “Who holds the key”, away from anyone who is just entering. The button lights up after you type “DELETE EVERYTHING”, and if another admin can open the vault they must approve, even after you removed their devices.
- **Improved**: deleting a secret and removing a device ask for the passkey, and anyone whose device is removed gets a notification.
- **Improved**: before you take the role, or the account, away from the only person who can open the vault, Delminio says so and asks you to confirm.
- **Fixed**: in Delminio Enterprise, a second admin entering a vault that was still empty made its key again: the first one was locked out, and the recovery code they had just saved stopped working. Now they receive the key like everyone else.

### 2.39.0 — 29 December 2026

- **New**: in Delminio Enterprise, anyone you make an admin or a delegate gets into the [Vault](https://delminio.com/en/guide/vault#another-admin) with no further approval. You confirm once with your passkey, when you give them the role or invite them: the key reaches them by itself, even if your phone is off.
- **Improved**: a new phone receives the Vault's key from another device, without typing the recovery code. In Delminio Cloud an admin can request approval for their device instead of using the code.
- **Improved**: anyone activating their phone in the Vault sees one step per screen.
- **Fixed**: an admin without the key on their phone could delete everyone's secrets while thinking they were activating their own device. Now, if another admin still has the key, “Start over” waits for their approval, and says beforehand how many secrets and which devices will be lost.

### 2.38.7 — 29 December 2026

- **Improved**: in Delminio Cloud, a search in the memories and the start of an agent respond the same way even with many more projects and agents working at once. Before, their time grew with every space that was created.
- **Improved**: the Android app is less than half the size it was.
- **Fixed**: in Delminio Cloud, while someone else's space was being created, the list of [agents](https://delminio.com/en/guide/agents) could answer with an error for a few moments.

### 2.38.6 — 29 December 2026

- **Improved**: the installed app reopens without asking the server for files that haven't changed, and with no network it also opens from a link to a view.
- **Improved**: the rules your agents read, the guide and the installation texts say for every CLI what it keeps on disk, how it is installed and how a session is opened, for OpenCode and Grok Build too.
- **Improved**: the backup the [connection](https://delminio.com/en/guide/faq) makes before touching anything also takes the instructions and settings of OpenCode and Grok Build, and the agent goes through them with you.
- **Improved**: Delminio suggests today's versions of Claude Code, Codex, Qwen Code, OpenCode and Grok Build, each one tried.
- **Fixed**: a passing failure of Google's or Apple's notification service no longer removes your phone from the ones that receive notifications. Before, after five undelivered alerts in a row, it stopped receiving them until you reopened the app.
- **Fixed**: with an OpenCode agent and its [conversations on disk](https://delminio.com/en/guide/agents) set to be deleted, the prompts you had typed, the output of commands and the copies of files stayed behind, and a conversation launched with `run` stayed whole. Now they go with the conversation; yours stay.
- **Fixed**: on the [Dashboard](https://delminio.com/en/guide/dashboard), for a session on OpenCode, where the tokens come from reads item by item again. The total was right, but tools and commands all ended up under “other”.
- **Fixed**: on OpenCode an automation that runs a command goes through the same checks as a command: before, it could delete a session's working folder with unsaved work inside. The same goes for the route OpenCode 2.7 opened to scripts.

### 2.38.5 — 29 December 2026

- **Improved**: the [Skills](https://delminio.com/en/guide/skills) view also shows what Grok Build reads: skills, commands, agents and MCP servers, the project's, yours and the ones Grok brings with it. A skill can also be switched on and off for Delminio's Grok Build agents; your own `grok` stays as it is.
- **Improved**: the [Skills](https://delminio.com/en/guide/skills) view also shows what OpenCode reads, from its folders and its `opencode.json`, and a skill can be switched on and off for Delminio's OpenCode agents. Your own `opencode` stays as it is.

### 2.38.4 — 29 December 2026

- **Fixed**: an agent on Grok Build gets the team's [skills, commands and servers](https://delminio.com/en/guide/skills) even when the computer also has Claude Code with the same team. Before, it started without them, and nothing said so.
- **Improved**: for Grok Build, the Dashboard shows how much context a session uses, and the [Plugins](https://delminio.com/en/guide/plugins) view lists the installed plugins.
- **Fixed**: an agent that can't be prepared on a computer, for example because its provider comes from a newer version of Delminio, no longer stops the others. Before, the commands already written in that round stopped updating.
- **Fixed**: a [protected decision](https://delminio.com/en/guide/protected-decisions) on a command no longer stops someone who only mentions it in a question to `grok`, as with the other CLIs.

### 2.38.3 — 28 December 2026

- **Improved**: the live demo of Delminio Cloud shows a sample [vault](https://delminio.com/en/guide/vault), with a request waiting and the log, and two agents at work. The dates stay current. Before, the vault was empty and the data stopped at the day the demo was prepared.
- **Improved**: the sign-in page says right away how you get in: with Google, with GitHub, or with a code by email.
- **Fixed**: on wide screens the bottom of the menu, with the Guide, your name and the gear that opens [Settings](https://delminio.com/en/guide/settings), ended up below the edge of the window.
- **Fixed**: in the [vault](https://delminio.com/en/guide/vault), a secret assigned to a delegate shows the person's name. Before, it showed their login.

## Week of 21 December 2026

### 2.38.2 — 27 December 2026

- **Fixed**: a [protected decision](https://delminio.com/en/guide/protected-decisions) on a command recognises it in parentheses and inside `$(…)` too, customer data included. Before, for example, `(cd project && git push --force)` went through.

### 2.38.1 — 26 December 2026

- **Fixed**: in Delminio Cloud, [Account](https://delminio.com/en/guide/account#account) says how you sign in and [Security](https://delminio.com/en/guide/account#security) whether two-step verification is on. Before, both lines were missing.

### 2.38.0 — 26 December 2026

- **New**: [Settings](https://delminio.com/en/guide/settings) now live in one place. The gear next to your name, at the bottom of the menu, opens them as cards: what is yours at the top, what belongs to the space below. **Access** is now called [People](https://delminio.com/en/guide/access), and the settings you had before are in **The project**. Old links still work.
- **New**: [Where you are signed in](https://delminio.com/en/guide/account#security) lists the browsers and phones that get into your account. You sign out one, or everything else at once.
- **New**: in [Account](https://delminio.com/en/guide/account#account) you see what you sign in with, read again the documents you accepted and download a copy of your data.
- **New**: [Plan and billing](https://delminio.com/en/guide/licence) says which plan you have and how many people and spaces it covers. During the beta it also counts the sessions still missing for founder pricing.
- **Fixed**: when you turn notifications on or off, the card shows it at once.
- **Fixed**: with `delminio accept` and with the Backlog's auto-checks you read the whole of what you are about to accept, and no hidden character can change what you see. Before, a long script stopped at 4,000 characters without saying so.
- **Fixed**: with Grok Build, two tools finishing at the same instant could make the agent lose a message from another session.
- **Fixed**: a command with dozens of repeated options slowed down the check of [protected decisions](https://delminio.com/en/guide/protected-decisions).

### 2.37.0 — 24 December 2026

- **New**: Delminio works with [Grok Build](https://delminio.com/en/guide/agents#agents-on-grok-build), the `grok` program that brings together Grok's CLI and Cursor's. Connect the project and open your own `grok`: memories, protected decisions, messages and the handoff are already there, with no command to change. Or add the `grok-build` agent, with its role, from the **Agents** view.
- **Improved**: an agent that calls a Delminio tool with the wrong name gets the right one and how to use it, and corrects itself at the first try.
- **Improved**: the agent with OpenCode's free models tries several at once, and starts in a few seconds at the first launch of the day.
- **Fixed**: when you connect a second clone of the same repository to another Delminio, the connection script runs only if it's signed by us, like everything else.
- **Fixed**: the **Effort** choice no longer appears for Qwen Code agents, where it had no effect.

### 2.36.1 — 24 December 2026

- **Fixed**: a [protected decision](https://delminio.com/en/guide/protected-decisions) that blocks a command also recognises it after `sudo -n`, `xargs -n 1`, `timeout -s KILL` and the other options of these commands. Before, for example, `sudo -n git push --force` got through.

### 2.36.0 — 24 December 2026

- **New**: a plugin for Claude Code connects a project to Delminio. Install it with `/plugin install delminio --marketplace delminio-dev/delminio-client`, then tell the agent “connect this project to Delminio”. Before running the [connection](https://delminio.com/en/guide/first-steps), it checks that it's signed by us.
- **Fixed**: when you connected a project from inside Claude Code, the first session could start without Delminio's tools: the agent couldn't read or write the memories.

### 2.35.0 — 24 December 2026

- **New**: an admin of several [spaces](https://delminio.com/en/guide/spaces#working-in-another-space) works in another one without opening another agent, with the address: `How we release@Backend` for a memory, `B12@Backend` for a task, `S12@Backend` for a handoff. Without the address the agent stays in its own space. It also works between the spaces of Delminio Cloud.
- **New**: a shared [external agent](https://delminio.com/en/guide/external-agents#the-same-consultant-for-several-spaces) can be the same in every space, for people who are in the main one too: the same memories and the same handoff, plus the repos and tasks of the space it works in. You turn it on in the Agent roles view; someone who is only in one space always has their own, separate.
- **New**: an external agent sends you a file, and you find it in the [Files](https://delminio.com/en/guide/files) view with the notification: `bash invia.sh consegne/page.html`.
- **Improved**: an agent that touches another space's repo sees that space's [protected decisions](https://delminio.com/en/guide/protected-decisions), if the person is in both. Before, it only said the repo belonged to another space.
- **Fixed**: a new external agent's workspace has `aggiorna.sh` from the first start, and the admin can also delete, with the tool, a memory written by an agent role.
- **Fixed**: a [protected decision](https://delminio.com/en/guide/protected-decisions) that blocks a command with a slow check could let it through: the agent's CLI stopped waiting after ten seconds, even when the decision gave it thirty. The check now has all its time, and with Codex it stops before the CLI does.
- **Fixed**: on a computer connected to two different Delminio Enterprise installations, disconnecting a project from the first also sent it the key of the second. It happened only with 2.33.1 and 2.34.0. If you disconnected a project that way, revoke that computer's key in the second Delminio, from [your account](https://delminio.com/en/guide/account), **Security** tab, and connect it again.
- **Fixed**: in the [Dashboard](https://delminio.com/en/guide/dashboard) and in the comparison with the files, the names of some memories also reached people who cannot read them: a member tied to a role, or a key that does not open the reserved ones.
- **Fixed**: with two agents opened together on the first day, the [first start](https://delminio.com/en/guide/first-steps#the-first-start) items were created twice.
- **Fixed**: when an OpenCode answer was cut halfway, the tokens of that conversation were no longer counted.
- **Fixed**: the safety copy made before connecting a project does not follow links that leave the repository, and finds your Qwen Code instructions even if you moved its folder.
- **Fixed**: on OpenCode a long text from Delminio could reach the agent with a few broken accented letters.

### 2.34.0 — 23 December 2026

- **New**: in the [vault](https://delminio.com/en/guide/vault#categories) a category can hold others, like `office/nas`. With many secrets the list starts closed, with the number next to each category, and **Rename or move** changes a whole one without touching the values.
- **New**: you assign a [delegate](https://delminio.com/en/guide/vault#assigning-secrets) every secret in a category with one tick. It applies to the ones inside at that moment.
- **New**: the agent can request [time-bound access](https://delminio.com/en/guide/vault#time-bound-access) for a single category instead of every time-bound secret. You read the names in the request, and the approval covers those.

### 2.33.1 — 23 December 2026

- **Fixed**: a [protected decision](https://delminio.com/en/guide/protected-decisions) that blocks a command recognises it inside a tool that wraps it to shorten its output too, like `rtk git push`. On OpenCode a plugin like that let it through.
- **Fixed**: an [OpenCode agent](https://delminio.com/en/guide/agents) always starts with the role and the model chosen in Delminio, even if your OpenCode settings have a default agent of your own. Before, yours started instead, without Delminio's rules and without saying so.
- **Fixed**: [Qwen Code agents](https://delminio.com/en/guide/agents) respect what you denied in your own Qwen Code, and receive your `QWEN.md`, your rules and your skills. A “don't read `.env`” did not apply to Delminio's agent.
- **Fixed**: a Qwen Code agent finds the provider's key even if you moved its folder with `QWEN_HOME`, or keep it in its `.env`.
- **Fixed**: after disconnecting a project that uses the pre-commit framework, no commit went through any more: a Delminio hook was left calling a removed file.
- **Fixed**: with two projects connected to the same space, disconnecting one also removed the other's agents and `delminio` command from the computer.
- **Fixed**: when connecting a computer, Delminio can install OpenCode too (`--install opencode`), like the other CLIs.
- **Improved**: if Delminio's connection in a project is gone, for example after renaming the folder, commits go through and tell you so. The line to add to husky or lefthook does the same: a colleague who doesn't use Delminio isn't blocked.
- **Improved**: a Qwen Code agent no longer asks you to confirm every read of Delminio's memory.

### 2.33.0 — 23 December 2026

- **Improved**: when a service document changes, the page that asks you to confirm it says which ones changed and what's new.

### 2.32.1 — 23 December 2026

- **Improved**: in Delminio Cloud, the first time you sign in with GitHub to an [account](https://delminio.com/en/guide/account#account) you already have, we also ask for the code by email; after that, GitHub is enough. GitHub does not check addresses again: one from an old job would still have let someone in.

### 2.32.0 — 23 December 2026

- **New**: in Delminio Cloud you can also sign in [with Google](https://delminio.com/en/guide/account#account), and if you don't have a space yet, you create it from there. If you already have an account and the address is neither Gmail nor Google Workspace, the first time we also ask for the code by email: Google does not guarantee that it is still yours. From Google we keep the account identifier and, if you sign up from there, the email address you choose: the privacy notice for individuals says so.

### 2.31.0 — 23 December 2026

- **New**: in Delminio Cloud you can also sign in [with GitHub](https://delminio.com/en/guide/account#account), if your account's email address is verified there. If you don't have a space yet, you create it from there, without going through the site. From GitHub we keep the account identifier and, if you sign up from there, the email address you choose: the privacy notice for individuals says so, and at your next sign-in we ask you to confirm it.
- **Improved**: when you update Delminio, Codex keeps the approval you already gave to its hooks. It asks again only for the ones that changed.
- **Fixed**: in Delminio Cloud the sign-in page follows the language chosen in the app, no longer the browser's.
- **Fixed**: if you are in more than one space, you are greeted with the name you gave yourself, not the one taken from your email address.
- **Fixed**: in the Dashboard, a review past its threshold read “18 of 7 days”. Now it says how many days have passed and when it was due.
- **Fixed**: on a device without the vault's key, the recovery code reminder said that device still opened the vault. Now it tells you to create the new code from a device that has the key.

### 2.30.0 — 23 December 2026

- **New**: the [first start](https://delminio.com/en/guide/first-steps#the-first-start) begins with one question, who you are and what you want to do, instead of ten tasks. If the project already exists, the agent offers a tour of the code, one area at a time. The rest arrives when the project gives a reason for it, and if you say no it isn't repeated. The tasks of the old first start that nobody had touched close by themselves; the ones you worked on stay.
- **New**: after four weeks a follow-up suggests rereading the answers of the first day.
- **New**: when you create a space you say who it's for. If it's for someone else, the questions about the project wait for that person.
- **Improved**: if you are in more than one space, the box that approves a computer says which space it will join.
- **Improved**: in the Dashboard, the tasks waiting for your decision are one line that takes you to the Backlog, where you approve or reject them. The buttons stay in the Dashboard for exceptions, because an agent is stopped there.
- **Improved**: if you are on your own in the space, approving a task no longer asks who to give it to. You assign it afterwards, and external agents have a group of their own.
- **Fixed**: with more than one space, the people you can assign a task to also included those who work only in another space.
- **Fixed**: a commit with a very large number of files didn't reach Delminio, and with [sign-offs](https://delminio.com/en/guide/change-sign-off) on it was left without its own.
- **Fixed**: when you connected an empty folder, the agent asked for a repository and a GitHub account. Now it sets up the folder by itself.
- **Fixed**: on the phone, the text of a task with a long path ran off the screen.

### 2.29.4 — 23 December 2026

- **Improved**: if you're signing in for the first time, you find a welcome instead of “Service agreements”. The agreements to read and accept are the same.
- **Improved**: when an agent searches the guide, a table arrives whole and together with the paragraph that introduces it. An agent asking for the list of commands used to get the sentence that announces it, not the list.
- **Improved**: in Delminio Cloud, the privacy notice for individuals now names the skills, commands, agents, plugins and MCP servers on the computer, cookies, technical only, and the words Delminio keeps when sign-offs are on in repositories marked as public. In spaces for work, the data processing agreement also names the computer's tools and those words. At your next sign-in we ask you to confirm the updated documents.
- **Improved**: the Dashboard says what each of the two reviews looks at, and writes dates with the name of the month.
- **Fixed**: the [Your data](https://delminio.com/en/guide/your-data) page says exactly what reaches Delminio about the skills on your computer, and that your words stay out of the commit only in repositories marked as public.
- **Fixed**: if the command or the address of an MCP server contains something that looks like a key, it stays on your computer even when it sits in the path of the address or in a header; the card shows it as `•••` ([Skills](https://delminio.com/en/guide/skills)).
- **Fixed**: the button in the sign-in email opens the page in the language of the email.
- **Fixed**: the first steps in the Cloud no longer include the licence, and if you said you don't have an agent you find the command straight away, without being asked again how to connect.
- **Fixed**: the questions of the first start are no longer at the top of the Backlog among those waiting for an answer. Your agent asks them in the chat, one at a time.

### 2.29.3 — 22 December 2026

- **Improved**: in a new space the Dashboard shows only the first steps. The rest appears when the first agent opens a session, and the tasks for setting up have a line of their own instead of sitting among the questions waiting for you.
- **Improved**: the link that approves a computer opens a single question, with the computer's name and the code to compare, instead of taking you into your account settings.
- **Improved**: in the first steps, if you choose “Nothing: I want to try for free” you go straight to the command to run, and the agent guiding you no longer asks for what it can see by itself.
- **Improved**: in an English space the options of `delminio vault` have English names: `--from-file`, `--time-bound`, `--all-time-bound`, `--category`. The previous ones still work ([The vault](https://delminio.com/en/guide/vault)).
- **Fixed**: the name you entered when signing in showed in the menu only after reloading the page, and the acceptance checkbox sat above its sentence.
- **Fixed**: if you were already signed in and opened the live demo in the same browser, you lost your session. The demo now has a button to go back to your space, and when it expires you go back there on your own. And the demo no longer opens with a notice if you have notifications on.

### 2.29.2 — 22 December 2026

- **Improved**: agents receive the guide as it is written. A long list arrives whole, instead of stopping halfway, and a command arrives together with the sentence that explains it.
- **Improved**: **Bring to the team**, in the Skills view, is also for members with the **Team** area, not only for the admin ([Skills](https://delminio.com/en/guide/skills)).
- **Improved**: the guide explains what to do when the agent can't talk to Delminio, how to install and update Delminio Enterprise, and has examples for the vault, the follow-ups and the protected decisions ([Frequently asked questions](https://delminio.com/en/guide/faq)).
- **Improved**: for the auditor there is a public document on how to verify change sign-off without Delminio, with the client alone.
- **Fixed**: a command with an asterisk or a “greater than” sign, read from the guide by an agent, arrived without that sign.
- **Fixed**: with “Multiple agents” off, the agent did not get the files sent from the phone, the exceptions granted and the secrets granted.
- **Fixed**: in English spaces created from the site, the review of the memories had an Italian name and pointed to a memory that isn't there. It's now in the language of the space, also in the ones already open.
- **Fixed**: in the first steps, the choice “Nothing: I want to try for free” (and the others under “What do you already have?”) could switch off by itself before you saved it, when the network dropped and came back.
- **Fixed**: at closing, the agent reported a git error if you hadn't connected a repository for the memories yet. Nothing is broken, and it no longer says so.

### 2.29.1 — 22 December 2026

- **Improved**: on Delminio Cloud, if you sign in with an account that isn't in any space yet, the page tells you how to get an invitation from your team or ask for a space of your own, and the button opens the site in your language.
- **Fixed**: when an agent gave its session while editing a memory, Delminio replied that the field had been ignored. The change was saved: the warning no longer appears.

### 2.29.0 — 22 December 2026

- **New**: with GitLab the sign-off check also runs on pushes to the main branch, as on GitHub and Forgejo. Run `delminio signoffs ci gitlab` again and update the piece in your file ([Sign-offs](https://delminio.com/en/guide/change-sign-off)).
- **New**: after a rebase, the checks of a sign-off zone run again on the last commit of the branch; for the others, the Sign-offs view and the report say which commit they ran on.
- **Improved**: if the kit's embedder doesn't start, Delminio Enterprise turns on anyway and search goes by words; the installer says why and how to fix it.
- **Improved**: the sign-off report works out the state of every change again from the chain, counts words that were changed or removed, and its data has one more column, `words_verified`. `delminio signoffs chain` also checks every device's signature again.
- **Improved**: when a personal agent moves to the new model, the notice is read and decided by the person who keeps it, not by the admin.
- **Improved**: a decision about a command, such as `git push*origin*`, also applies when the agent writes it with `git -C`, `sudo` or inside `bash -c`.
- **Fixed**: a file renamed or moved in the memory repository sent its memory to the trash; and a change made in Delminio while the repository's changes were coming in could be lost. Now the memory stays, and the two versions become a conflict to look at.
- **Fixed**: a memory or role shared with all spaces replaced the one a space was keeping in the trash.
- **Fixed**: between two spaces, when many long messages arrived together, the last ones never got there.
- **Fixed**: when a role was renamed, its agent lost its handoffs, its items and the skills given to it.
- **Fixed**: in sign-offs, a file moved out of the zone, a change that differed only in spaces, a merge that threw away one branch's changes, and a rejected change redone as another commit all passed as already signed.
- **Fixed**: in the vault, after starting over from scratch the earlier proposals remained, and the devices still counted the one of a person who is no longer an admin.
- **Fixed**: when connecting a repository that carried someone else's connection with it, Delminio could read the key from a file named by that repository. Now it neither reads it nor runs it.
- **Fixed**: when moving a repository from one Delminio to another, a refusal left it disconnected from both.
- **Fixed**: when a new model took the place of the previous one, “A Claude subscription” in the first steps turned nothing on, and the agent's description still named the earlier model.

### 2.28.5 — 22 December 2026

- **New**: Claude Code and Codex agents are named after their family — `opus`, `sonnet`, `sol`, `astra` — and follow the latest model of the family tested with Delminio: when Opus 5.6 comes out they switch to it automatically, and the Dashboard says so once, with **OK** and **Back to** for anyone who prefers the previous model. With this update `opus5.5` becomes `opus` and `sol6.2` becomes `sol`; agents with your own names keep them. To keep an agent on one model, pick that model in its card ([Agents](https://delminio.com/en/guide/agents)).
- **Improved**: the commands of an agent that lives in several spaces on the same computer name the spaces by their name, not their technical one.
- **Improved**: with several sessions running, the agent tells you straight away, in one line, about anything that changes direction, a fault or a choice it made, instead of only in the summary.
- **Improved**: when a mistake comes back in several sessions, the agent looks for the cause first and, where possible, suggests fixing it at the source, instead of adding a rule or a skill.

### 2.28.4 — 21 December 2026

- **New**: in the Android app and on the Delminio Cloud sign-in page, “Try the demo” under “Sign in” opens the live demo, no sign-up.
- **Improved**: new Codex agents using GPT-6.3 Astra have a 500,000-token context window.
- **Improved**: in the live demo of Delminio Cloud, an action that can't be done there opens a box in the page, with “Start free” and “Close”, instead of the browser's alert.
- **Fixed**: Codex could be blocked from reading handoffs in parallel at startup. When a command ran in another project, Delminio could apply the original project's decisions.
- **Fixed**: the live demo no longer shows memory reviews, which can't be done there and looked overdue.

### 2.28.3 — 21 December 2026

- **Fixed**: `delminio why` named the person in the session by their login, not by the name readers see, as in the app.

### 2.28.2 — 21 December 2026

- **Fixed**: the live demo of Delminio Cloud showed the line “Your memories live only in Delminio” with “Connect a repository”, and CLI updates with “Update” and “Later”, which cannot be used there. They no longer appear.

## Week of 14 December 2026

### 2.28.1 — 20 December 2026

- **Fixed**: in Delminio Cloud, the live demo opened from a link on a phone with the Delminio app installed asked you to sign in with your email. It now opens in the browser, as on a computer. And the demo no longer shows the first steps, which can't be done there.
- **Fixed**: in Delminio Cloud, right after the live demo was refreshed, the first visit could say “The demo is not available”.
- **Fixed**: when adding a passkey after confirming by email, the word “null” appeared under the name field.

### 2.28.0 — 20 December 2026

- **New**: Delminio Cloud has a live demo. `app.delminio.com/demo` takes you in with one click, without signing up, to a sample space with real agents, Backlog and decisions: you can look at everything, and nothing there can be changed.

### 2.27.0 — 20 December 2026

- **New**: in Delminio Enterprise the installation kit brings the [embedder](https://delminio.com/en/guide/embedder) alongside Delminio, on by default and already connected: `bge-m3`, which runs on the processor alone too. Semantic search works from day one, and the text of memories never leaves your machine. Existing installations stay as they are.
- **Fixed**: in a freshly installed Delminio Enterprise, semantic search didn't find memories until the first restart, and never found the tasks created at first start. Now the vectors are computed as soon as you paste the licence.

### 2.26.1 — 19 December 2026

- **Fixed**: in the [Vault](https://delminio.com/en/guide/vault), the button to start over looks like the other red buttons, and the confirmation word's field starts empty.
- **Fixed**: on Delminio Cloud, in a space without [sign-offs](https://delminio.com/en/guide/change-sign-off), the passkey couldn't be added (“Not Found”) and the [Vault](https://delminio.com/en/guide/vault) couldn't be turned on.
- **Fixed**: in the [Git](https://delminio.com/en/guide/git) view, the person who closed a session shows with their name in the space, not their login.

### 2.26.0 — 19 December 2026

- **New**: in the [Vault](https://delminio.com/en/guide/vault), an admin who has lost every device and the recovery code too can start over: type “start over”, confirm with your passkey, and Delminio deletes the secrets, devices, requests and delegates; then you create a new vault, with its own code. The old secrets don't come back: nobody holds their key, not even us.

### 2.25.2 — 19 December 2026

- **Improved**: the [Trash](https://delminio.com/en/guide/trash) has its own page in the guide: what you see, who sees what, restoring, deleting for good and having it empty itself.
- **Improved**: the Delminio Enterprise Licence, version 1.9, also carries in its annex the key the image is signed with, next to the release key, which is still the one that counts. Anyone who accepted version 1.8 does not need to accept it again.
- **Fixed**: in [sign-off](https://delminio.com/en/guide/change-sign-off), the guide says how attestations are really checked when the computer lacks the tools to verify their signature, and that loading the `.json` report again updates the records only if your platform supports it.

### 2.25.1 — 18 December 2026

- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard), “For you, now” also lists the tasks assigned to you, each one a tap away: an urgent task of yours did not show there before.
- **Fixed**: tasks without priority are the same in the Dashboard's number, in the [Backlog](https://delminio.com/en/guide/backlog) list it opens and in the commands' list: the number used to count the things to decide too, and the list also showed tasks given to external agents, which now have a group of their own.

### 2.25.0 — 18 December 2026

- **New**: in [change sign-off](https://delminio.com/en/guide/change-sign-off), `delminio signoffs attest` writes an attestation in in-toto format for every signed commit, signed by Delminio with your space's key: the people who check your software with cosign verify it with the tools they already use.
- **New**: the [sign-off](https://delminio.com/en/guide/change-sign-off) report also comes out as `.json`, one record per commit, to load into the compliance platform you use and write your own rules on top.

### 2.24.2 — 16 December 2026

- **New**: every version of Delminio Enterprise is also signed with cosign, together with the list of its components (SBOM) and its provenance: your company checks it with the tools it already uses. The commands are in `INSTALLA.en.md` and the key on the Security page of delminio.com; the signature written in the contract is still the one that counts.
- **New**: reconnecting a project that is already connected to another Delminio — from Cloud to your own installation, for instance — now stops and asks whether to move it or keep a second clone, instead of changing the connection without a word.
- **Improved**: in commits, the session reference also says which Delminio it comes from, so a session of another Delminio is never mistaken for one of yours.
- **Fixed**: the [guide](https://delminio.com/en/guide/what-delminio-is) stays on the page you opened last even when an earlier request failed, and memories in the [Usage](https://delminio.com/en/guide/usage) open from their full title.
- **Fixed**: in the isolated workspace, a slow read of the repositories could save an empty choice; now it waits until the list has arrived.
- **Fixed**: the daily counts in the [Usage](https://delminio.com/en/guide/usage) follow your time zone, and the dates of CLI tests in [Agents](https://delminio.com/en/guide/agents) no longer shift by a day.

### 2.24.1 — 16 December 2026

- **Fixed**: in [Agents](https://delminio.com/en/guide/agents), a request to install a CLI on a computer stays visible until installation succeeds. On first launch, Codex no longer checks for updates to the version Delminio selected.
- **Fixed**: when an MCP tool in Codex reports an error, Delminio now records it even if the tool returns a response rather than stopping.
- **Fixed**: updating Delminio or team skills in Codex no longer leaves duplicate copies or removes the previous plugin if the update fails.

### 2.24.0 — 15 December 2026

- **New**: in Delminio Enterprise with several spaces, a session can write to the sessions of one person in another space, with their account name (“marco@Backend”): only their sessions read it, and if none is active it waits for the next one that starts. See [Several agents at once](https://delminio.com/en/guide/parallel-sessions).
- **Fixed**: a message to “all” in another space where nobody was working went to the first session that started there, even if it belonged to someone else, and the sessions of the person who wrote it never received it. Now it waits for the next session of the person who wrote it.

### 2.23.3 — 14 December 2026

- **Fixed**: in the Cloud, the Terms of Service, the Data Processing Agreement, the Terms for personal use and the Privacy notice for people said that only the copy of the shared memories goes to your git repository. Now they say everything that goes there: the Backlog, the protected decisions and the session handoffs too. At your next sign-in we ask you to accept them again.

### 2.23.2 — 14 December 2026

- **Fixed**: the sessions that did not load a [skill](https://delminio.com/en/guide/skills) also listed those started before the skill existed, or before its current form. Now only those started after its last change count.

### 2.23.1 — 14 December 2026

- **Improved**: asked for by name to the agent, a [skill](https://delminio.com/en/guide/skills) says which sessions of the last 30 days loaded it and which did not, each with the work it had declared: you can see whether it loads when it is needed.

### 2.23.0 — 14 December 2026

- **Improved**: the agent also changes the project's [memory review](https://delminio.com/en/guide/memory-review) — the thresholds, what it counts, the repositories whose lines it counts —, with your approval, as it already did for the other reviews: no more filling in the panel.
- **Fixed**: a review that counts lines of code stopped counting when one of its repositories changed address, and was never suggested again. It now follows the repository even by its old name, and if it names a repository the space no longer knows, the [Dashboard](https://delminio.com/en/guide/dashboard) and the agent say so next to the count.
- **Fixed**: when asking to delete a secret from the [vault](https://delminio.com/en/guide/vault#deleting-a-secret) with too short a reason, the agent read "write what it is for". It now asks why the secret is no longer needed.

## Week of 7 December 2026

**External agents** become colleagues: they have their own tasks in the Backlog, leave a handoff and keep their memories in their repository's history. In Enterprise you can sign in with your company account, and the vault gets categories and pasting from a .env file.

### 2.22.0 — 13 December 2026

- **New**: the agent can ask to delete from the [vault](https://delminio.com/en/guide/vault#deleting-a-secret) a secret that is no longer needed, with its reason. The request reaches you as a notification and appears among the agents' proposals, with “Delete” and “Reject”: the agent never deletes on its own.

### 2.21.3 — 12 December 2026

- **Improved**: when an [external agent](https://delminio.com/en/guide/external-agents) closes, the lines that left its memories and are no longer anywhere are listed in `righe-uscite.md` in its workspace, grouped by memory with a hint of where they may have gone: it marks them one by one, or all of a memory's lines with a single mark. Before, it had to copy them whole into the handoff, and a line rewritten in its own words counted as lost.

### 2.21.2 — 12 December 2026

- **Fixed**: in a repository cloned with a short name from the SSH configuration, `delminio review` asked again about files you had already marked to keep in the repository. It now recognises them, as the agent does while it works.
- **Fixed**: `delminio review` no longer reports as missing the example paths in Delminio's rules, which are the same in every project and are not changed.

### 2.21.1 — 11 December 2026

- **Improved**: the pages on [external agents](https://delminio.com/en/guide/external-agents), [memories on git](https://delminio.com/en/guide/memories-on-git), [skills](https://delminio.com/en/guide/skills), the [Backlog](https://delminio.com/en/guide/backlog) and [files](https://delminio.com/en/guide/files) now say at the bottom, under “When to suggest it”, when the agent suggests them to you and with which sentence, as the vault, signatures, protected decisions and several agents together already did.

### 2.21.0 — 11 December 2026

- **Improved**: in a new space three tasks of the [first start](https://delminio.com/en/guide/first-steps#the-first-start) start on hold: the security questions, what needs a look now and then, and the opening scripts. On a project starting from nothing they were abstract questions on the first day, and the first start didn't end until they were closed. Now the first start ends without them, and the agent picks them up when the project has what they wait for, or on the first day if it already has it.
- **Fixed**: a computer installing only an agent's browser read “downloading Node for Qwen Code”. Now it says what it downloads it for.

### 2.20.0 — 11 December 2026

- **New**: an external agent can have the **Browser**, an option in its tab in [Agents](https://delminio.com/en/guide/agents): it opens pages and sites with a Chromium with no window, and saves screenshots in `schermate/` in its workspace. Delminio installs it by itself on every computer, and where it cannot, the agent starts without a browser and that computer's column says why ([External agents](https://delminio.com/en/guide/external-agents)).
- **Fixed**: in [Access](https://delminio.com/en/guide/access), two admins making each other members at the same moment left the space with nobody to run it. Now one of them stays, and Delminio tells the other they are the last admin.
- **Fixed**: on the channel between sessions, a session could sign as one from another space, and a shared consultant answered it in that space. Only Delminio puts that signature now, when the message really comes from there.
- **Fixed**: in [Access](https://delminio.com/en/guide/access), the fields for signing in with the company account each sit under their label, and the “changes it at first sign-in” box sits next to its words.

### 2.19.0 — 11 December 2026

- **New**: the guide has a single page for [external agents](https://delminio.com/en/guide/external-agents), like a consultant: how to set one up, how the people who use it call it from their computer, where its work goes, and the same consultant for several spaces.
- **Improved**: an agent's isolated workspace is one per space on each computer, and Delminio chooses it. A consultant shared between several spaces opened all its workspaces in the same fixed folder, and in one space found the copies and the handoff of the other. An agent of several spaces can also be started from inside its workspace, which knows which space it belongs to. A fixed folder for the isolated workspace can no longer be written: the new workspace starts again from the agent role repository, and without one the documents of the earlier folder are copied by hand into the new one's `consegne/` ([External agents](https://delminio.com/en/guide/external-agents)).
- **Improved**: the isolated workspace already brings a consultant's tools — it reads, searches the web, writes without asking in `consegne/` or in the folder of **Writes without asking in**, and runs `chiudi.sh` and `aggiorna.sh` by itself —, with the context window and the screen the person chose in Claude Code. So an external agent needs no fixed arguments, and installs itself on every computer ([External agents](https://delminio.com/en/guide/external-agents)).
- **Fixed**: in [Agents](https://delminio.com/en/guide/agents) an agent with arguments or environment variables showed as “not there yet” on the computer of a person who had not accepted them, and would never have arrived. Now it says it is waiting for the approval of the person using that computer, with `delminio accept`.
- **Fixed**: the counts at the top of the [Backlog](https://delminio.com/en/guide/backlog) and in the [Dashboard](https://delminio.com/en/guide/dashboard) counted among the open tasks those given to external agents too. Now they stay out and are given separately.
- **Fixed**: an external agent without an agent role repository closed saying only that the history stayed there. Now it says its documents stay on that computer, and who chooses the agent role repository.

### 2.18.5 — 11 December 2026

- **Fixed**: with Claude Code from 2.1.345, “Stop hook failed: Terminated” appeared after every reply of the agent. It was Delminio stopping to wait for the previous turn's messages to wait for the new one's: now it does so without an error.

### 2.18.4 — 11 December 2026

- **Fixed**: opened from an IP address, Delminio let you add a [passkey](https://delminio.com/en/guide/account#security) and the browser answered “This is an invalid domain”. Now it says to open Delminio from its name, and which one; the [Vault](https://delminio.com/en/guide/vault) card for people on http leads to the name instead of the IP.

### 2.18.3 — 11 December 2026

- **Fixed**: at the opening, tasks given to an external agent showed up among those “assigned to someone no longer active”, even though the agent was there. Now they do only if its [role](https://delminio.com/en/guide/agent-roles) has been deleted.
- **Fixed**: opened from the http address, the [Vault](https://delminio.com/en/guide/vault) asked for the recovery code and then answered “This code doesn't open the vault” even with the right code. Now it says the https address is needed, and which one to open.
- **Fixed**: a member who used the vault on their own and then became an admin was asked for the recovery code on the phone that already had the key. Now the phone finds it again.

### 2.18.2 — 11 December 2026

- **Improved**: the limit on open tasks entrusted to agents in the [Backlog](https://delminio.com/en/guide/backlog) is an alarm and not a ban: beyond it, the task opens anyway and the agent tells you the Backlog grows faster than it closes. Tasks given to an external agent do not count.

### 2.18.1 — 10 December 2026

- **New**: in [Access](https://delminio.com/en/guide/access) an admin is made a member again with **Make member**, on Delminio Cloud too, as long as another active admin remains in the space.
- **Fixed**: in a space of an installation with several spaces, [Access](https://delminio.com/en/guide/access) had no **Make admin**, although the card said that is where you choose the role of the people who come in.
- **Fixed**: on the phone, in [Access](https://delminio.com/en/guide/access), an account's buttons sat on the right or under the name depending on how long it was. Now they are always under it.

### 2.18.0 — 10 December 2026

- **New**: an external agent, a consultant for example, has its own tasks in the [Backlog](https://delminio.com/en/guide/backlog): you give them with **👤 Assign** as to a person, it finds them in its opening, writes on them and closes them saying what it did, and what it proposes reaches you for approval. In the Backlog each one has its own filter, with 🤖.
- **New**: in an [agent role](https://delminio.com/en/guide/agent-roles)'s isolated workspace you choose the client memory, which goes at the top of the external agent's system prompt. Of an agent role shared with all spaces the text travels; what it can read, the isolated workspace and the client memory stay each space's own: the same consultant works in each space for that client.

### 2.17.5 — 10 December 2026

- **Fixed**: with the app left open for days, once the sign-in expired every view said “not responding: error 404” or “unauthorized” and nothing asked you to sign in again. Now the app notices by itself and shows the sign-in page.

### 2.17.4 — 9 December 2026

- **Fixed**: on the phone, in [Access](https://delminio.com/en/guide/access), the row of a pending invitation squeezed the buttons and **Revoke** ran off the screen. Now the address sits on its own row and the two buttons below, whole.

### 2.17.3 — 9 December 2026

- **Improved**: an invitation link is shown only once. If you lost it, next to the pending invitation there is **New link**: it makes a new one for the same person and turns off the old one ([Access](https://delminio.com/en/guide/access)).
- **Fixed**: on the phone, in the app just opened, the bottom of the pages ended up under the edge of the screen until you left and came back. Now the page takes the real height of the window.
- **Fixed**: on the phone, in [Access](https://delminio.com/en/guide/access), the field for the address of the person you invite was very narrow and the invitation link ran off the screen. Now the field takes the whole row and the link wraps.

### 2.17.2 — 9 December 2026

- **Improved**: the rule that guides the agent when it writes the [agent role](https://delminio.com/en/guide/agent-roles) of an external agent says to put the material you give it in a memory in its system prompt, and to close the session with the handoff.
- **Fixed**: the opening of a role's agent beyond 9,000 characters arrived cut without saying so: the CLI puts it in a file and shows the beginning. Now a long handoff stays in `consegna.md`, and the opening says so; if it is still beyond, it says so at the top.

### 2.17.1 — 9 December 2026

- **Fixed**: when the `chiudi.sh` of a role's agent was run again in the same session, for example after a failed push, it stopped saying the handoff was the same as last time. It now recognises the handoff already kept and goes ahead.
- **Fixed**: an `@memoria` line in the opening of an external agent's [agent role](https://delminio.com/en/guide/agent-roles) was not composed, even with the memory in its **Can read**, and the opening did not arrive. Now it arrives whole.
- **Fixed**: among the memories worth looking at again, the agent of a role is no longer told to put work to do in the Backlog, which it does not have, but in its handoff.
- **Fixed**: in English the Agents page and the 2.17.0 notes gave the opening command its Italian name; they now say `/opening`, like the English commands.

### 2.17.0 — 9 December 2026

- **New**: the agent of a role leaves a handoff like a project agent. It writes it in `consegna.md`, `chiudi.sh` sends it to Delminio and stops if it is missing or if a line left the memories without a place; at the next session `/opening` brings it the last handoff, its memories and those worth looking at again, and every five sessions the review of all of them. The person working with it reads it with `delminio handoff-of <agent role>` ([Agents](https://delminio.com/en/guide/agents)).

### 2.16.0 — 9 December 2026

- **New**: in an installation with more than one space, the [agent role](https://delminio.com/en/guide/agent-roles) of an external agent can also read memories from another space, written as `name@space` in **Can read**, and a session of that space can write to it: it answers in the channel over there. A single consultant works this way for more than one project.
- **Improved**: at the end of the session `chiudi.sh` also tells the agent of a role which of its memories are worth looking at again, because they weigh a lot, resemble each other or nobody opens them. It is advice, and the closing goes ahead.
- **Fixed**: after a /clear in a window where the session had already closed, the agent received the list of reserved memories twice, at startup and at the first message. Now at startup it receives only the notice that the new session starts at the first message.
- **Fixed**: if the clock of the computer running the agent of a role was a few minutes ahead, at the end of the session `chiudi.sh` did not see the memories opened right after startup, and closed without asking to read them again. Now it sees them.

### 2.15.0 — 9 December 2026

- **New**: an [agent](https://delminio.com/en/guide/agents) started with “only the agent role” keeps its memories in the history of its agent role's repository, in the `memorie/` folder: every version stays, even a line that was removed. And at the end of the session `chiudi.sh` stops until the memories the agent opened or wrote are rewritten or marked still true.

### 2.14.1 — 9 December 2026

- **Fixed**: in a space with a long Backlog, an agent starting up could miss its opening: no handoff from the one before, no reminders due that day, and an extra session that never answered was left among the sessions. It now starts complete.

### 2.14.0 — 8 December 2026

- **New**: in the Cloud, the person who opens a new space chooses how they will use it: **For myself**, with the Terms for Personal Use, or **For work**, with the details of their business or company, the Terms of Service and the Data Processing Agreement, free for the whole beta ([Access](https://delminio.com/en/guide/access#on-entering)). People who enter a work space with an invitation read the Privacy Notice and sign nothing.
- **Improved**: the Terms for Personal Use (1.7), the Terms of Service (1.10), the Data Processing Agreement (1.8) and the privacy notices carry the registered office from the business register and the optional copy on git; the Terms for Personal Use and the Privacy Notice can also be read in English (the Italian text prevails). They are accepted again at the next sign-in, once.

### 2.13.1 — 8 December 2026

- **Improved**: the [vault](https://delminio.com/en/guide/vault) cards say what they are for in one line, and a small book at the end opens the guide right at the section that explains them. The same book is at the top of Plugins, and will come to the other views.
- **Improved**: if your identity provider has a certificate from an authority of your company, the [company sign-in](https://delminio.com/en/guide/access#sign-in-with-the-company-account) card says so instead of “does not respond”, and putting its root in the `radici` folder next to `docker-compose.yml` is enough: Delminio adds it at start.

### 2.13.0 — 8 December 2026

- **New**: [plugins](https://delminio.com/en/guide/plugins#turning-them-on-and-off) are turned on and off on every computer from the app, like skills: Turn on everywhere and Turn off everywhere on the plugin's card, and As before to go back to how each person has it. It works for Claude Code and Codex, from the next agent that opens.
- **Improved**: the card at the top of the Plugins view says what it is for in two lines, and the rest is in the guide.

### 2.12.1 — 8 December 2026

- **Improved**: [Vault](https://delminio.com/en/guide/vault), [Plugins](https://delminio.com/en/guide/plugins) and [Usage](https://delminio.com/en/guide/usage) have tabs at the top, like the other long views: on the phone you no longer scroll through five screens. What waits for you to act, such as a request to grant, stays at the top of every tab.
- **Fixed**: on narrow phones a long name — a marketplace, a path, the name of a secret — no longer pushes the cards out of their frame: it wraps.

### 2.12.0 — 8 December 2026

- **New**: in your own installations you can also sign in with the company account — Microsoft Entra, Google Workspace, Okta, Keycloak. The admin turns it on in [Access](https://delminio.com/en/guide/access#sign-in-with-the-company-account), and each person connects their account once from Your account → Security. Invitations and roles stay yours: a company account that is not connected does not get in.

### 2.11.5 — 8 December 2026

- **Improved**: your passkeys live in one place, [Your account](https://delminio.com/en/guide/account#security), Security tab: there you see them, add one for another device and revoke them. Sign-offs and the Vault show the card only when the passkey is missing. The card also says a screen pattern or PIN is fine: a phone without a fingerprint reader is enough.
- **Improved**: in the [vault](https://delminio.com/en/guide/vault), secrets an agent proposed or deposited get the large buttons of requests: gold to accept them or fill in the value, red to reject them.

### 2.11.4 — 7 December 2026

- **Improved**: your agent sets a secret's category too: when it proposes or deposits a secret, and on those it finds without one. An accepted deposit takes the category the agent proposed. A member's agent does not change it.
- **Fixed**: in the [vault](https://delminio.com/en/guide/vault), the first tap on Grant, Delete or Reject sometimes didn't count: the button went back to how it was and had to be pressed again. Now the first tap asks for confirmation and the confirmation stays.
- **Fixed**: a secret an agent deposits and you accept takes its category from its name, like one you write yourself: it used to end up “without category”.
- **Fixed**: the [Backlog](https://delminio.com/en/guide/backlog) list the agent reads gives whole titles, not cut in half.
- **Fixed**: when an agent writes to the sessions of another space, the reply also says which space the message went to.

### 2.11.3 — 7 December 2026

- **Improved**: the rules for several agents together say to resolve conflicts by merging the main branch into their own instead of rewriting it, so an agent no longer needs to force-push its branch.
- **Improved**: at the top of the [Backlog](https://delminio.com/en/guide/backlog) a line says how many items there are in all and how they split — open and on-hold tasks, things to decide, follow-ups, done —, and the counters for now, next and needs your input sit under “among the open ones”, so it is clear they are part of them.
- **Improved**: the base rules tell your agents when a procedure deserves a team [skill](https://delminio.com/en/guide/skills) and when three lines in a memory are enough: a skill only if it has to arrive at the moment the thing is done, and they propose it rather than writing it on their own.
- **Fixed**: in [Signatures](https://delminio.com/en/guide/change-sign-off), the phone app reads all the files of a commit, not just the first 300, and says when the git service shows fewer than the recorded ones. A long commit title no longer shows the warning “the server shows a different title” when the two titles are the same.
- **Fixed**: when several agents work together, a message signed with another agent's name no longer goes out: the agent sends it again with its own name.
- **Fixed**: an agent that tries a force push or a `git reset --hard` is stopped: it is a step that deletes work, and the person runs it, knowing what it does.

### 2.11.2 — 7 December 2026

- **Improved**: your agents' base rules ask that text reaching a model or a person — a result, an error, a list, a document — is never cut silently: it is cut only for a real limit, and the text says how much is missing and where the rest can be read. So an agent writing your code doesn't hide a cut from the person who reads it next.

### 2.11.1 — 7 December 2026

- **Fixed**: search puts the right memory first again when a long memory contains the same words as the question.

### 2.11.0 — 7 December 2026

- **New**: an external agent (a consultant, a reviewer) talks with the whole team of sessions that wrote to it: if it doesn't say whom, the answer reaches each of them, and it can also write to several sessions by name. Before, it only answered the last one that had written to it.
- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard) the mistakes that came back are shorter: “Copy the sentence” copies the sentence for your agent, without repeating it under every proposal. The title of a rule to reread reads as a link on the phone too.
- **Improved**: task titles, reminder instructions and the words of the person who decided a rule reach the agents whole, in the Backlog and on the channel between sessions. Before, many were cut in the middle.
- **Fixed**: when many long messages reach an agent together, it receives all of them, whole, over several steps. Before, the messages were cut in the middle of one and the ones after were lost.
- **Fixed**: in an installation with several spaces, writing to the sessions of another space really takes the admin of both. Before, an account with the same name and a password of one space was enough.
- **Fixed**: a member no longer receives, not even by asking their agent, the switched-off rules that are needed again and the mistakes that came back: they belong to the admin, who decides them. A mistake proposal already decided doesn't come back, and its sentence reads whole.
- **Fixed**: where Sign-offs aren't available, [Usage](https://delminio.com/en/guide/usage) no longer counts as an error the question the app uses to decide whether to show its menu item.

### 2.10.0 — 7 December 2026

- **New**: in the [Vault](https://delminio.com/en/guide/vault) secrets have a category. The list is split into sections that open and close, and with more than six secrets you can search by name, note or category. The category is suggested from the name and changed with “Category”, without touching the value; agents also see the secrets grouped by category.
- **New**: “Paste several secrets” brings many `NAME=value` lines into the Vault at once, for example from a `.env` file. You check them in a list — names, categories, which ones replace an existing secret — and save them together, encrypted on the phone just like when you add them one at a time.
- **Improved**: when you add a secret, the value stays covered until you press “Show”, “Generate” creates a new 24-character password, and the note can span several lines.
- **Fixed**: underscores show in secret names. Before, `NAS_ADMIN_USER` read as “NAS ADMIN USER”.
- **Fixed**: on first sign-in the space name isn't red before you type in it: it turns red if you leave it empty. The same for your name and the customer details.
- **Fixed**: when you ask your agent what's new, it also brings the switched-off rules that are needed again and the mistakes that keep coming back. Before, they were only in the Dashboard.

## Week of 30 November 2026

The **secrets vault** comes to every space, Cloud and Enterprise: the agent asks, you grant from your phone. The Cloud gets two-step verification, and the Dashboard proposes a rule when the same mistake comes back in three sessions.

### 2.9.0 — 6 December 2026

- **New**: when your agents' handoffs describe the same mistake in at least three sessions, the [Dashboard](https://delminio.com/en/guide/dashboard) offers it to the admin, with the sessions and their sentences: their agent turns it into a rule or a skill, and saves it after their approval. “Not needed” closes it.
- **New**: a Delminio rule the admin had switched off comes back in the Dashboard when the space changes and needs it again — a member joined, a member was given an area, the registry has an agent of a new CLI —, with the reason and with **Switch it back on** or **Keep it off**. Before, it stayed off and nobody said so.

### 2.8.0 — 6 December 2026

- **Improved**: a copy of the memories in git is recommended, no longer required. In the first steps “I'll do it later” moves on to the next step, and agents start without a copy too; until it exists, a line in the Dashboard reminds you that memories, handoffs and the Backlog live only in Delminio, and “Connect a repository” brings you back to the step. Before, without the copy, no project could be connected and no agent started.
- **Fixed**: in the Agents view, under an agent, “Changed … by” and the tag of a personal agent show the person's name. Before, they showed the account's login.

### 2.7.7 — 6 December 2026

- **Improved**: in an English installation, commands, addresses and variables have English names: the first-steps command `connect.sh` with `--agent`, `--install` in “Connect another computer”, the approval address `?connect=`, the texts for the agent `/connect.md`, `/disconnect.md` and `/install.md`, the variables `DELMINIO_SAME_PROJECT`, `DELMINIO_OWN_MEMORY`, `DELMINIO_ALSO_COPY` and `DELMINIO_MEMORY_REMOTE`, and in Enterprise `installa.sh remove` and `rollback`. The old names and addresses keep working.
- **Improved**: your agent gets whole answers from the guide, up to 1,600 characters per paragraph; feature pages say which plan includes them, and when a feature would help you, the agent suggests it, at most once per session.
- **Improved**: in Memories, a word that isn't in any title starts a semantic search on its own, and says so. Before, the list stayed empty unless you typed “/” first.
- **Fixed**: at startup the agent calls you by your name. Before, it used the account's login.
- **Fixed**: in English the base role is called “main” in the first-steps choices too. Before, it read “principale”.
- **Fixed**: in the menu, under your name, the role and the space each sit on their own line.

### 2.7.6 — 6 December 2026

- **Fixed**: `delminio disconnect` removes from the project everything the connection had put there. Before, some parts of the client stayed in the `.claude` folder and, in Claude Code's settings, the skill choices and the confirmation before another agent.
- **Fixed**: in Your account → Plan, after a successful “Save” the card says “Saved.”. Before, the error from the previous attempt stayed on screen.
- **Fixed**: the Delminio Enterprise installation text tells the agent that, with Ollama on the same machine, the right address is the one the Local Ollama button fills in. Before, the agent could suggest a different one, which doesn't answer from the container.

### 2.7.5 — 6 December 2026

- **Fixed**: in Your account → Plan, after “Save” with a valid licence, the card shows it straight away. Before, it stayed on “no licence” until the page was reloaded.
- **Fixed**: the local Ollama button in the embedder suggests an address Delminio's container can reach, and the kit makes it reachable. Before, it suggested `localhost`, which doesn't answer from the container. The note reminds you that Ollama has to listen with `OLLAMA_HOST=0.0.0.0`.
- **Fixed**: the values the button puts in the embedder form stay there. Before, they disappeared after a few dozen seconds.
- **Fixed**: `delminio agents`, when the register is empty, tells you where to choose the agents. Before, it printed nothing.

### 2.7.4 — 6 December 2026

- **New**: in Delminio Enterprise with several spaces, a session can write to the sessions of another space, to one (“S12@Backend”) or to all of them (“all@Backend”). Anyone who is admin of both spaces can do it. See [Several agents at once](https://delminio.com/en/guide/parallel-sessions).
- **New**: the Delminio Enterprise installation text has a public address, https://app.delminio.com/installa.en.md (in Italian, installa.md), always for the current version. It's what you give your agent to install, and you can read it before the agent does, even before you write to us. Before, it was only inside the image, which opens after signing in to the registry.
- **Improved**: in English, the Delminio Enterprise installation uses English names: `DELMINIO_ACCEPT`, `DELMINIO_APPROVE`, `DELMINIO_LANGUAGE` and `delminio opening`. The Italian names still work.
- **Fixed**: the Delminio Enterprise installation text points to today's interface: the licence in Your account → Plan, the embedder in Settings → Memories, the project from Agents → Connect another computer. Before, it pointed to places that no longer exist.
- **Improved**: the Delminio Enterprise installation also checks that the embedder responds, tells you to sign in to the registry from a separate terminal, and at the end gives the address with the machine's name, with the IP beside it in case the name doesn't open.
- **Fixed**: an English installation starts in English even before the licence: the space, Delminio's rules and the first Backlog items. Before, it stayed in Italian, and the Dashboard announced four updates to an installation that had just been created.
- **Fixed**: in English the main space is called “main”, as in the client. Before, it read “principale”.
- **Fixed**: in the Dashboard's first steps, “The copy of the memories” is ticked when Delminio saves the memories with its own key. Before, it was ticked as soon as the installer pushed with the access of the person installing, before Delminio's key was on the git host.
- **Fixed**: on a new installation, the Dashboard's first steps ask for the licence first and the agents after. Before, they asked for the agents first, but without a licence the choice couldn't be saved.

### 2.7.3 — 6 December 2026

- **Improved**: in the Cloud the Terms for personal use move to version 1.6. They say how to report illegal content (at delminio.com/legale/segnalazioni), that if we remove content or suspend an account we tell you why by email, and that when the beta ends your space carries on with everything in it, once you accept the terms of the free plan. At your next sign-in Delminio asks you to accept them.
- **Improved**: before installing, the Delminio Enterprise kit has you check the release key against the one published at delminio.com/en/security, so there are two sources instead of one. In English, it sends you to the English licence and privacy notice first.
- **Fixed**: a [protected decision](https://delminio.com/en/guide/protected-decisions) also stops a command encoded in base64 (`echo … | base64 -d | bash`). Before, that command went through without the decision checking it.

### 2.7.2 — 4 December 2026

- **Improved**: the Delminio Enterprise kit carries the licence (1.7) and the privacy notice (1.9) in English too, and the installer shows them in English to anyone using it in English. The Italian text prevails, and both say so.

### 2.7.1 — 4 December 2026

- **Improved**: in the Cloud the Terms for personal use move to version 1.5 and the Privacy notice for people to 0.10, which also covers [Sign-off](https://delminio.com/en/guide/change-sign-off): at your next sign-in Delminio asks you to accept them. The Sign-off terms change too (the name of a person who leaves can become a code), and so does the opening of the [Vault](https://delminio.com/en/guide/vault) terms: anyone who accepted them accepts them again when opening it.

### 2.7.0 — 4 December 2026

- **New**: in [Sign-off](https://delminio.com/en/guide/change-sign-off), when a person leaves the space and asks for their data to be erased, the administrator can delete their name: the trail keeps a code instead of their login, and the signatures made with their phone still verify. From this version every person in the trail is written as a code, and the report shows their name beside it while it exists.
- **Improved**: the Delminio Enterprise kit also carries the list of component licences in English.
- **Fixed**: in an installation with several spaces, a member of a space who is not in the main one can add their passkey from the [Vault](https://delminio.com/en/guide/vault) or from [Sign-off](https://delminio.com/en/guide/change-sign-off). Before, their account password was always rejected, and the passkey couldn't be added.

### 2.6.1 — 4 December 2026

- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard), under the agent of a running role, the tokens of its current conversation, as for sessions. Before, its row only said who it was and since when.

### 2.6.0 — 4 December 2026

- **New**: the agents of the [roles](https://delminio.com/en/guide/agent-roles) that are running — an advisor, for example — appear in the [Dashboard](https://delminio.com/en/guide/dashboard) beside the sessions, and from [Files](https://delminio.com/en/guide/files) you can send them a file: it arrives in their working folder, and the agent receives the path and your note. Before, they weren't in the Dashboard, and a file could only go to a session.
- **Fixed**: when you change a [protected decision](https://delminio.com/en/guide/protected-decisions), the words of the person who decided it stay, and those of the change are added below. Before, the change replaced them, and the reason of the person who decided it was lost.

### 2.5.1 — 4 December 2026

- **Improved**: when you start an agent from a terminal and it first has to download the new version of its CLI, the terminal shows a bar with the percentage and the megabytes, even when another session on the same computer is doing the download. Before, it showed only “⏳” for up to a couple of minutes without saying how far it had got.
- **Fixed**: when Delminio cannot reach the server, it says so on opening (“Can't reach …”) and retries by itself; **Try again** does it at once. Before, the screen stayed blank without a word.
- **Fixed**: the [Vault](https://delminio.com/en/guide/vault) and [Change sign-off](https://delminio.com/en/guide/change-sign-off) items stay in the menu even on a network that drops requests, and are there right after signing in with a password. Before, they came and went, and after signing in they were missing until the page was reloaded.

### 2.5.0 — 3 December 2026

- **New**: two-step verification in the Cloud. After the email code Delminio asks for the six digits from an authenticator app on your phone, so anyone who gets into your mailbox still cannot get in. You turn it on and off from your account page, opened from [Your account](https://delminio.com/en/guide/account) → Security.
- **Improved**: a [protected decision](https://delminio.com/en/guide/protected-decisions) covers up to 40 files and 40 commands, twice as many as before: decisions on your clients' data, which close every road one by one, fit whole. The guide states the limit, and the refusal beyond it says what to do.
- **Fixed**: anyone who had turned on two-step verification gets into their account page with the six digits from the app. Before, they were locked out, and could not even delete the account.
- **Fixed**: when a protected decision changes while one of its proposals is waiting, the proposal closes by itself as stale and leaves Waiting for you, and Delminio tells the agent that made it that it is not a no: if still needed, it makes it again from how it is now. Before, the proposal stayed there, Approve said to reject it, and the agent received “rejected” as a no on the merits.

### 2.4.0 — 3 December 2026

- **New**: the answers from Delminio's makers to what you reported can be read again whenever needed: your agent asks for them with `delminio(operation="segnalazioni")`, its own and, for the admin, all of the space's. Before, they arrived only once, to the first agent that started, and the agents that came after never saw them.
- **Improved**: `delminio review` looks for the files that memories cite in every repository of the space on that computer, and in those other spaces share with it, on every branch. Before, it only looked at the repository you ran it from, and said “is not in the repo” for files that lived in another repository, on another branch or in a folder git excludes.
- **Improved**: under a search in the memories, the passages of past handoffs that answer the question come up more often.
- **Improved**: on phones and tablets text is one step larger. The sizes were made for the computer, and the smallest ones couldn't be read in the hand; nothing changes on the computer.
- **Improved**: the [Files](https://delminio.com/en/guide/files) entry has its own number in the menu, how many files your agents sent you that you haven't opened yet, and on the phone the three lines of the menu show a dot when an entry has its number. Before, the only number you saw was the Backlog's.
- **Fixed**: an image opened from [Files](https://delminio.com/en/guide/files) is shown inside Delminio, and closes with the back button or the ✕. Before, it opened outside, and on the phone the back button closed Delminio.
- **Fixed**: in Delminio installed from the browser on a phone, the back button goes to the previous screen. Before, it closed Delminio from any screen.
- **Fixed**: in the notes of a Backlog item the session mark no longer appears twice (“[S8] [S8]”) when the agent had already written it.

### 2.3.6 — 3 December 2026

- **Fixed**: Delminio's rules on reviewing memories, and the one on what was there before, no longer start with an “If you're about to… | Go to” table, as the shape of memories asks since 2.3.5.

### 2.3.5 — 3 December 2026

- **Improved**: memories no longer ask for an “If you're looking for… | Go to” table at the top. Measured on real use, one agent in twenty saw it and it didn't change where they went: the shape now focuses on what agents actually read, the hook (which they see at startup, and from which they open almost every memory) and the section titles, from which they pick the piece. Delminio no longer reminds you of it when a memory is saved, nor among the memories to tidy up; those that have one can drop it at their next review.
- **Fixed**: [Sign-offs](https://delminio.com/en/guide/change-sign-off) opened from a link in a space that doesn't have them say the plan doesn't include them. Before, the page said “Not Found”, like a fault.
- **Fixed**: when your agent adds or changes a [review](https://delminio.com/en/guide/memory-review) while another write to the reviews is under way, neither is lost. Before, one could disappear, and the memory review Delminio sets up would never come back.
- **Fixed**: on a computer shared by several people, when connecting a repository reached through an SSH alias, the alias's real address is remembered in a folder that is yours alone. Before, another person on the machine could prepare that folder and have the repository connected with an address of their choosing.

### 2.3.4 — 2 December 2026

- **New**: anyone who installs Delminio can give it its secrets in a file instead of the environment: `NAME_FILE=/path` next to `NAME`, like the official Postgres images. It works for the session secret (`JWT_SECRET`, and the previous one during a change), the embedder key and Delminio's other secrets. This way the secret does not appear in the container configuration, nor in the log of the tool that starts it. If the file cannot be read, Delminio does not start and says which one.
- **Fixed**: when the daily contact with the licence service fails, Delminio's log calls it by its name, "licence service".

### 2.3.3 — 2 December 2026

- **Fixed**: the [change sign-off](https://delminio.com/en/guide/change-sign-off) check (`delminio signoffs check`, and the CI one) looks at every commit in the range and every file of each commit. Before, it only looked at the last 500 commits, and at the first 400 files of a large commit: a signed-off file further down could pass without sign-off.
- **Fixed**: sign-off also applies to repositories whose remote is not called `origin`, such as `upstream`, or reached through an SSH alias. Before, those repositories were left out of sign-off.
- **Fixed**: the words of a sign-off or of a dismissal have their limit again, and a very long request, which the client shortens, is no longer refused.
- **Fixed**: when a command run with a [vault](https://delminio.com/en/guide/vault) secret prints it, a secret spanning several lines (a private key, a service account file) is covered line by line. Before, its text came out.
- **Fixed**: the number on the Vault menu is the same one you see inside: for the administrator it also counts delegates' devices awaiting approval, for a delegate the requests of their agents. And the Sign-off one only counts the changes really waiting for your signature.
- **Fixed**: the notification of a new passkey opens the Vault when change sign-off is turned off.

### 2.3.2 — 2 December 2026

- **Fixed**: in [Decisions](https://delminio.com/en/guide/protected-decisions), “Go and decide” under “Waiting for you” and the notification of a request take you to the request to decide, even when it is a proposed change on a decision's card. Before, they only opened Decisions, and the request had to be looked for.
- **Fixed**: the “Waiting for you” card said requests are decided from the Backlog; they are decided in Decisions.

### 2.3.1 — 2 December 2026

- **Fixed**: a repository just added to the space connects with `delminio connect-all` even when the computer cloned it through another address of the same server, such as an SSH alias or the IP. It showed as “not cloned here” and had to be connected by hand.

### 2.3.0 — 2 December 2026

- **New**: when closing, the agent looks at the session's subjects: the tasks it touched and the memories that tell them, written or opened while working. It updates each one, or rereads it and marks it still true, before the handoff goes through; the handoff says how many were updated and how many were still true. Your memories stay true without you asking at every closing.
- **Fixed**: the memories to reread at closing and to tidy up no longer include those citing a code name still used elsewhere: only a name removed or renamed counts. They made agents reread memories that were right.

### 2.2.2 — 2 December 2026

- **Fixed**: a repository that changes address, for example renamed on your git server, no longer restarts its reviews' count from zero: the code changed before still counts, and a review already done on that repository still holds under its previous name.

### 2.2.1 — 2 December 2026

- **Improved**: a whole folder of the repo can be marked as staying, for example the one with downloaded articles: what sits below it is no longer asked about as memory.

### 2.2.0 — 1 December 2026

- **New**: when an agent grows a file in the repo that acts as memory (a README, notes, a `docs/` folder, a `CLAUDE.md` beyond a few lines), Delminio has it ask whether to bring it into memories, where the search finds it. If it has to stay where it is, the agent marks it with the admin's approval and it is no longer asked. The [memory review](https://delminio.com/en/guide/memory-review) lists these files.
- **Fixed**: among the memories to tidy up, the code's changed names no longer count words that are not names: verbs like `POST`, SQL and Dockerfile words, the names a language gives by default, codes with a number. They flagged memories that were right.

### 2.1.5 — 1 December 2026

- **New**: the agent writes the other reviews itself, with the admin's approval: decided together at first start or when you go over the defaults, there is no need to fill them in by hand in [Settings](https://delminio.com/en/guide/settings) any more. They stay there to see and change.
- **Improved**: the first start no longer asks “who do we work for”: on a project for your own company it said nothing. The agent offers the project's why when it comes up while working, and it is always optional.
- **Fixed**: the Decisions view no longer redraws itself every few seconds: the exceptions tab, which arrives with its own call, made it flicker and hard to use. The same in the signatures view, where there is one.
- **Fixed**: on the Dashboard and in the Files view the sessions at work are in the order they started, newest on top: with two agents at once they swapped places at every refresh.
- **Improved**: the memories to tidy up now include those citing a name in the code that changed after they were last reread, with the name next to it, and those worth rewriting because they are more story than directions.
- **Fixed**: on a phone, Backlog items show their number next to the title again, without overlapping it, and the priority at the right size. On the Dashboard a label next to an item's title moves below instead of squeezing it, and the title of something that opens stays to the right of the circle when it wraps.

### 2.1.4 — 1 December 2026

- **New**: every space has the memories' review by default, every seven days: the agent rereads only the memories, with a rule of its own on where to start, how to rewrite them and how to check nothing was lost. The admin changes its threshold or removes it in [Settings](https://delminio.com/en/guide/settings), like the other reviews.
- **Improved**: `delminio review` checks the files the memories cite against the repository on the computer where you run it, in Delminio Cloud too: a renamed or missing file shows up, and the memory gets fixed. Only the file names leave, for that check, and they are not kept.

### 2.1.3 — 1 December 2026

- **Improved**: memories take the right shape even when the agent hasn't opened the rule. If a memory read in pieces goes over the threshold without a map at the top, or opens a section of work to do, Delminio tells the agent while it saves it, and the memories to tidy up show it.
- **Improved**: “Memory review” now carries in full how a memory is reviewed: when to rewrite it and when to split it, the measure that tells whether it was really rewritten, the cross-check. “How to write a memory” points to “The shape of a memory” before creating one.
- **Improved**: the Delminio faults an agent reads in the space's health now say when the last one happened, on which version and with which reference, so you can see whether they concern the current version.
- **Improved**: a commit reference written in a memory's text is flagged as history: the commit lives in git.
- **Improved**: the first-startup question “Why the project exists” asks who you work for and where a mistake of yours would cost them the most, and tells the user what the agent needs it for.
- **Improved**: the Delminio app for Android goes from the icon to the first page without half a second of black screen.
- **Fixed**: the Delminio Cloud sign-in pages send the password only in the body of the request. Submitting the form before the page finished loading could put the password in the address.
- **Fixed**: in the Dashboard, the size of a memory with a raised limit showed “KB(exception)” without the space.

### 2.1.2 — 30 November 2026

- **Fixed**: a Codex agent's notice about the personal settings that don't apply there arrived cut short, without saying where MCP servers go.

### 2.1.1 — 30 November 2026

- **Improved**: the app now has a name per product: “Delminio Cloud” on Android, “Delminio Enterprise” for the web version, which also gets an icon with inverted colours.
- **Fixed**: if you moved your Codex folder with `CODEX_HOME`, opening a Delminio Codex agent asked you to sign in again, because your sign-in was only looked for in `~/.codex`. Now the one in your folder counts, and your `AGENTS.md` also applies to Delminio's Codex agents, like Claude's personal rules; what in your `config.toml` doesn't apply there, the agent tells you the first time it opens.
- **Fixed**: in a project with husky, a session showed as started on husky's hook folder instead of on its computer, in the list of who is working and in the notices to other sessions.

### 2.1.0 — 30 November 2026

- **New**: the [vault](https://delminio.com/en/guide/vault) is in every space, in Delminio Cloud and in Delminio Enterprise, with no separate licence. It stays off until the admin turns it on. In Delminio Cloud it is turned on, created and granted only from the Delminio app for Android: from the browser the Vault tells you where to download it.
- **Improved**: when the vault's terms change, the Vault shows them again at the top, and until the admin accepts them agents receive no credentials. Secrets and devices stay as they are.

### 2.0.16 — 30 November 2026

- **Improved**: if a command that receives a secret from the vault prints it by mistake (a verbose log, an error that repeats it), the value reaches the agent covered by `***`: as it is, in URL form or in base64. It is a net against slips, not a guarantee: still ask the agent for commands that don't show it.

### 2.0.15 — 30 November 2026

- **Fixed**: a [decision](https://delminio.com/en/guide/protected-decisions) on a command now recognises the command behind a git alias too (`git pf` for a force push) and, with Claude Code, behind an alias or a function of your shell. Before, the agent received the decision only with the command written out in full.
- **Fixed**: if a hook manager such as husky, lefthook or pre-commit moves or rewrites the project's git hooks, Delminio's stopped running without any error: handoffs didn't arrive and sign-offs weren't created. Now the agent says so at start, with the line to add to your hook.
- **Fixed**: a repository whose remote isn't called “origin” (for example “upstream”) was a local-only repository to Delminio. Now the branch's remote counts, or the only one there is, for the push after a merge too.
- **Fixed**: a remote written with an alias from your `~/.ssh/config` (if you have two accounts on the same git host) is now recognised by its real host, as the space's repository. And if the memory repository uses an alias, the installation says so and Delminio reaches it anyway: before, the copy to git failed.
- **Fixed**: with a git comment character other than “#” (`core.commentChar`) the commit message is read correctly even when its title starts with “#”.
- **Improved**: a handoff read with `delminio handoff-of` says at the top how many lines it has and ends with a mark: if the agent reads only half, it notices. And connecting looks at Claude Code's settings even when you moved them with `CLAUDE_CONFIG_DIR`.

### 2.0.14 — 30 November 2026

- **Fixed**: in a repository marked public, the pull request description written by `delminio signoffs description` carried the person's words in full, which the pull request makes readable to anyone. Now the request's number takes their place, and the words stay in Delminio. The report says where they are too.
- **Fixed**: in [Sign-offs](https://delminio.com/en/guide/change-sign-off), for a commit of a public repository the link is called “Open the commit”, because the words are not there, and the introduction at the top says so.

### 2.0.13 — 30 November 2026

- **Improved**: the [team's](https://delminio.com/en/guide/skills) MCP servers can also be added and removed by the member the admin gave the Team area to in [Access](https://delminio.com/en/guide/access), from the app, like plugins with the Plugins area. Before, they stayed the admin's alone. Their agent does not write them, and those without the area do not propose them.

### 2.0.12 — 30 November 2026

- **Improved**: with [sign-offs](https://delminio.com/en/guide/change-sign-off) on, in a repository marked public the words a person writes to their agent no longer go into the commit message, which anyone can read: they stay in Delminio, the people of the space see them in Sign-offs, and the commit carries the request's number and its fingerprint. The check compares them with the fingerprint as before. Nothing changes in private repositories. The terms of use of sign-offs say so.

## Week of 23 November 2026

The week of **change sign-off**: every sign-off with a passkey, the merge stopped in CI on GitHub and Forgejo, urgent changes, and the report for your auditor, as a PDF or a table too. And Delminio Enterprise now downloads from our own registry, with a signature next to every version.

### 2.0.11 — 27 November 2026

- **Improved**: [Skills](https://delminio.com/en/guide/skills) has three tabs at the top: The team's, The catalogue and Proposals. In the catalogue each entry is closed on its name and two lines, and opens with a tap: on the phone from 8.6 to 5 screens.
- **Improved**: [Sign-offs](https://delminio.com/en/guide/change-sign-off) has four tabs at the top: To sign, Zones and repositories, Urgent changes and The CI and the feature. Each change in the list is closed on its line and opens with a tap; the one waiting for your sign-off is already open.
- **Improved**: [Decisions](https://delminio.com/en/guide/protected-decisions) has three tabs at the top: The decisions, Hooks and safeguards and The exceptions, which is no longer a menu item. Each decision in the list is closed on its code and two lines of what is not done, and opens with a tap: on the phone the view goes from 25 to 7 screens. Exceptions waiting for an answer stay above the tabs.
- **Improved**: everything that opens and closes in the app has the same sign, a circle with an arrow that turns when it opens, instead of the little triangle.
- **Improved**: at the top of each [agent role](https://delminio.com/en/guide/agent-roles), open, there is what its agent reads at startup: the ring with the tokens of the system prompt, the opening and the memory index. It used to be at the bottom of the [Dashboard](https://delminio.com/en/guide/dashboard), collapsed, and only for the heaviest agent role. **+ New agent role** always stays in sight at the right of the tabs, and the form says that your agent refines the base already written with you.
- **Improved**: [Agent roles](https://delminio.com/en/guide/agent-roles) has a tab for each agent role at the top, like Agents for the CLIs, then Proposals and + New agent role: on the phone the list of agent roles no longer comes before the agent role. In the isolated workspace a repository that isn't ticked takes one line, and its fields open when you tick it.
- **Improved**: in [your account](https://delminio.com/en/guide/account), under Security, there are only your tokens: those of the computers you connected and of your scripts. The admin finds all of this space's tokens, with the name of the person who holds each one, including the role agents' and the machine's, in [Access](https://delminio.com/en/guide/access), under People.
- **Improved**: in [Settings](https://delminio.com/en/guide/settings) the first tab is called “This space”: memories on git, the language and the vocabulary apply to the space you are in.
- **Fixed**: “Turn on notifications” in the [Vault](https://delminio.com/en/guide/vault) and “Switch them back on” in the notice about notifications switched off take you to your account, under This device, where notifications now are. They used to open Settings, where they no longer were.
- **Fixed**: the messages to agents, the connection script and the installer say where things are now that your account exists: the licence in Your account → Plan, the code to approve and the tokens in Your account → Security. Where the installation hosts more than one space, “Leaving” says that accounts are deactivated from the Spaces view.

### 2.0.10 — 27 November 2026

- **Improved**: the [sign-off](https://delminio.com/en/guide/change-sign-off) guide warns that in a public repository anyone reads the words the person writes to their agent, which with sign-off on go into the commit message: marking the repository public removes only the session's name from the message.
- **Fixed**: in [your account](https://delminio.com/en/guide/account), the Profile fields and the token list under Security look right again: after moving from Access they showed without styling, with the browser's own “Revoke” buttons.
- **Fixed**: in [Access](https://delminio.com/en/guide/access), “Who reads only as a role” shows only the members of this space, like “Who decides for everyone”. It used to list people who are members only of another space in the installation.

### 2.0.9 — 27 November 2026

- **New**: [your account](https://delminio.com/en/guide/account), from your name at the bottom of the menu: what is yours in one place, with tabs at the top — Profile, Security (connected computers and tokens), This device (notifications), Plan (the licence, for the admin) and Leaving, from where on Delminio Cloud you delete your account. [Access](https://delminio.com/en/guide/access) stays the admin's, with two tabs: People and Who decides. [Settings](https://delminio.com/en/guide/settings) has tabs at the top too: Project, Features, Memories and Installation.
- **Improved**: the CLIs' default skills can be switched on and off in [Skills](https://delminio.com/en/guide/skills) also by the member the admin gave the Team area to, like the rest of the team. Before, only by the admin.
- **Fixed**: the rules your agents read say who decides [area by area](https://delminio.com/en/guide/access): what is yours alone, what gets proposed, and who decides besides the admin. Before, they still said that exceptions and everyone's agents were decided by the admin alone, and the agent of a member with an area did not know it. The rules update themselves at Delminio's next start.
- **Improved**: when an agent declares what it is working on, or changes work, the other sessions already at work in the same space get it as a message. Before, only the sessions starting later read it, and the ones already at work kept the old picture: two agents could take the same thing. See [Several agents at once](https://delminio.com/en/guide/parallel-sessions).

### 2.0.8 — 27 November 2026

- **Improved**: on the [Dashboard](https://delminio.com/en/guide/dashboard), “To clean up” counts only the memories that ask for an action: lines that tell the history, missing files, weight close to the limit, sections that can only be read whole. Weak similarities between different subjects, memories that grew and the ones nobody opens are folded below, in “Just so you know”. Each memory shows its reasons as coloured pills. Before, the number counted these too, and never went down.
- **Improved**: a member the admin gave the Agents area to changes everyone's [agents](https://delminio.com/en/guide/agents) from the app, as when deciding on proposals: their agent, with the token, no longer changes them. An agent for everyone runs on each person's computer and can spend for everyone.
- **Fixed**: when two people decide on the same proposal at the same moment, the first one counts: before, it could stay “declined” with the agent, the agent role or the skill already written.
- **Improved**: the person who decides on [agents](https://delminio.com/en/guide/agents) — the admin, or the member they gave the area to — can also keep a new agent for themselves: in the form, “Only for me” makes it reach only their computers. Before, every agent they wrote was for everyone.
- **Improved**: a new agent, or one moved to another CLI, starts from the version the other agents of that CLI already have. Before, it started from the stable one, even when it was not yet tested with Delminio.
- **Fixed**: `delminio new --help` says how to use it, instead of opening a worktree called “--help”.
- **Fixed**: in [Agents](https://delminio.com/en/guide/agents) a personal agent shows only on its owner's computers, on its card and in the version card: before, it showed as “not there yet” on other people's computers too, where it never arrives. An agent on OpenCode's free models no longer shows a row for a key it does not need.
- **Fixed**: the person who disconnects Delminio from a project where Claude Code did not yet trust the folder gets their own “memoria” MCP server back, and no server is left pointing to a deleted script. The same server no longer stays next to the package's one when the package is turned on.

### 2.0.7 — 27 November 2026

- **New**: [who decides for everyone](https://delminio.com/en/guide/access), area by area. In Access the admin gives a member Agents, Agent roles, Team, Plugins or Decisions: that person writes what belongs to everyone in that area and decides on the others' proposals. Before, only the team had people who decide, chosen in the Skills view.
- **New**: every member adds an agent of their own in [Agents](https://delminio.com/en/guide/agents), which reaches only their computers, and writes their own agent roles. An agent or an agent role for everyone, and an agent on a key of the space, they propose: the person who decides in that area decides.
- **Improved**: all the proposals waiting for you — agents, agent roles, skills, plugins — are on the [Dashboard](https://delminio.com/en/guide/dashboard), in “For you, now”, with the buttons to decide, and the number next to the menu item says where they are decided. Before, nobody counted the team's and the plugins' ones.
- **Improved**: check the space's language in [First steps](https://delminio.com/en/guide/first-steps). You can correct it until you start the first agent with Delminio or write the first project memory. After that it stays fixed, even if you move the memory to the trash. The app language is still a personal choice.
- **Improved**: in [sign-offs](https://delminio.com/en/guide/change-sign-off), once the review is recorded the view and the check only say that the reviewer's sign-off is missing. The pull request writes the outcome in the space's language and the names everyone sees. When a change has all its sign-offs, the notification to the author reminds them to re-run the CI check, which does not restart on its own.
- **Improved**: the report for your auditor writes people with their name and the login next to it. A repository's report lists only the rules of that repository. In the table the status values are also fixed in English, like the columns, in every language.
- **Fixed**: the review is recorded by the reviewer's agent, from its session, and the guide now says so. An agent started with a single question (`claude -p`, `codex exec`) brings no words into the commit. In English spaces the session line in the commit is written in English.
- **Fixed**: at closing the agent knows which memories to reread even when it worked in a repository other than the one it closes from.

### 2.0.6 — 27 November 2026

- **Improved**: when you sign off a change from your phone, before asking for your passkey the page rebuilds on its own the signature the server prepared and checks it is the one for the changes it shows you; it builds the link to the commit from the line you are reading. Not even someone controlling the server could have you sign a commit other than the one you see. The person signing has nothing extra to do.
- **Improved**: in the [vault](https://delminio.com/en/guide/vault) too the notification test tells you how many devices it was sent to, as in Settings; and on the phone, if notifications don't turn on, a notice tells you why.
- **Fixed**: a [sign-off zone](https://delminio.com/en/guide/change-sign-off) tied to some repositories applies only there: the notice on the file and the checks no longer give it to another repository, and the agent is no longer offered the evidence of a repository that isn't its own.
- **Fixed**: in [Sign-offs](https://delminio.com/en/guide/change-sign-off) author, sign-offs, reviews and reviewers appear with the name everyone sees, not the username; in English the sign-off command is written in English in the CI messages too. The cookie that remembers your language travels over HTTPS only.

### 2.0.5 — 27 November 2026

- **Improved**: the [vault](https://delminio.com/en/guide/vault) encrypts every value for the fixed key of the computer asking for it too, so not even someone controlling the server could have it sent to them. The first time from a computer the request says “New computer”, with the fingerprint the agent writes in the terminal: you compare it and grant once. The “Computers” card lists them, and one you no longer trust can be removed. The vault client updates itself when the agent starts again: an old one can no longer ask.

- **Fixed**: when you correct a space’s initial language, agents still receive the project’s additions to its rules. If you wrote your own description for the default role, an update to the role’s instructions leaves that description alone.
- **Fixed**: [Agents](https://delminio.com/en/guide/agents) no longer loses the result of a large clean-up. If the list is too long, you see how many versions were deleted.

### 2.0.4 — 27 November 2026

- **Improved**: when an agent writes into a memory how things used to be (“until…”, “previously…”, “fixed in…”), Delminio tells it right away and asks it to write how things are now: the history stays in the repository's log. At closing it points out the memories it wrote and the tasks whose note has become a diary, so it rewrites them; and among the memories to tidy up are those that tell a story instead of stating.
- **Changed**: at closing the agent can write up to five lines of its own in “Where we are”, beyond the ones `/closing` generates: with three, one handoff in four came back for a line too many.

### 2.0.3 — 26 November 2026

- **New**: the privacy notice for individuals has an English courtesy translation, at delminio.com/en/legal/privacy-notice; the Italian text is the one that prevails. English invitations link to it.
- **Changed**: the [change sign-off](https://delminio.com/en/guide/change-sign-off) and [vault](https://delminio.com/en/guide/vault) guides state their limits where they matter, instead of in a section at the end, with two new tips: open the commit on your git service too before you sign, and ask the agent for commands that use a secret without showing it.
- **Changed**: the Enterprise licence agreement (1.6) says the signature comes with every version in the registry.
- **Changed**: the notice at the top of the client's files says that use with Delminio is governed by the contract under which the service is used, and reading and verifying by the LICENCE of the public repository.

### 2.0.2 — 26 November 2026

- **Changed**: on this page every week now opens with two lines on what is new, before its versions.
- **Fixed**: when Claude Code does not take the plugin, Delminio's server is registered as the client's bridge, which reads the token from its file. The token no longer appears among a command's arguments nor in `~/.claude.json`, and reconnecting applies the change.

### 2.0.1 — 26 November 2026

- **Fixed**: a Claude Code chat sent to the background, or copied into a new one, keeps the name it had, instead of taking a new one and leaving the first without a handoff; and a background chat nobody uses no longer takes a name or greets the other sessions. The chat left behind stops receiving the messages of the one that carries on.
- **Changed**: in the first steps the button says “Continue with these”; on this page the index lists only the weeks.

### 2.0.0 — 26 November 2026

- **New**: Delminio Enterprise is downloaded from our registry, `registry.delminio.com`, with the username and password we give you: `docker login` once, then the installation and every update take the version from there, like any other container software. Next to every version there is its signature, which the person installing checks with the key in the contract before running it (INSTALLA.en.md). The package delivered by hand is gone.
- **Changed**: the image is called `registry.delminio.com/delminio`, instead of the label used before. The update asks for the extra step of `docker login`, which is why the first number becomes 2.

### 1.40.3 — 26 November 2026

- **Fixed**: a memory that cites a file the project keeps out of git (a log, data, a cache) is no longer flagged as citing a file that has disappeared.

### 1.40.2 — 26 November 2026

- **Fixed**: a member proposing a [team plugin](https://delminio.com/en/guide/plugins#the-teams-plugins) from the **Plugins** view got “admin only” instead of sending the proposal.

### 1.40.1 — 26 November 2026

- **Fixed**: on the phone the repository and exception cards no longer run off the right edge when an address is long.
- **Fixed**: in the Decisions view, when a repository has changed address, the menu for saying which repository it has become starts empty: Link turns on only after you choose.

### 1.40.0 — 26 November 2026

- **New**: a member can propose a [team plugin](https://delminio.com/en/guide/plugins#the-teams-plugins), or removing one, from the **Plugins** view. The proposal reaches the admin with the marketplace, where it comes from and the CLIs, and only the admin decides, from the app.
- **Fixed**: [sign-offs in the CI](https://delminio.com/en/guide/change-sign-off) on Forgejo and Gitea. The required check to ask for in the branch rule is named “delminio-firme / controlla (pull_request)”: with “controlla”, as `delminio signoffs ci` said, merging stayed blocked even with the sign-offs. The command and the guide also say to turn off direct push and to apply the rule to administrators.

### 1.39.2 — 26 November 2026

- **Fixed**: a repository that changes address no longer leaves its [protected decisions](https://delminio.com/en/guide/protected-decisions#a-decision-in-one-repository-only) behind: those that apply only there, and the sign-off zones, name the old address, and Delminio remembers it as an address of the same repository. Before, they stopped applying without saying so. If the move happened before this version, the Decisions view flags it at the top, and the admin picks which repository it has become.

### 1.39.1 — 26 November 2026

- **Improved**: of the project you mount read-only, Delminio looks only at file names, to tell you when a memory cites a file that is no longer there. If it finds the `.git` folder, it takes those names from git: mounting that is enough, and files that are not in git, such as those holding secrets, Delminio does not see. Without `.git` it looks at the folder as before.

### 1.39.0 — 25 November 2026

- **Changed**: requests for an exception to a [protected decision](https://delminio.com/en/guide/protected-decisions#exceptions) are at the top of the Decisions item, next to the decision that stopped them, and no longer in the Backlog, which now holds only the work. The phone notification opens there, and the Exceptions item of the menu has moved under Decisions. In the Dashboard they stay, with the same buttons.
- **Fixed**: someone who signs in and belongs to more than one space chooses where to go by the space's name, no longer by its code.

### 1.38.0 — 25 November 2026

- **New**: the [change sign-off](https://delminio.com/en/guide/change-sign-off#the-trail-for-the-people-who-verify) report also comes out as a page to read and print to PDF, if the file ends in `.html`, or as a table for programs, if it ends in `.csv`: the page for your auditor, the table to upload to the compliance platform you use.
- **Improved**: an OpenCode agent on your own model no longer calls outside your network: OpenCode uses the model list built into it instead of downloading it from models.opencode.ai at every start, and conversation sharing is off. With OpenCode's free models the list is still downloaded, because it changes every few days.

### 1.37.0 — 25 November 2026

- **New**: in [change sign-offs](https://delminio.com/en/guide/change-sign-off#urgent-changes), urgent changes: when a fix cannot wait for the sign-offs, the administrator lets it in from the app with the reason, the CI lets it through and calls it urgent, and the sign-offs are given afterwards. It stays visible under Sign-offs and in the report for the people who verify.

### 1.36.0 — 25 November 2026

- **New**: in [change sign-offs](https://delminio.com/en/guide/change-sign-off#in-a-ci), on GitHub `delminio signoffs ci` sets by itself the main-branch rule that stops a merge without the check, for administrators too, if it finds the GitHub CLI signed in to an admin of the repository. You paste the secret in the terminal yourselves: an agent never sees the key.
- **New**: under Sign-offs every repository with sign-offs shows the last day a CI checked it, and warns if it never happened or more than two weeks have passed.
- **Fixed**: with more than one space, under your name at the bottom of the menu you see the name you gave the space, not its code.
- **Fixed**: in English, the default role is called “main” where the app shows it (Agents, Agent roles).

### 1.35.5 — 25 November 2026

- **Changed**: on this page the versions of the same week sit under one heading, and each keeps its own address.
- **Fixed**: in the [first steps](https://delminio.com/en/guide/first-steps), “First install OpenCode” with the free models stopped right after installing the CLI: it now starts with the chosen model and the connection guide. And the CLI it installs stays on the version chosen in Delminio, without updating itself on first start.

### 1.35.4 — 25 November 2026

- **Changed**: the Terms for personal use (1.3) say that the repository receives the memories everyone in the space can see, not all content: personal memories and those reserved to the admin do not go there. If you had accepted them, you accept them again the next time you sign in.
- **Changed**: the Privacy notice for people (0.8) states backups in one line, with their 60-day maximum.
- **Changed**: for teams, the Terms (1.8) and the Processor agreement (1.6) say that the repository holds the copy of the shared memories, and that for the others the service is the record; the log keeps operations for 90 days and the client's automatic repeated reads for 30.
- **Changed**: the conditions of [change sign-offs](https://delminio.com/en/guide/change-sign-off) state everything Delminio keeps and for how long: as long as the space exists. If you accepted them, you accept them again.
- **Changed**: the [vault](https://delminio.com/en/guide/vault) and [sign-off](https://delminio.com/en/guide/change-sign-off) guides state, in their limits, that like any web app they depend on the server that serves them, and the remedy.

### 1.35.3 — 25 November 2026

- **Changed**: two English commands have clearer names: `domains` is now `focus`, and `vault windows` is now `vault access`. The old names still work.

### 1.35.2 — 25 November 2026

- **Fixed**: in [change sign-offs](https://delminio.com/en/guide/change-sign-off#in-a-ci), the check in the CI speaks your space's language: the file `delminio signoffs ci` writes downloads the client with the read-only key. Before it always spoke Italian. If you already have the file, rewrite it with `delminio signoffs ci`.
- **Fixed**: in the check's count, a commit that touches a sign-off zone without sign-offs now appears under “no sign-offs recorded”.
- **Fixed**: before adding a passkey, confirming who you are with the button in the email now works like entering the code. Before, it took you back to the Dashboard and the confirmation was lost.
- **Fixed**: a review asked from a terminal outside a session says why it isn't recorded, instead of just the usage line.
- **Fixed**: a decision with a check before the command runs it in the repository where the command really runs (`cd other-repo && …`), not in the one the agent is open in.

### 1.35.1 — 25 November 2026

- **Fixed**: when your agent reads a [decision](https://delminio.com/en/guide/protected-decisions#a-decision-in-one-repository-only) that applies only in some repositories, it now also sees which ones. The decision already fired only there: the list was missing from what the agent reads.
- **Fixed**: the summary of a change to a decision, and the decision as the agent reads it, use the app's words: “Verified by” and “What the agent uses instead”.

### 1.35.0 — 24 November 2026

- **New**: a [decision](https://delminio.com/en/guide/protected-decisions#a-decision-in-one-repository-only) can apply only in some of the space's repositories, up to 20, and doesn't fire in the others. You choose them in the Decisions view, under “Applies only in these repositories”.

### 1.34.1 — 24 November 2026

- **Fixed**: at the end of a connection the terminal says the space's name and your name with your role; before it said the space's code, your login and the role as written in the code.
- **Fixed**: in Agents, each computer shows the name the person has in the space, not their login.
- **Fixed**: on a [decision](https://delminio.com/en/guide/protected-decisions) that stops you too, shortening the time allowed for the check before a command comes as a proposal to approve, even when your agent asks for it with your token. Before it applied at once, and a check slower than the new time was skipped.
- **Fixed**: in the Decisions view, the time for the check left empty stays the default; before, saving any other change fixed it at 5 seconds.
- **Fixed**: in [change sign-offs](https://delminio.com/en/guide/change-sign-off#in-a-ci), when git in the CI can't find the commits to check (after a force push to the main branch, or without the whole history) the check goes red and says which range it can't read. Before it said “no commits” and passed.
- **Fixed**: the same passkey confirmation, sent a second time, no longer counts. With synced passkeys (iCloud, Google), which don't count signatures, it counted again for the request's five minutes.
- **Fixed**: at closing, the lines `/closing` generates for “Where we are” count as generated even when the agent rewrites them or joins them into one: before, they became the agent's own lines, went over the limit and the handoff came back.

### 1.34.0 — 24 November 2026

- **Changed**: a blocking decision now stops the commit or the command when its check does not start; before, it let it through with a warning. Before a command, a slow check lets it through as before, but each decision can choose to block, and the time can be set up to 30 seconds.

### 1.33.1 — 24 November 2026

- **Fixed**: the notification for a new passkey opened [change sign-off](https://delminio.com/en/guide/change-sign-off) even in a space that only has the [vault](https://delminio.com/en/guide/vault#the-passkey), where the page said “Not Found”. Now it opens the Vault.

### 1.33.0 — 24 November 2026

- **New**: in the [Vocabulary](https://delminio.com/en/guide/vocabulary), a field for **the mark on messages between sessions**, the word in angle brackets with which agents receive messages from other sessions. By default it is `messages-from-other-sessions`, in Italian `messaggi-dalle-altre-sessioni`; if you want your own, write it there.
- **Changed**: at the top of a linked memory the mark is `_Part of [[…]]_`, in Italian `_Parte di [[…]]_`. Delminio also recognises the earlier one, and memories already written stay as they are.
- **Changed**: in [change sign-off](https://delminio.com/en/guide/change-sign-off#the-trail-for-the-people-who-verify) commits carry the lines in English, `Delminio-Request` and `Delminio-Chain`, because the people who verify read the commits; the earlier ones, `Delminio-Richiesta` and `Delminio-Catena`, still count. The CI downloads the client from `signoff-client` (the earlier name works too) and `delminio signoffs export` writes `delminio-signoff-<date>.json`.
- **Improved**: in English, quotations use English quotation marks, in the app, the guide, the default rules and the messages to agents.
- **Improved**: when the check for a protected decision has not been accepted yet or doesn't start, the warning says the decision is not enforced on that machine until that step is done.
- **Fixed**: in [change sign-off](https://delminio.com/en/guide/change-sign-off#in-a-ci), if the git service gave the CI the repository under an address other than the one connected to Delminio (SSH under another name, for example), the check said green on everything and the merge never stopped. Now the file written by `delminio signoffs ci` carries the repository as it is connected, and on a repository Delminio doesn't know the check goes red. If you already have the file, remove it and run `delminio signoffs ci` again.
- **Fixed**: with Codex, a Delminio command run from inside the sandbox said “I don't know who you are”, and the agent added a session number at random. Now it tells the agent to ask you to approve the command.
- **Fixed**: an agent looking for a terminal command (such as `delminio focus`) among Delminio's tools got only “unknown operation”. Now it is told to run it from the terminal.

### 1.32.0 — 23 November 2026

- **Changed**: in [change sign-off](https://delminio.com/en/guide/change-sign-off#signing) the reviewer's review and signature are a single act. The reviewer reviews the change with their agent, with whatever model they prefer (the author's too: Delminio just writes it down), records the outcome from their computer with `delminio signoffs review` and then signs from the app. A review recorded by someone else, the author included, stays written but does not count for their signature; until theirs is there, the row shows them the command to give to their agent. Changes already signed stay signed.
- **New**: `delminio signoffs ci` writes the CI file for GitHub or Forgejo (for GitLab it says what to add) and the steps to take on the git service: the key among the secrets and the rule on the main branch. It warns you when the CI can't reach your Delminio. All the steps in [In a CI](https://delminio.com/en/guide/change-sign-off#in-a-ci).
- **New**: in the **Repositories with sign-off** card, a repository with sign-off and no zone says so, and **Sign-offs on the whole repo** proposes a zone on every one of its files.
- **Changed**: the rules for agents say that sign-offs stop neither the commit nor the push: you push and open the pull request whenever you like, and the sign-offs are needed before the main branch.
- **Fixed**: with Codex the agent's commits did not reach sign-offs, and did not count in the code review: the work the commit leaves for afterwards ended together with the command. Now it starts detached, as with the other CLIs.

### 1.31.1 — 23 November 2026

- **Fixed**: with the same account in two spaces, the passkey added in the second one replaced the first one's on the phone, and in the phone's list they had the same name. Now each space has its own, and the phone shows it with the space's name (for example “anna · Production”).

### 1.31.0 — 23 November 2026

- **Changed**: the app, the guide, the messages to agents and the default rules use clearer words: **follow-up** instead of “scheduled check”, **approval** instead of “yes”, **Kanban** instead of “board”, **messages** between sessions, a protected decision that **applies to** files and commands and the check that **verifies it**, Delminio's **built-in safeguards**. Command names stay as they were.
- **New**: in the [vault](https://delminio.com/en/guide/vault#the-passkey) granting a secret, showing its value, handing the key to a delegate, making a new code, changing the key and accepting a deposited value ask for a confirmation with your **passkey** — fingerprint, face or PIN —, checked by Delminio: someone who finds the app open on your unlocked phone can no longer grant in your place. It's the same passkey as for sign-offs; if you don't have it yet, the **Your passkey** card at the top of the Vault adds it once. Until then the vault doesn't grant.

### 1.30.3 — 23 November 2026

- **Fixed**: wherever Delminio names a person — in the [Backlog](https://delminio.com/en/guide/backlog) who is doing a task and who gave it to them, the notes and the messages to sessions; in the [vault](https://delminio.com/en/guide/vault) who granted or refused; in exceptions and in phone notifications — it uses the name others see in that space, not the account name. Tasks assigned earlier show it too; notes already written stay as they are.
- **Fixed**: the makers' reply to a report reaches the person who sent it and also the agent of every admin of the space, with who wrote it: before, it waited until the person who sent it came back.
- **Fixed**: if you grant a secret while the agent is still waiting for it, the command runs and the agent no longer also gets the message asking it to run it again, which made it run twice. The message arrives only if the agent had stopped waiting.

### 1.30.2 — 23 November 2026

- **Fixed**: after **Add agent**, under the computers where the agent is ready, the card said “null”.

### 1.30.1 — 23 November 2026

- **Fixed**: in **Add agent** the panel closed by itself while you were choosing, when the view refreshed (a computer changing state), and the choices were lost. Now it stays until you press **Add** or **Cancel**.
- **Improved**: in **Add agent** and in the [first steps](https://delminio.com/en/guide/first-steps) a model that needs a CLI version Delminio hasn't tested yet stays off and says from which version up it is waiting for, instead of refusing the click.

### 1.30.0 — 23 November 2026

- **New**: in [change sign-off](https://delminio.com/en/guide/change-sign-off) every sign-off is a confirmation with the **passkey** of your phone or computer — fingerprint, face or PIN —, rejections included: without a passkey you can't sign. You add it once from **Sign-offs → Your passkey**, after proving it's you (with Delminio Cloud a code to your email, with your own login your password); every passkey added arrives as a notification, and a lost device can be revoked.
- **New**: the report for the people who verify checks again, without Delminio, the device signature of every sign-off, and says with which passkey it was given, when the person joined the space and who invited them. Who joins and leaves the space and who adds or revokes a passkey are in the trail, with who governs sign-off.

### 1.29.1 — 23 November 2026

- **Changed**: in [change sign-off](https://delminio.com/en/guide/change-sign-off) the review is done by an agent with whatever model you prefer, from another session: Delminio records the reviewer's model and says whether it is the author's. Before, only a different model counted.
- **Fixed**: the check before a merge looks at the sign-off zones on the real files of each commit, read from the git where it runs: a change recorded with other files no longer passes as outside the zones, not even merged with a squash.
- **Fixed**: only someone who could sign a change can reject it, the author or a person the zone names for the review.
- **Fixed**: on macOS, after an update, the version of a CLI that an agent still open runs from is no longer deleted.

### 1.29.0 — 23 November 2026

- **New**: in **Add agent** and in the [first steps](https://delminio.com/en/guide/first-steps), under each agent switched on, the **role** it starts from and the **name** of the command. A model you already have can be added again with another role, for example `sonnet5.5-costruttore` ([Agents](https://delminio.com/en/guide/agents)).
- **Improved**: after **Add agent** there is no command to type any more: on the computers with an open session the agent arrives by itself in a few seconds, and the view says **Ready on …** computer by computer.
- **Fixed**: in a space without the base role, **Add agent** did not create the agent; now it proposes the role your other agents start from.
- **Fixed**: at the last step of the [first steps](https://delminio.com/en/guide/first-steps), after a first connection, the **I don't have an agent** choice disappeared, and with it the command that installs the CLI.

### 1.28.3 — 23 November 2026

- **Improved**: in Italian too, Delminio's rules, the messages to agents, the guide and the kit now call the person the agent works with “the user”, as in English. It is also the default name in the [Vocabulary](https://delminio.com/en/guide/vocabulary), and anyone who had chosen a word of their own keeps it.

### 1.28.2 — 23 November 2026

- **Improved**: every computer deletes by itself the CLI versions no agent uses any more — Claude Code, Codex, Qwen Code and OpenCode —, after every successful alignment. One that is needed again is downloaded again when it is needed ([Agents](https://delminio.com/en/guide/agents)).

### 1.28.1 — 23 November 2026

- **Improved**: in the [vault](https://delminio.com/en/guide/vault), everyday secrets are given with **time-bound access**: with a single approval from your phone, for an hour commands with those secrets start without asking. The words change in the app, in the messages to agents and in the guide; secrets already marked stay as they were.
- **Fixed**: the guide said the memory repository carries a copy of all memories. It carries the shared memories, the handoffs, the Backlog and decisions; personal and admin-only memories do not go there ([Memories on git](https://delminio.com/en/guide/memories-on-git)).
- **Fixed**: the message of a command stopped by a [protected decision](https://delminio.com/en/guide/protected-decisions) could end with two full stops.
- **Improved**: the [Dashboard](https://delminio.com/en/guide/dashboard) calls the agents a session launches subagents.
- **Improved**: Delminio's image installs the system's security updates with every version.

## Week of 16 November 2026

**OpenCode** arrives, the fourth CLI, with its free models: you start by choosing the agents you already have, and Delminio installs the ones that are missing. Protected decisions now apply to the agent's tools too and can stop the admin, and the first version of change sign-off arrives.

### 1.28.0 — 22 November 2026

- **Improved**: the history of change sign-offs can no longer be rewritten without it showing. Every commit in a repository with sign-off carries the chain's **anchor** (`Delminio-Catena`), and the people who hold Delminio's database cannot change it without the report saying so. The acts of the people who administer — turning sign-off on and off, for everyone or in a repository, creating, changing or withdrawing a zone, the CI keys — also enter the chain, and the report lists them. With a token they can't be turned off, not even from the settings ([Change sign-off](https://delminio.com/en/guide/change-sign-off)).
- **New**: a sign-off zone states its **checks** — the command that runs after every commit on the commit's files, and until it exits 0 the change can't be signed — and always asks for a review by another model and at least two people, the author and the reviewer. The reviewer signs after the checks and the other model. `delminio signoffs checks` runs the checks again on the commit, and `delminio signoffs review` records the review of a whole branch in one go.
- **Improved**: in a repository with sign-off every commit has someone who answers for it: one Delminio did not see being made does not pass the check, not even outside the zones. A zone applies from the moment it is created, on branches already open too.
- **Improved**: the report reads the signatures from the chain and says if the database says otherwise; for a commit merged with a squash it carries the words of the branch's commits; for a commit Delminio did not see being made it says that the author git reports is not verified.
- **Fixed**: the person's words are no longer lost when the computer has just been switched on or after a commit in a repository without sign-off; a commit redone after the network dropped finds its words again; the check says when the words were removed from the message; a commit thrown away no longer stays to sign forever, and it can be discarded from the app.

### 1.27.1 — 22 November 2026

- **Fixed**: on Android, Chrome sometimes replaced the notification of an exception waiting for you with its own warning, “Possible spam”, and anyone who tapped “Unsubscribe” stopped receiving anything from Delminio. Notifications from [protected decisions](https://delminio.com/en/guide/protected-decisions) and the [vault](https://delminio.com/en/guide/vault) now only say who is asking and what is waiting for you: the reason, the decision and the names of the secrets are read in the app, also because anyone near the phone can read them.

### 1.27.0 — 22 November 2026

- **New**: change sign-off per repository. Once on, it applies only in the repositories the admin chooses from **Sign-offs**, in the **Repositories with sign-off** card: there commits carry the person's words and changes in the zones are signed; in the others nothing is recorded — not even the words on the computer — and the CI check says so and exits with 0. A sign-off zone can say in which repositories it applies ([Change sign-off](https://delminio.com/en/guide/change-sign-off)).
- **Fixed**: in a CI the repository address often carries a token: the sign-off client now removes it before sending it to Delminio or writing it in the report.

### 1.26.0 — 22 November 2026

- **New**: change sign-off. Every commit an agent makes carries the words the person wrote to it, and Delminio keeps their fingerprint; on the files of a **sign-off zone** the change is signed from the app, first by the author — the person who directed the agent and answers for it — then by the reviewers. Sign-off zones are created from **Sign-offs**, and the people who must sign get a notification; a branch is signed in one go, with one signature recorded per commit. `delminio signoffs check` tells a CI what is missing before a merge — even without the client, with a read-only key — and finds the signatures of a branch merged with a squash or a rebase; `delminio signoffs description` writes the pull request text with the person's words, and `delminio signoffs report` the report for the auditor. It is an on-request feature: it exists where the licence carries it, and the admin turns it on from the **Sign-offs** menu item ([Change sign-off](https://delminio.com/en/guide/change-sign-off)).
- **Fixed**: with [protected decisions](https://delminio.com/en/guide/protected-decisions) off, asking for an exception or for the list of decisions answered with a Delminio error instead of saying the feature is off.
- **Fixed**: in an English space the opening pointed the agent to the Italian command for reading the previous session's handoff, and the agent wrote it on screen. Now it uses the name in the space's language. The same for the handoff text, which in English now ends with `END`.
- **Fixed**: when connecting a computer that doesn't have an agent yet, the final message only talked about Qwen Code, twice. Now it says how to install one, from [Agents](https://delminio.com/en/guide/agents) → “Connect another computer” → “I don't have an agent”.
- **Fixed**: a member saw an empty box under their account in [Access](https://delminio.com/en/guide/access). And the [Dashboard](https://delminio.com/en/guide/dashboard) said “The last 1 handoffs”.

### 1.25.2 — 22 November 2026

- **Fixed**: when the connection installs the agent and starts it, it always told you to type the opening command in Italian. Now it says it in the space's language ([First steps](https://delminio.com/en/guide/first-steps)).
- **Fixed**: in an English space Delminio's rules were filed under categories the catalogue doesn't have, and the [Dashboard](https://delminio.com/en/guide/dashboard) showed twenty-five memories to fix from the first day. Now they take the name the category has in the space's language, and when the language changes the memories follow it; spaces already affected are fixed by the update ([Categories](https://delminio.com/en/guide/categories)).
- **Fixed**: an exception waiting for a decision in the [Backlog](https://delminio.com/en/guide/backlog) showed the stopped command with an Italian word in front of it. Now there's only the command.
- **Fixed**: when you asked the agent to run `delminio accept` or `delminio disconnect`, the message only said it can't be done by an agent. Now it tells you to open a terminal outside the agent, in the project folder.

### 1.25.1 — 22 November 2026

- **Improved**: your account can be found from the app. Tapping your name at the bottom of the menu opens [Access](https://delminio.com/en/guide/access), and on Delminio Cloud the **Your account** card has the “Manage account” button, which opens the page where you change your email address and delete your account. Before, there was only a word inside a sentence, and the guide didn't say how to leave.
- **Fixed**: the first steps and the Agents, Agent roles and Git views always wrote Delminio's commands (the one that prepares the agents, the opening one) in Italian, even for those using Delminio in English: now `delminio agents` and `/opening`, in the language you use Delminio in ([First steps](https://delminio.com/en/guide/first-steps)).
- **Fixed**: the first time you connect a computer, the `delminio` command is created in a folder the open terminal doesn't yet look in for commands, and it answered “command not found”. Now the connection says so and gives you the command written in full ([First steps](https://delminio.com/en/guide/first-steps)).

### 1.25.0 — 22 November 2026

- **Improved**: in the vault, the members who grant their own agents' requests are called **delegates**, and a delegate's phone is activated by approving the device. A delegate's secrets are chosen from their side, all together, with a filter by name, **Select all** and, for someone joining a team already at work, the same secrets as another delegate. Before, each secret had to be opened and assigned one by one (The vault).
- **Fixed**: in the **Delegates** card the member is chosen from a list. Before, on the phone the list didn't open and the name had to be typed by hand.
- **Fixed**: on the Cloud the command that connects the computer, in the first steps, spoke Italian until it was approved, even in an English space. Now it speaks the language you use Delminio in ([First steps](https://delminio.com/en/guide/first-steps)).

### 1.24.2 — 22 November 2026

- **Fixed**: in an English space the first steps suggested an Italian name for the memory repository, `memorie-delminio`, and used it if you left the field empty. Now the default name is in the space's language ([First steps](https://delminio.com/en/guide/first-steps)).

### 1.24.1 — 22 November 2026

- **Fixed**: the first time you open Delminio it speaks your browser's language, if Delminio has it. Before, it spoke Italian: even someone arriving from an English invitation found the agreement and the first steps in Italian, and the agreement page has no language choice. The language stays yours, and you change it from [Access](https://delminio.com/en/guide/access).
- **Fixed**: a new Cloud space is created in the language of its invitation, with the rules, the first-start tasks and the basic protected decisions in that language. Before, it was always created in Italian ([Spaces](https://delminio.com/en/guide/spaces)).
- **Fixed**: when you change the language of a space that is still empty, the first-start tasks in the [Backlog](https://delminio.com/en/guide/backlog) and the basic protected decisions move to the new language too; the ones you had already changed stay as you wrote them. Before, they stayed in the old language, and the [Dashboard](https://delminio.com/en/guide/dashboard) showed them first ([Settings](https://delminio.com/en/guide/settings)).
- **Fixed**: in [Access](https://delminio.com/en/guide/access), under “Invite a person”, the words “nullnull” appeared, and in [Settings](https://delminio.com/en/guide/settings) a brand-new space showed a git error about the memories in red, before it even had a repository: now it says the repository isn't connected yet.
- **Fixed**: in English the guide ([Collaborators](https://delminio.com/en/guide/outside-collaborators)) and the Codex connection messages said `apertura`; they now say `opening`, like the English commands.
- **Fixed**: a memory that cites a file of another repository of the space (for example “in Giano”) is no longer flagged as a missing path.

### 1.24.0 — 21 November 2026

- **Changed**: Delminio works only with OpenCode 2. Agents that were on OpenCode 1 move by themselves to the latest tested version 2, and a version 1 can no longer be chosen: OpenCode 1 does not load Delminio's plugin, and the agent started without memory or checks. Your own OpenCode 1 opened in a connected project tells you how to update ([Agents](https://delminio.com/en/guide/agents)).
- **Improved**: agents on OpenCode 2 summarize the conversation like the ones on Qwen Code, at 300,000 tokens or at 85% of the context if that is smaller, and no longer prepare the summary in advance with extra calls on your key. If the model does not answer for a minute they try again, and after a few minutes they stop with an error instead of waiting forever. These are two new default values, which you can keep or update like the others ([Agents](https://delminio.com/en/guide/agents)).
- **New**: an agent on OpenCode that makes the same call again and gets the same answer is stopped the third time, and told to take another route or to stop and tell you what is blocking it. OpenCode does not do this on its own, and a small model could go round in circles for hundreds of calls ([Agents](https://delminio.com/en/guide/agents)).
- **Fixed**: agents on OpenCode also read the instructions you wrote for Claude in `~/.claude/CLAUDE.md`, next to the rules Delminio gives them. Not any more; the project's `AGENTS.md` and your skills stay ([Agents](https://delminio.com/en/guide/agents)).

### 1.23.2 — 21 November 2026

- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard) the latest finished sessions say who was working in them and the model's name, like the ones at work.

### 1.23.1 — 21 November 2026

- **Improved**: when a device's notifications switch off, the message no longer assumes it was the phone.
- **Fixed**: on a request that touches your customers' data, **Deny** did not open the field for the reason and nothing happened: the request stayed pending. Now the field opens, as it does for **Grant**.
- **Fixed**: `delminio errors` also hid file paths, so you couldn't tell which file had caused the error. Now it hides only what looks like a key or a password ([Commands](https://delminio.com/en/guide/commands)).
- **Fixed**: an agent looking up an exception by its code (D7) got “no protected decision”: now it finds it, with who asked for it and what was decided.

### 1.23.0 — 21 November 2026

- **New**: `delminio errors` tells you, in short, which of the agents' calls failed on this computer: by kind, by program and the latest. Claude Code collects them while the agent works, and they stay on the computer even when the conversation is deleted; what isn't an error — an Esc, a search that finds nothing — stays hidden ([Commands](https://delminio.com/en/guide/commands)).
- **Fixed**: a protected decision on a command also looked at the whole line, and two independent commands written one after the other were stopped as if they were one. Now each command is looked at on its own, together with what prepares it (a variable, a folder), and so it also recognises some that used to slip through ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).
- **Fixed**: on a computer that had never connected to the git service of the memories, connecting sat still for a minute on the copy of the memories, saying nothing. Now it doesn't wait, and goes straight to the way that works.
- **Fixed**: **Connect GitHub** open in two tabs used the same code twice: one tab ended in an error while the other created the repository. Now it uses it once, and both say it's done ([First steps](https://delminio.com/en/guide/first-steps)).
- **Improved**: in [Access](https://delminio.com/en/guide/access) the name field says it's the name others see, even when it's already filled in.
- **Improved**: [Memories on git](https://delminio.com/en/guide/memories-on-git) say what anyone reading the memories repository sees: reserved and personal memories are never there, but all the others are, including those their role in Delminio keeps closed.

### 1.22.7 — 21 November 2026

- **Improved**: [Protected decisions](https://delminio.com/en/guide/protected-decisions) say what happens when, after an exception granted from the app, your CLI asks for its own permission or stops the command, and how to leave that command to Delminio's judgement.

### 1.22.6 — 21 November 2026

- **Fixed**: an exception on third-party data granted from the app covers the command that was stopped, identical. The agent, though, ran again the one it had described in its why, sometimes slightly different, and was stopped again, with a new request for you. Now we tell it the exact command when it asks for the exception and when you grant it, and if it runs another one we remind it which one goes through ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).
- **Improved**: the why of an exception on third-party data, when you grant or deny it, is written inside the card in **Waiting for you**, with its own button, and no longer in the browser's little window.
- **Fixed**: the [Dashboard](https://delminio.com/en/guide/dashboard) and the Exceptions view show who is working or who is asking by the name others see, not by the account name.

### 1.22.5 — 21 November 2026

- **Improved**: a computer that can't read the memories repository — for example a collaborator who isn't in your GitHub — no longer needs a key added by hand. With Claude Code the memory index reaches it from Delminio in the opening, as already happened with Codex and Qwen Code, and the agent no longer reports it as a fault. The connection says so without alarm; the local copy stays for anyone who has access to the repository ([A session with Delminio](https://delminio.com/en/guide/a-session)).

### 1.22.4 — 20 November 2026

- **Fixed**: the [Dashboard](https://delminio.com/en/guide/dashboard) opens right away again, and while it loads it says so instead of staying blank. With agents following the latest version of their CLI, Delminio asked the provider for that version's number for every agent every time it opened, and the Dashboard stayed empty for up to ten seconds: now only installing asks for that number, and it is remembered. The Dashboard carries only what it shows, and the “To clean up” list arrives when you open it.
- **New**: the name others see you by can be changed whenever you like, in [Access](https://delminio.com/en/guide/access), with **Change name**. Before, it was given only at the first sign-in, and anyone who signed in without giving it kept their account name instead.
- **New**: in the [first steps](https://delminio.com/en/guide/first-steps) Delminio creates the memories repository on GitHub itself: press **Connect GitHub**, type on GitHub the code it shows you, and Delminio creates the private repository, adds its deploy key and sends the first copy. The permission you give is used only for that, and Delminio doesn't keep it. Before, you had to create the repository, paste its SSH address and add the key with write access by hand; with another git host that is still the way, under **I already have a repository**.
- **Fixed**: when a new model arrives for your agents, **Update** also works with agents that follow the latest version of their CLI: before it gave an error. And if you had already added the new model's agent, the update no longer tries to rename the previous one on top of it, which failed and left the card there for good: it offers **Remove the previous one** or **Keep both** ([Agents](https://delminio.com/en/guide/agents)).
- **Improved**: for Codex the recommended model is GPT-6.2 Sol, with the same context window as 6.1. Anyone with an agent on GPT-6.1 Sol finds it among the update's news, and decides whether to switch.
- **Fixed**: when two sessions updated the agents at the same moment, an agent's command could look changed by hand and stop updating. Now the second one reads again before writing. It comes with the connection: there is nothing to do.

### 1.22.3 — 20 November 2026

- **Fixed**: in the [Backlog](https://delminio.com/en/guide/backlog) search, a code with B (`B42`) opens that item at the top, like the number alone. Before only the old F opened it, and B searched among the words.
- **Improved**: the Delminio client in the project is now in several files: the CLI launchers, the git hooks, a session's worktree and the token count each have their own, next to `.claude/delminio.sh`, and the safety copy is made by a file the connection downloads and does not leave in the project ([What Delminio installs](https://delminio.com/en/guide/what-delminio-installs)). They come with the connection: there is nothing to do.

### 1.22.2 — 20 November 2026

- **Improved**: [Backlog](https://delminio.com/en/guide/backlog) items have the code **B**, for Backlog: `B42` instead of `F42`. The number stays the same, and F, the old letter, always works: written to the agent, searched in the Backlog or in the memories, where searching for a code also finds the texts that still carry the F. The letter used to come from a name the Backlog no longer has.
- **Fixed**: phone notifications are switched on once and arrive from every space you're in; the card in [Settings](https://delminio.com/en/guide/settings) says which ones. Before, each space had its own key and the phone kept only one: switching them on in one space silently switched them off in the others, and an exception request from that space didn't arrive. With more than one space the notification says which one it comes from, and tapping it takes you into that space. A phone that already had them on redoes them by itself the next time the app opens; on iPhone a notice appears to switch them back on with a tap ([The app on your phone](https://delminio.com/en/guide/phone-app)).

### 1.22.1 — 20 November 2026

- **Fixed**: when an agent reads a decision about third-party data, approved or refused change proposals no longer count among its exceptions: they are in the Decisions view ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).

### 1.22.0 — 20 November 2026

- **New**: the vault has delegates. The admin adds a member as a delegate and assigns them some secrets; the delegate receives the key on their phone, and from then on their agents' requests for their secrets reach them and they grant them. When a secret is added, or a deposit accepted, the app asks who it goes to (The vault).
- **New**: a repository of the space that isn't on a computer is suggested by the agent as soon as it starts there, saying what it's for; with the person's yes it clones it next to the project and connects it. When the admin adds a repository to the space, the agents at work hear about it straight away. Before, the person working had to clone and connect it themselves, and without knowing it the agent was left without the code to work on ([Git](https://delminio.com/en/guide/git)).
- **New**: a decision that stops the admin too, or that protects third-party data, is not withdrawn or loosened by your agent on its own. If you ask it, the change becomes a **proposal** that reaches you as a single notification, in **Waiting for you** and on the decision's card, with how it was and how it will be: tap **Approve** and Delminio applies it. Before, the change from the agent was refused and had to be redone by hand from the card; and on a decision about third-party data the agent could withdraw it with your token ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).
- **Fixed**: in the [Git](https://delminio.com/en/guide/git) view on the phone, the "connected on N computers" pill wraps inside the card instead of spilling out, and a repository shared by another space shows its name above and its address and space below, separated. Before they ran together on one line.
- **Fixed**: in an installation with several spaces, the Backlog command the agent reads in messages is its own space's. Before, every space received the main space's one, and an agent could read another space's Backlog on the same machine without noticing ([The Backlog](https://delminio.com/en/guide/backlog)).

### 1.21.1 — 19 November 2026

- **Fixed**: inside a worktree of the repository, the checks of decisions and the Backlog probes accepted from the clone now run. Before, the worktree looked for a list of acceptances of its own, empty: there the check did not run, and the agent was told nobody had accepted it ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).

### 1.21.0 — 19 November 2026

- **New**: a decision that blocks can stop the admin too, with the **Stop the admin too** switch on its card. Usually the admin goes past it with a warning, and so does their agent, which works with their access; this way it stops you too, you grant the exception only from the app, and withdrawing or loosening it is done only from there ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).

### 1.20.0 — 19 November 2026

- **New**: a decision on a command can carry its **check before the command**, a project script that Delminio runs before every command the decision lives on, with the command and the folder it is about to run in. So the decision speaks only when the command really undoes it: “compose only from the main clone” stays quiet from the main clone and fires from another folder. On each computer it runs after the person's yes from a terminal of theirs (`delminio accept`), like the commit check ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).
- **New**: in **Decisions** each decision says when it fires — before its files are changed, before its commands, at the commit — and the admin, opening its card, changes its files, its commands and whether it warns or blocks, in their own words. Before, from there you could only withdraw it ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).
- **New**: a decision can live on the agent's **tools**, not only on files and commands: “no agents without my yes” on `Agent` and `spawn_agent`, “the CRM is read, not exported” on its MCP server's tools. It warns, blocks or lets its check decide, as on commands ([Protected decisions](https://delminio.com/en/guide/protected-decisions)).
- **New**: opening a decision with a check, **Where the check runs** says computer by computer where a person accepted it and where it waits for `delminio accept`. Before, only each computer knew.
- **New**: at the bottom of **Decisions**, **The project's hooks** (the `.delminio` scripts, with where they run and where they are stopped) and **Delminio's built-in safeguards**, with how many times they stopped an agent.
- **Improved**: a decision with its check counts as met only when the check says the command undoes it: before, every command that resembled it counted.
- **Fixed**: `.delminio/lascito.sh`, which runs when the CLI shuts down, coming from another person's commit no longer runs until you accept it (`delminio accept`), like the other project scripts. Before, it always ran ([What Delminio installs](https://delminio.com/en/guide/what-delminio-installs)).
- **Fixed**: a decision that blocks a command or a tool, or that has a check, is no longer said to have “nobody noticing”: Delminio notices.
- **Fixed**: in the **Plugins** and **Decisions** views, a computer with no skills of its own shows its name instead of a code.
- **Fixed**: on decisions that are not about third-party data, the road the agent takes instead is no longer called “instead of the data”.

### 1.19.0 — 19 November 2026

- **New**: handoffs can be searched. When an agent searches the memory, next to the memories it gets the handoffs of past sessions closest to what it is looking for, with the passage that answers; looking for exact words, the lines that contain them. So it finds the day something was said or decided even when it is only in a handoff. It sees only the handoffs it can read ([A session with Delminio](https://delminio.com/en/guide/a-session)).
- **New**: the [Plugins](https://delminio.com/en/guide/plugins) view in the menu shows the plugins that the CLIs of the connected computers have installed, with their version, whether they are on and the marketplace they come from, and the marketplaces each computer knows. The computer reports them each time an agent starts, never with the plugins' files.
- **New**: the [team's plugins](https://delminio.com/en/guide/plugins): the admin chooses the plugins from a marketplace that every agent in the space receives, or only those of a role, on Claude Code, Codex and Qwen Code. On each computer they are installed after the person's yes from their own terminal (`delminio accept`), and uninstalled only where Delminio put them.
- **Improved**: the person who accepts the contracts for a team, in the Cloud, gives only the Customer's company name and country. Before, a VAT number or tax code and the full registered address were also required, and the form mentioned the SDI code and certified email, which only concern Italian invoices: invoicing details are asked when you move to a paid plan ([Access](https://delminio.com/en/guide/access)).
- **Fixed**: in the same form every field says it is required and, while it is empty, what it is missing. Before, the button stayed off without saying why. An invisible character pasted along with the text no longer gets the field rejected.
- **Fixed**: a Qwen Code agent installed with **First install** finds by itself the key you gave it at its first start: before, its command said the key was missing, and you had to put it in the terminal again.
- **Fixed**: the agent guiding you through the [first steps](https://delminio.com/en/guide/first-steps) runs the connection giving it time to wait for your approval: with Claude Code and Qwen Code the command stopped after two minutes, and the code to approve was no longer valid.

### 1.18.0 — 19 November 2026

- **New**: in the [first steps](https://delminio.com/en/guide/first-steps) the first step is **Your agents**: you say what you already have — a Claude or ChatGPT subscription, a provider's key, nothing — and switch on only the agents you'll use. Before, a new space started with eight Claude and Codex agents, and none for anyone starting from OpenCode or Qwen Code.
- **New**: in the [Agents](https://delminio.com/en/guide/agents) view, **Add agent**: the same switches, and the computers where the missing CLI should be installed. Someone who uses Claude and wants to try OpenCode for free switches it on, ticks their computer, and Delminio installs it for them.
- **Improved**: the agent with OpenCode's free models no longer has a fixed model: at launch it picks one that answers at that moment. Before, you wrote the name of a free model, and it stopped working when OpenCode withdrew it.
- **Improved**: the agents' proposals suggest only the model that replaces one you use. The other new models show up in **Add agent**, marked “new”.
- **Fixed**: the Qwen Code versions tested with this Delminio start from 0.26.9: with the earlier ones an agent on the Anthropic provider got an error at its first answer. In the [Agents](https://delminio.com/en/guide/agents) view those versions now show as not tested.

### 1.17.8 — 18 November 2026

- **New**: the [team](https://delminio.com/en/guide/skills) is changed by the admin and the members they choose, in the **Who can change the team** card of the Skills view. The other members, and their agents, propose: the proposal appears in the **Proposals for the team** card, anyone who can change the team accepts or declines it with the reason, and the person who made it gets a notification. Before, a member could not even propose. MCP servers stay the admin's ([The team](https://delminio.com/en/guide/team)).
- **Fixed**: in the [Backlog](https://delminio.com/en/guide/backlog), the card of a follow-up that is already closed shows only its date: before, it still said how many days it had been due, as if nobody had looked at it.

### 1.17.7 — 18 November 2026

- **Improved**: the [team](https://delminio.com/en/guide/skills) now reaches the OpenCode agents Delminio starts too: skills, commands, agents and accepted MCP servers, for everyone or for their role. A team skill or agent is called `team-name`, and one of yours with the same name stays yours.
- **Improved**: the Codex and OpenCode versions tested with this Delminio include the latest ones: Codex 0.169.0 and 0.170.0, OpenCode 1.19.6 and 2.3.2 ([Agents](https://delminio.com/en/guide/agents)).
- **Fixed**: an OpenCode agent created from the [Agents](https://delminio.com/en/guide/agents) view, on a computer that had no OpenCode when it was connected, started without Delminio's memory: now it has it from its first start.
- **Fixed**: an OpenCode agent with a key chosen in the [Agents](https://delminio.com/en/guide/agents) view would not start, saying the key was missing; the keys card did not count it among those using the key.
- **Fixed**: if a space's acceptance records cannot be read, its deletion stops and says why, instead of going on as if there were none.
- **Fixed**: someone entering a space without having accepted their personal terms of use no longer gets access or connects a computer: they accept them from the app first.

### 1.17.6 — 18 November 2026

- **Improved**: in the [first steps](https://delminio.com/en/guide/first-steps), someone without an agent has a single path for all four CLIs: the “First install” command is there for Qwen Code too, at every step before the last one, and running it again reopens the agent with the sentence without downloading anything. At the first start Qwen Code asks which model to connect to, a Qwen account or a provider's key. The connection then is the one of someone who already had the agent, and the last step no longer says the agent has already started when that isn't true.
- **Improved**: Delminio's server in the CLIs is called “memoria”, and its two tools have a full name without “delminio” repeated: on Claude Code `mcp__plugin_delminio_memoria__delminio` instead of `mcp__plugin_delminio_delminio__delminio`, which agents kept getting wrong. Permissions already given move to the new name by themselves, at the first start of an agent after the update. The names for each CLI: [What Delminio installs](https://delminio.com/en/guide/what-delminio-installs). An OpenCode 2 session open during the update sees the server change name once (OpenCode reloads the plugin by itself), and the agent may get a few calls wrong: reopen it.
- **Improved**: OpenCode agents have the **Conversations on disk** choice, like the other CLIs: Delminio deletes only its agents' conversations, not the ones you have with OpenCode on your own ([Agents](https://delminio.com/en/guide/agents)).
- **Improved**: in the [Agents](https://delminio.com/en/guide/agents) view the keys card is called “Provider keys” (it was “Qwen Code keys”): the same keys serve OpenCode agents too.
- **Fixed**: on a computer where both OpenCode lines had worked, the tokens of OpenCode 2 sessions did not reach the count.
- **Fixed**: disconnecting the last project left on the computer the OpenCode versions Delminio had downloaded ([What Delminio installs](https://delminio.com/en/guide/what-delminio-installs)).
- **Fixed**: an MCP server of the [team](https://delminio.com/en/guide/skills) can no longer be called like Delminio's: in Codex and Qwen Code it took its place, and the agent was left without memory. Connecting also tells you when one of your servers in the project's settings has that name.

### 1.17.5 — 18 November 2026

- **Improved**: in the [first steps](https://delminio.com/en/guide/first-steps), someone without an agent can also choose OpenCode: it installs with the first command, and asks for a provider's key or to try OpenCode's free models, picked among those answering at that moment.
- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard) Delminio's weight on a session reads only in its tokens; the line under the session says what it received from Delminio (memories, messages, wake-ups).
- **Improved**: in the [Skills](https://delminio.com/en/guide/skills) view the “All” tile is gone, as it repeated the total already written above; a chosen tile, pressed again, goes back to showing everything.
- **Fixed**: tokens, hook cost and loaded skills are written only on the sessions of the person who sends them, or of the admin: before, a person could write them on the name of someone else's session.
- **Fixed**: a variable starting with `DELMINIO_` can no longer be written into an agent's environment, in the [Agents](https://delminio.com/en/guide/agents) view: they belong to each computer's connection, and the agent's command doesn't take them even from a changed registry.
- **Fixed**: an MCP server with a variable in its address (for example `http://localhost:${PORT}/mcp`) stopped the reading of skills, commands and agents on the whole computer.
- **Fixed**: the Agents view said nothing updates by itself, even where you chose a version that updates itself; in the Spaces view a repo's name and “this space only” read stuck together.

### 1.17.4 — 18 November 2026

- **Fixed**: the box's “First install” command installed the agent but then said it had not, and did not start it.

### 1.17.3 — 18 November 2026

- **Improved**: someone without an agent who chooses Claude Code or Codex, in the [first steps](https://delminio.com/en/guide/first-steps), installs only the agent as the first move, and it starts already with the sentence to follow. From there it takes them through everything: the GitHub account if they have none, the SSH key, the project, the memory repository with its deploy key, the connection. Anyone who already knows how to do a step tells the agent and skips it.

### 1.17.2 — 18 November 2026

- **Improved**: `delminio` on its own, or `delminio help`, shows the commands you run from the terminal, with what each one does, in the space's language; a mistyped command also answers with that list. Before it also showed the names the agent uses, and in English they stayed in Italian. The same list is on the [Commands](https://delminio.com/en/guide/commands) page.

### 1.17.1 — 18 November 2026

- **Improved**: on a Delminio you installed, the invitation takes **the address the person will come in from**, and the link starts there: someone arriving through a VPN or an IP no longer gets a link that does not open. Delminio remembers it for the next invitation ([Access](https://delminio.com/en/guide/access)).
- **Fixed**: a collaborator who clones the project's repo from another address of the same server (an IP, another name, an SSH alias) connects to the same repo, instead of being told it is a new repo to ask the admin for. Delminio recognises it from the path; on GitHub, GitLab and the other public hosts the same path stays another repo.
- **Improved**: [Bringing someone in from outside](https://delminio.com/en/guide/outside-collaborators) has the part to hand to the collaborator, and the text for the agent knows when the person came in with an invitation.

### 1.17.0 — 18 November 2026

- **New**: in an installation with several spaces, **Rename** in the [Spaces](https://delminio.com/en/guide/spaces) view: every space, the main one too, can have a name people read, with capitals and spaces, in the label at the top, on the cards and to the agents. The technical name stays as it was, and connected computers need do nothing.
- **Improved**: on Delminio Cloud the name of the first space is chosen by the person who signs in first, and it is required; a new space is called what you type, no longer with the first space's name in front. Inside Delminio every new space has a technical name that says nothing about you. The spaces you already have stay as they are.
- **Improved**: closing or deleting a space is confirmed by typing the name you read.
- **Fixed**: in a space, a collaborator who starts an agent whose role takes memories from the main space starts from the space's default role, instead of stopping with a message that a memory of the role is missing ([Bringing someone in from outside](https://delminio.com/en/guide/outside-collaborators)).

### 1.16.2 — 17 November 2026

- **Improved**: an agent's fixed options and environment variables, in the [Agents](https://delminio.com/en/guide/agents) view, reach a computer only after the person has accepted them from their own terminal with `delminio accept`: they run with their permissions, and an option can start a server or a hook. If they change they are asked again, and meanwhile the previous command stays. Agents already running on a computer at the time of the update stay as they were.

### 1.16.1 — 17 November 2026

- **Improved**: the connection on your computers updates itself only with signed files. With every version Delminio signs the connection's files with the release key, the same as the packages, which is not on the server; the computer installs them only if the signature checks out. A file changed on the server, Delminio Cloud included, does not reach your computers: the previous connection stays, and the agent tells you ([What gets installed](https://delminio.com/en/guide/what-delminio-installs)).

### 1.16.0 — 17 November 2026

- **New**: OpenCode is the fourth agent CLI, in the [Agents](https://delminio.com/en/guide/agents) view next to Claude Code, Codex and Qwen Code. It talks to the same providers as Qwen Code, plus OpenCode's free models, which need no key: a new OpenCode agent is created with those. Delminio installs the chosen version on the computer, also when you ask for it from the view, and the agent starts with its role instead of OpenCode's default instructions; your own OpenCode settings stay as they are.
- **New**: an agent can update itself. In the version choice, at the bottom, **Updates itself: always the stable** (or **the latest**): the agent follows that channel, including versions we have not tested yet, and the view says so next to today's number. By default it stays on a precise version, which changes when you choose it.
- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard), sessions on OpenCode have their own token count, launched agents included; before they stayed at zero.

### 1.15.0 — 17 November 2026

- **New**: in the [Skills](https://delminio.com/en/guide/skills) view, next to the skills, the commands, agents and MCP servers the computers already have, the project's or personal ones, on Claude Code, Codex and Qwen Code, with a filter by type. Of a server only the names of its variables and headers arrive, never their values. **Bring to the team** works for them too: a command or an agent is sent by its computer, a server opens the form with its fields and you save it.
- **Fixed**: a session closed after a few minutes, before it started working, no longer reaches the sessions that open afterwards as a notice.

### 1.14.11 — 17 November 2026

- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard), the lines under a session's tokens say it more simply: how many went to the agents launched by the session, and how many the CLI spent outside the conversation, for example on the auto mode permission check.
- **Fixed**: the Privacy notice for people also covers the usage counts of the workspace, what they are for and how long they are kept: anyone who signs in sees it again.

### 1.14.10 — 17 November 2026

- **Improved**: in the [Dashboard](https://delminio.com/en/guide/dashboard), a session's tokens include the agents it launches, on Claude Code, Codex and Qwen Code: they have their own conversations, and before they were left out of the count even when they spent as much as the session. A line under the total says how many are theirs and with which model. On Qwen Code, at the end of the session, what the CLI spends on its own comes in too, like the auto mode classifier: the total matches the CLI's.
- **Fixed**: on Qwen Code, with **Conversations on disk** set to **When the session ends**, the conversations of the agents launched by the session stayed on the computer. Now they go with it, and so do those left by earlier sessions.
- **Fixed**: on Codex, a notice about the time of Delminio's end-of-session steps always showed at the bottom. Now it is gone; at the first start after the update Codex asks once to approve those two steps.

### 1.14.9 — 16 November 2026

- **Improved**: new spaces start with an agent on Claude Fable 5.2, and no longer one on Fable 5.1 as well. If you already have an agent on Fable 5.1, Fable 5.2 appears among the update's news and you decide whether to move to it; Fable 5.1 can still be chosen in the [Agents](https://delminio.com/en/guide/agents) view.
- **Fixed**: “to decide”, in the [Backlog](https://delminio.com/en/guide/backlog), the [Dashboard](https://delminio.com/en/guide/dashboard) and the agent's opening, also counted the things on hold, waiting for something to happen, which cannot be decided now. Now it counts only the ones waiting for a decision; the others stay in the list, marked ⏸.
- **Improved**: if you work for several spaces from the same computer, even of different Delminios (your Delminio Cloud and a client's Enterprise), you can have the same agent name in all of them: the folder you start it from decides the space ([Spaces](https://delminio.com/en/guide/spaces), “The folder decides the space”). Before, the second space stopped and asked to rename one, and agents on Codex, which have settings of their own for each space, could not share a name.

### 1.14.8 — 16 November 2026

- **Improved**: an agent asking for a long memory without saying which piece it needs gets its head and the list of its sections, and opens the one it needs; whole only when it asks for it on purpose, to rewrite or review it. In the app you always see it whole.
- **Improved**: the memories to clean up now include those with a section so long it only opens whole, and the limit of a memory that does not arrive at startup asks whether it holds one subject: the rules “The shape of a memory” and “How to write a memory” and the [Categories](https://delminio.com/en/guide/categories) and [Memories](https://delminio.com/en/guide/memories) pages say so.
- **Fixed**: the [memory review](https://delminio.com/en/guide/memory-review) counted twice the lines of a commit redone with a rebase or an amend: both the old commit and the new one stayed. Now the old one leaves the count.

### 1.14.7 — 16 November 2026

- **Fixed**: on the phone, the [Backlog](https://delminio.com/en/guide/backlog) with “Questions for you” open spilled to the side and the view scrolled right. Now it fits the screen.
- **Fixed**: the [memory review](https://delminio.com/en/guide/memory-review) also counted the lines of files deleted entirely, so deleting old code made a review look due. Now a deleted file does not count.
- **Fixed**: when an agent resumed a vault request that had already expired, nothing reached the phone. Now a new request starts.
- **Fixed**: the outcome of a vault request reaches only the session that made it.

### 1.14.6 — 16 November 2026

- **Fixed**: on the [Dashboard](https://delminio.com/en/guide/dashboard), a session already at work when Delminio updated showed almost everything its answers had re-read as “startup”. Now the sources are counted again from the start of the conversation.

### 1.14.5 — 16 November 2026

- **New**: on the [Dashboard](https://delminio.com/en/guide/dashboard), under each session's tokens, what the model's answers have re-read is made of — startup, Delminio, work, model, person, CLI —, how big the context is now, who asked for the answers and the heaviest sources. Delminio reads only the numbers and the names of the tools, never the text of the conversation.
- **Improved**: the rule “The shape of a memory” has a new point, every section reads on its own; when an agent saves a memory with a section that can only be read whole, Delminio tells it and asks it to split it.
- **Improved**: an agent that asks for a memory with a question in words gets the section that answers it, with its lines and the list of the others, instead of the whole memory or a refusal.

### 1.14.4 — 16 November 2026

- **Improved**: a [memory review](https://delminio.com/en/guide/memory-review) that counts lines of code can leave out a folder further down too (“app -src/old”), with everything inside it.
- **Fixed**: the Privacy notice for people also covers the session usage that the [Dashboard](https://delminio.com/en/guide/dashboard) shows since 1.14.2: anyone who signs in sees it again.

## Week of 9 November 2026

On the Dashboard, **the tokens of every session** while it works. The team's skills reach every agent, files move between you and the agents from your phone too, and in English the commands become /opening and /closing.

### 1.14.3 — 15 November 2026

- **Improved**: on the [Dashboard](https://delminio.com/en/guide/dashboard) a session's tokens read in the order of a turn, first what the model reads and then what it writes: input, cache read, cache written, output.

### 1.14.2 — 15 November 2026

- **New**: on the [Dashboard](https://delminio.com/en/guide/dashboard), under each session at work, the tokens it has used so far, taken from its CLI (Claude Code, Codex and Qwen Code): the total and its parts, updating by themselves; below, the latest finished sessions. An agent can read them too, for the sessions in progress.
- **New**: in English the commands are `/opening` and `/closing` (with Codex, `opening` and `closing`, without the slash); `/start`, `/handoff` and the Italian ones keep working.
- **Fixed**: corrected versions of handoffs reached a member's computer even for sessions that member cannot read. Now that computer receives only the ones the member can open in [Git](https://delminio.com/en/guide/git): their own handoffs, the ones they inherit, and all of them for the admin.
- **Fixed**: if a corrected handoff is later changed in its commit, or removed, the earlier corrected version is no longer shown in its place.
- **Fixed**: on an Enterprise installation with several spaces, creating a person or giving them a role in a space is done only from the app, in [Spaces](https://delminio.com/en/guide/spaces), as in Access: an agent with the admin's token can no longer do it.

### 1.14.1 — 15 November 2026

- **Improved**: on the website, in English, also What Delminio is, A session, Your data, First steps and the FAQ.
- **Fixed**: an agent with a role that writes to the session that called it now wakes that session, even when it is idle.
- **Fixed**: on the [Dashboard](https://delminio.com/en/guide/dashboard) a member saw in the log the titles of other people's reserved and personal memories, and who had signed in. Now everyone sees only the titles of the memories they can open, and sign-ins are for the admin.
- **Fixed**: with two agents writing the same memory at the same moment, the copy in the repository and the search stay aligned with the latest version, and a memory just made reserved stays reserved.
- **Fixed**: a rebuild from the repository no longer sends to the bin a memory whose file cannot be read.
- **Fixed**: on your own installation, the machine token file can be read only by the owner of the memories folder.

### 1.14.0 — 15 November 2026

- **New**: a space's first start has ten tasks instead of seven. The new ones are the project's other folders, what needs a look now and then and, if you want, why the project exists. The map, the opening scripts and the security questions come back at every memory review. All ten, one by one: [First steps](https://delminio.com/en/guide/first-steps).
- **Improved**: the search in this guide shows more pages, at most two
  paragraphs per page, and the same goes for what agents find.
- **Improved**: in [Agents](https://delminio.com/en/guide/agents) a section says how your own Codex and
  Qwen Code settings apply; the [Spaces](https://delminio.com/en/guide/spaces) page says at the start that
  spaces keep clients and projects apart.
- **Improved**: the English guide names the screens and buttons as the
  English app shows them, and says the same things as the Italian guide.
- **Fixed**: on Codex and Qwen Code, Delminio's rules described some built-in skills as off when they are on.
- **Fixed**: a file just uploaded from [Files](https://delminio.com/en/guide/files) can no longer vanish
  if Delminio removes the expired ones at the same moment.
- **Fixed**: the notice that notifications are off takes you straight to the
  notifications card in Settings.
- **Fixed**: in your own Codex or Qwen Code settings, a key that overlaps Delminio's and is written in another form (for example `mcpServers` as a list) no longer cuts the agent off from Delminio: that part is ignored, and the agent says so at launch.
- **Fixed**: in English spaces, raising a memory's size limit now works.

### 1.13.0 — 14 November 2026

- **New**: the version number in Settings, and this page with what is new in
  each version.
- **Improved**: agents know this guide exists and read it before explaining how
  to do something in the app.
- **Fixed**: in Delminio Cloud the Dashboard no longer suggests asking for a new
  version. We update the Cloud ourselves.
- **Fixed**: with several active sessions, [Files](https://delminio.com/en/guide/files) asks which session to
  send a file to instead of picking one by itself.

### 1.12.0 — 14 November 2026

- **New**: [files](https://delminio.com/en/guide/files) between you and the agents, from the phone to the
  session and back.
- **New**: personal CLI settings, above the defaults and below those of a single
  agent ([Agents](https://delminio.com/en/guide/agents)).
- **New**: an update no longer changes the agents' defaults by itself. The changes appear among the news on the [Dashboard](https://delminio.com/en/guide/dashboard), with **Update** or **Keep the previous one**.

### 1.11.0 — 12 November 2026

- **New**: in the vault, the secrets you use often open with a single approval from your phone, for an hour, instead of one approval per command.
- **Improved**: “Change the key” renews every key of the vault.

### 1.10.0 — 9 November 2026

- **New**: the team's [skills](https://delminio.com/en/guide/skills) reach every agent in the space, and the
  ones a computer already has enter Delminio when it connects.

## Week of 2 November 2026

Delminio connects as a **plugin** of Claude Code, Codex and Qwen Code. With every message the agent receives the memories on the subject, and with several processes Delminio handles more sessions at once.

### 1.9.0 — 8 November 2026

- **New**: Delminio on several [processes](https://delminio.com/en/guide/processes), chosen in Settings.
- **Improved**: Delminio handles more agents at once, with several processes.

### 1.8.0 — 3 November 2026

- **New**: the connection installs as a plugin of Claude Code, Codex and Qwen
  Code, and updates itself.
- **New**: with every message the agent receives the memories on the subject
  you are talking about.

## Week of 26 October 2026

**Qwen Code**, the third CLI: agents can use models with no CLI of their own, including ones you run yourselves. Also new: the Git view with readable handoffs, memories and Backlog restored from your repository, and the vault for secrets, now in Enterprise.

### 1.7.0 — 29 October 2026

- **New**: the vault. The secrets agents ask for stay encrypted on
  the admin's device, and reach the agent only with their approval.

### 1.6.0 — 28 October 2026

- **New**: Qwen Code, the third CLI. With it, agents can use models that have no CLI of their own, including models you run yourselves.

### 1.5.0 — 26 October 2026

- **New**: the [Git](https://delminio.com/en/guide/git) view, with readable handoffs and the space's
  repositories.
- **New**: a Delminio installed from scratch on a memory repository that is
  already full restores memories and Backlog.

## Week of 19 October 2026

Delminio speaks **Italian and English**, in the app and in its messages to agents. Sign-in has its own page, and the admin invites colleagues.

### 1.4.0 — 22 October 2026

- **New**: [sign-in](https://delminio.com/en/guide/access) with Delminio's own page, and invitations from the
  admin.
- **New**: after an update, changes to the defaults are approved or rejected
  from a single list, on the Dashboard.

### 1.3.0 — 20 October 2026

- **New**: Delminio in Italian and English. The app and the messages to agents
  speak the space's language.

## Week of 12 October 2026

**Codex** next to Claude Code, on the same memories. And the guide inside the app, which agents read too, with semantic search.

### 1.2.0 — 16 October 2026

- **New**: Codex next to Claude Code, on the same memories.

### 1.1.0 — 15 October 2026

- **New**: the guide inside the app, which agents read too. Searching the guide
  is semantic, not just by words.

## Week of 5 October 2026

The **first version**: memories, Backlog, protected decisions and verified handoffs for Claude Code agents, on Delminio Cloud and on your own installation.

### 1.0.0 — 11 October 2026

- The first version: memories, Backlog, protected decisions and verified handoffs for Claude Code agents, on Delminio Cloud and on your own installation.

## How to read the version numbers

The number has three parts: the first changes when an update asks for an extra step from the person who installs it, the second when a new feature arrives, the third for fixes.
