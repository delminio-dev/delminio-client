# Collegare un progetto a Delminio — il testo per l'agente

_Sei l'agente — Claude Code, Codex, Qwen Code, OpenCode o Grok Build — a cui l'utente ha chiesto di collegare il
suo progetto a Delminio. Delminio è la memoria del progetto: dopo il collegamento,
chi si avvia in quella cartella trova le regole, le memorie e il lavoro lasciato da
chi c'era prima. Adesso tu Delminio non lo vedi ancora: questo testo ti porta
fino al punto in cui l'agente riparte con Delminio dentro. L'utente lo può
leggere prima di te, e niente di quello che fai sta altrove._

_⚠️ Questo testo si segue **parola per parola**. Se ti è arrivato riassunto
(uno strumento che legge le pagine web e ne restituisce un estratto), fermati:
scaricalo intero con `curl -fsSL __DELMINIO_URL__/aggancia.md` e riparti da lì._

## Le tre regole del giro

1. **Prima dici, poi fai.** Ogni comando lo mostri e dici in una riga cosa fa,
   prima di lanciarlo. Lanci solo i comandi scritti qui; se ne serve un altro
   (un pacchetto mancante, un permesso) lo proponi e aspetti il sì.
2. **Ciò che si fa nell'interfaccia lo fa l'utente.** Delminio è già aperto nel
   suo browser, in `__DELMINIO_URL__`, sulla carta «I primi passi»: tu gli dici
   cosa premere e aspetti che ti dica fatto. Non provare ad aprirla tu.
3. **Nessun segreto passa dalla chat.** Chiavi, token, password non si
   incollano qui: Delminio non te ne chiede nessuno (la chiave di deploy che mostra
   è pubblica: quella sì, punto 2). Se l'utente te ne incolla
   uno, digli di cambiarlo dopo: è finito nella conversazione.

Quando un passo fallisce: leggi il messaggio (gli script dicono il perché e
cosa fare), spiegalo all'utente in parole sue, sistemate insieme e rilancia. Si
rilancia senza danni: ciò che c'è già non si tocca.

⚠️ **Se sei Codex**: prima del punto 0 leggi l'ultima sezione, «Se sei Codex»: dice
cosa spiegare all'utente sulla sandbox e la prova da fare prima del collegamento.

⚠️ **Se l'utente è entrato con un invito**, in uno spazio che l'amministratore ha già
preparato: la carta «I primi passi» per lui non c'è, e la frase l'ha copiata dalla
vista Agenti («Collega un altro computer»). La licenza e la copia delle memorie non
lo riguardano: non nominarle, e nella mappa del punto 0 restano solo «Collega il
computer» e «Avvia l'agente». Fai i punti 1 e 1b, poi controlla che il clone sia
il repo dello spazio: chiedigli il percorso che gli ha dato l'amministratore (per
esempio `squadra/progetto`) e confrontalo con `git remote -v`.
L'indirizzo può essere diverso — un IP, un altro nome dello stesso server, un
alias in `~/.ssh/config` —, il percorso no: Delminio riconosce il repo da lì. Al
punto 3 niente `DELMINIO_STESSA_STORIA`: un repo nuovo lo aggiunge solo
l'amministratore, e se lo script lo rifiuta il clone è di un altro repo. Il codice
lo approva l'utente stesso, nell'app. Poi i punti 4 e 5.

## 0. La mappa, all'utente

Nel suo browser il riquadro «I primi passi» mostra le stesse tappe di questo
testo, con «sei qui» su quella di adesso: usate le stesse parole. Prima di toccare
niente, diglielo in poche righe:

1. **I tuoi agenti** — nel riquadro accende gli agenti con cui vuole lavorare:
   si creano solo quelli. Se ti ha avviato il comando «Prima installa» del riquadro,
   sono già accesi: non chiederlo. Se no, digli di farlo per primo, e di accendere
   anche quello della CLI che sei tu.
2. **La licenza** — solo su un Delminio installato da voi, dove il riquadro la mette per
   prima: la incolla lui lì. Su Delminio Cloud questa tappa non c'è: non nominarla.
3. **La copia delle memorie su git (consigliata)** — il repo dove Delminio tiene le memorie (punto 2).
   Non è obbligatoria: se non la vuole adesso, preme «Lo faccio dopo» e si va avanti.
4. **Collega il computer** — lanci il comando nella cartella del progetto, lui
   approva il codice nel browser (punto 3), poi scrivi i comandi degli agenti
   su questa macchina (punto 4).
5. **Avvia l'agente** — lui chiude questa sessione e riapre l'agente dal comando
   nuovo (punto 5). È l'ultima tappa e non si salta: solo lì il riquadro si spunta.

Prima delle tappe, i controlli: cosa serve e cosa c'è già (punti 1 e 1b), e per chi comincia da zero il git e il progetto (1c). Man mano,
digli a che tappa siete, coi numeri che legge nel riquadro. **Su quale progetto** lavorerà
con Delminio: se la cartella dove sei è già un clone git, chiedi solo «Sono in
`<la cartella>`: è questo il progetto?»; se è vuota, «Partiamo da zero, in questa
cartella?»; se no chiedigli in quale cartella di questo computer sta il progetto.

**Se un agente prima di te si è fermato a metà**, o il riquadro è già più avanti
della prima tappa, non ripartire dall'inizio e non fidarti solo del «sei qui»: le
tappe prima di «Collega il computer» le misura Delminio e valgono, ma «Collega il computer» risulta fatta
appena *un computer qualunque* è collegato. Fai i controlli del punto 1, poi
guarda questo computer:

    test -f <il progetto>/.claude/delminio.sh && echo collegato || echo da collegare

«da collegare»: il punto 3 si fa, anche se il riquadro mostra «Avvia l'agente».
«collegato»: si riparte dal punto 4. Di' all'utente da dove riprendete e perché.

## 1. Cosa serve

Controlla e riporta in una riga per voce:

    git --version && python3 -c 'import json, ssl' && curl --version | head -1
    command -v claude codex qwen opencode grok
    git config user.name && git config user.email
    git -C <il progetto> rev-parse --show-toplevel
    git -C <il progetto> remote -v

- `git`, `curl`, `python3`, e almeno una CLI: **Claude Code** (`claude`), **Codex**
  (`codex`), **Qwen Code** (`qwen`), **OpenCode** (`opencode`) o **Grok Build**
  (`grok`). Chi non ne aveva nessuna l'ha installata col comando «Prima installa» del riquadro dei primi passi,
  e la sua CLI di solito sei tu. Quella CLI sta nella cartella di Delminio, fuori dal
  PATH: `command -v` non la trova, ed è giusto così — non serve un collegamento né un
  PATH per lei, i comandi degli agenti del punto 4 la ritrovano da soli. Qwen Code
  Delminio lo installa anche dopo, dal suo agente nella vista Agenti. Linux o macOS; su Windows questa CLI deve
  girare in WSL, con il clone nella home e non in `/mnt/c`.
- git e python3 si provano **facendoli girare**, non con `command -v`: su un Mac
  senza gli strumenti da riga di comando di Apple `/usr/bin/git` e `/usr/bin/python3`
  ci sono, ma lanciati aprono una finestra d'installazione e cadono. Se succede,
  l'utente preme «Installa» in quella finestra (circa 1 GB) o lancia
  `xcode-select --install`, e si riprova a installazione finita.
- **git sa chi è** (`user.name`, `user.email`): se no, glielo fai impostare.
- **Il progetto è un clone git.** Senza un remoto si va avanti lo stesso — la
  consegna e il merge resteranno su questa macchina — e glielo dici.

## 1b. Cosa c'è già, prima di toccare

Chi arriva spesso ha già della roba sua: istruzioni scritte per l'agente,
memorie di un altro strumento, server MCP, comandi e ganci suoi, file di note
che l'agente si rileggeva. Il collegamento non deve rompere niente di questo.
Prima di lanciarlo, guarda e diglielo:

    ls -la <il progetto> <il progetto>/.claude <il progetto>/.codex <il progetto>/.qwen <il progetto>/.grok
    ls -la "${CLAUDE_CONFIG_DIR:-$HOME/.claude}" ~/.codex ~/.qwen ~/.grok
    git -C <il progetto> status --short --ignored

Cerca soprattutto:
- le istruzioni per gli agenti: `CLAUDE.md`, `AGENTS.md`, `QWEN.md`, `GEMINI.md`,
  le regole di Cursor, Copilot, Windsurf o Cline;
- le memorie di un altro strumento (`memory-bank/`, `.serena/`, le note di Claude Code);
- i server MCP, i ganci, i comandi e gli agenti suoi, in `.claude/`, `.codex/`, `.qwen/`,
  `.grok/` e nelle stesse cartelle della sua cartella personale (per Claude Code
  `$CLAUDE_CONFIG_DIR`, se l'ha spostata: lì stanno le sue impostazioni e
  il suo `.claude.json`);
- **i file di note o di contesto con un nome qualsiasi** — un `NOTE.md`, un
  `CONTESTO.md`, una cartella di appunti per l'agente —: il collegamento non li
  conosce, li riconosci solo tu leggendone l'inizio.

Poi diglielo in poche righe, coi nomi veri:
- cosa hai trovato, e solo quello: se non c'è niente, «Niente da importare, il progetto è
  pulito», senza l'elenco di ciò che hai cercato;
- cosa farà il collegamento: **prima una copia di sicurezza fuori dal repo**,
  nella sua cartella personale (`~/.local/share/delminio/backup/`), di tutto ciò
  che tocca e di tutte le istruzioni, le memorie e le impostazioni che vede, ogni
  file confrontato con l'originale; poi installa Delminio come **plugin della
  CLI** (i ganci, `/apertura` e `/chiusura`, il server della memoria): su Claude
  Code acceso solo in questo progetto, su Codex e Qwen Code nella cartella che
  Delminio tiene per ogni suo agente, mai in `~/.codex` o `~/.qwen`; su Grok Build in
  `.grok/plugins/delminio` del progetto, mai in `~/.grok`; i ganci suoi
  restano dove sono; un suo `/apertura` o `/chiusura` del progetto va nella copia
  e torna quando si stacca; non elimina niente di suo;
- quali dei file di note che hai trovato metteresti anche tu nella copia.

Aspetta il suo sì, e chiedigli quali file aggiungere alla copia. Non aprire e non
mostrare in chat file di credenziali (`.env`, chiavi, il login delle CLI): la
copia non li prende e il collegamento non li tocca.

## 1c. Il git e il progetto — per chi comincia da zero

Se il progetto è già un clone con un remoto (punto 1) e l'utente usa da sé il suo
git host, salta al punto 2.

**Se la cartella è vuota o quasi**, chi hai davanti forse non sa cosa siano git o un
repository, e per cominciare non gli serve saperlo. Non chiedergli un account: dentro la
cartella prepari tu `git init`, un `README.md` con una riga e il primo commit, e glielo
dici in una riga: «ho preparato la cartella, così il lavoro si può sempre riportare
indietro». La copia online si può fare quando vuole: al punto 2 basta «Lo faccio dopo».
Vai oltre solo se è lui a parlare di GitHub o del suo git.

Per gli altri, fate questi passi insieme. A ogni passo chiedigli se lo sa già fare: quello
che sa, lo salti.

**Dove sta il codice.** Chiedigli se ha un account su un git host (GitHub,
GitLab, il git della sua azienda).
- **Non ce l'ha**: proponi **GitHub** — gratis, coi repo privati, raggiungibile
  da Delminio Cloud. L'account lo crea lui nel browser, su
  `https://github.com/signup`; tu aspetti che ti dica fatto.
- **Ha GitHub**: avanti con `gh`, qui sotto.
- **Ha un altro git** (GitLab, un Forgejo, quello dell'azienda — su un Delminio
  installato da un'azienda chiedilo prima di proporre GitHub): niente `gh`. La
  chiave SSH la fate insieme (`ssh-keygen -t ed25519`, poi il contenuto di
  `~/.ssh/id_ed25519.pub` lo mette lui nelle chiavi SSH **del suo profilo**), e i
  repo li crea lui nell'interfaccia del suo git: tu gli dici dove premere.

**`gh`, il comando di GitHub.** Prova `gh --version`. Se manca:
- Ubuntu e WSL: `sudo apt install gh` (chiede la password di Linux);
- macOS con Homebrew: `brew install gh`; senza, l'archivio per macOS di
  `https://github.com/cli/cli/releases/latest`, scompattato con `gh` in `~/.local/bin`.

Poi l'accesso, che fa lui nel browser:

    gh auth login --hostname github.com --git-protocol ssh --web

Alla domanda sulla chiave SSH risponde sì: `gh` la crea e la mette nel suo
account. Controlla con `gh auth status` e `ssh -T git@github.com`: risponde col
suo nome (la prima volta chiede se fidarsi di github.com: sì).

**Il progetto.** Chiedigli dov'è il suo lavoro. I progetti stanno in una
cartella sua, per esempio `~/progetti` — su Windows dentro Ubuntu, mai in `/mnt/c`:
- **è già su GitHub o sul suo git**: `git clone <l'indirizzo SSH> ~/progetti/<nome>`;
- **è solo sul suo computer**: copia la cartella in `~/progetti/<nome>` (i file
  di Windows stanno sotto `/mnt/c/Users/…`); dentro, `git init`, `git add -A`,
  `git commit -m "Il progetto com'era"`, poi `gh repo create <nome> --private
  --source . --push`;
- **non c'è ancora**: `mkdir -p ~/progetti/<nome>`, dentro `git init`, un
  `README.md` con una riga, il primo commit, poi `gh repo create <nome> --private
  --source . --push`.

Da qui «il progetto» è quella cartella: `git -C <il progetto> remote -v` deve
dare l'indirizzo del repo.

## 2. Il repo delle memorie

Delminio tiene una copia in chiaro di tutte le memorie in **un repository
dell'utente**, che è suo. È consigliata, non obbligatoria: chiedigli se la vuole
adesso. Se nella carta «I primi passi» il passo «La copia delle memorie su git» ha
già la spunta ✅, o lui ha scelto «Lo faccio dopo», salta al punto 3.

**Con GitHub e `gh`** (punto 1c) il repo delle memorie lo crei tu, vuoto:

    gh repo create <nome>-memorie --private

L'indirizzo SSH è `git@github.com:<utente>/<nome>-memorie.git` (l'utente lo dà
`gh api user -q .login`): diglielo, lo incolla nel passo «La copia delle
memorie su git» e salva. Delminio gli mostra una chiave: è la chiave **pubblica** di
deploy, non un segreto, e te la può incollare qui. La aggiungi tu, con la scrittura:

    printf '%s\n' '<la chiave>' > /tmp/delminio-deploy.pub
    gh repo deploy-key add /tmp/delminio-deploy.pub --allow-write --title Delminio -R <utente>/<nome>-memorie

Poi lui preme **«Fatto, controlla»** (punto 4 qui sotto). Senza `gh`, i passi
qui sotto li fa lui nell'interfaccia del suo git.

1. Sul suo git host (GitHub, GitLab, Codeberg, un Forgejo raggiungibile da
   internet) l'utente crea un repository **privato e vuoto**: niente README,
   niente licenza, niente .gitignore. ⚠️ GitLab propone il README **già
   spuntato**: va lasciato vuoto. Il primo invio lo fa Delminio, e un repo che
   ha già un commit lo rifiuta.
2. Nel passo «La copia delle memorie su git» incolla l'indirizzo **SSH** del repo
   (`git@github.com:nome/memorie.git`) e salva. Delminio gli mostra una
   **chiave**: è la chiave di deploy di Delminio, vale per quel solo repo.
3. La aggiunge al repo, **col permesso di scrittura**:
   - GitHub: repo → Settings → Deploy keys → Add deploy key, spunta «Allow write access»;
   - GitLab: repo → Settings → Repository → Deploy keys → Add new key, spunta
     «Grant write permissions to this key». Se GitLab risponde che la chiave
     c'è già («Fingerprint has already been taken»), è nella scheda delle
     chiavi «Privately accessible»: lì **Enable**, poi la modifica e spunta la
     scrittura;
   - Forgejo e Codeberg: repo → Impostazioni → Chiavi di deploy → Aggiungi, con la scrittura.

   ⚠️ Non nel suo profilo (le «SSH Keys» dell'account): quella è un'altra cosa,
   ed è il posto dove il banner del git host lo porta.
4. Preme **«Fatto, controlla»**. Se Delminio dice un motivo, leggetelo
   insieme: il repo non vuoto, la chiave senza scrittura, l'indirizzo sbagliato
   (si corregge con **«Cambia indirizzo»**, anche dopo, da Impostazioni → Il
   progetto → Le memorie su git).

**Senza Claude Code (solo Codex o Qwen Code), il PC non deve leggere quel repo.**
Delminio continua a pubblicare le memorie con la sua chiave di deploy; Codex e
Qwen Code leggono l'indice e le memorie dal tool Delminio, senza un clone locale e senza una seconda chiave Git.
Salta la verifica qui sotto: non chiedere all'utente altre credenziali.

**Con Claude Code**, la copia locale serve all'indice automatico della CLI.
Si clona con le credenziali git dell'utente, distinte dalla chiave di Delminio.
Anche senza, si può proseguire: l'agente prende l'indice dal tool Delminio.
Per avere anche la copia locale, prova:

    git ls-remote <l'indirizzo SSH del repo>

Se risponde con un errore di permessi, l'utente non ha una chiave SSH sua su
questo computer, o non l'ha nel suo account del git host: aiutalo a farla
(`ssh-keygen -t ed25519`, poi la pubblica nelle «SSH Keys» del **suo
profilo** — questa sì) o ad accedere con la CLI del suo git host (`gh auth
login`, `glab auth login`). Se non si riesce subito si va avanti: il collegamento lo dice, e l'agente si avvia senza l'indice finché non si sistema.

## 3. Il collegamento — tappa «Collega il computer»

Dentro la cartella del progetto (se sei partito fuori, come quando ti ha
installato Delminio: `cd <il progetto>` prima, nello stesso comando):

    bash <(curl -fsS __DELMINIO_URL__/aggancia.sh)

Se al punto 1b l'utente ha scelto dei file da aggiungere alla copia, li passi
davanti, separati da due punti e coi percorsi dal progetto:

    DELMINIO_COPIA_ANCHE="NOTE.md:docs/appunti" bash <(curl -fsS __DELMINIO_URL__/aggancia.sh)

**Con Codex**: la prova della sandbox (sezione «Se sei Codex») va fatta prima di
questo comando. **Usa un terminale interattivo**: `exec_command` con `tty=true`.
Dopo l'approvazione nel browser lo script può chiedere se il repo
è lo stesso progetto di quelli già collegati, o una conferma sulle impostazioni
di prima. Senza terminale si fermerebbe dopo aver già creato la chiave.
Riporta la domanda all'utente e aspetta la sua risposta prima di rispondere.

**Il comando aspetta l'approvazione fino a 10 minuti.** Se la tua CLI ferma un
comando dopo un tempo — Claude Code e Qwen Code di serie dopo 2 minuti — lancialo
col tempo massimo, 10 minuti (`timeout` 600000), o in background con l'uscita in un
file che rileggi. Fermato a metà, il codice che mostrava non vale più: si rilancia, e
l'utente approva quello nuovo.

**Prima di lanciarlo, una domanda all'utente** (con ogni CLI) — ⚠️ solo se nel riquadro
«Collega il computer» ha già il suo ✅, o il riquadro non c'è più: in uno spazio appena
aperto non c'è nessun altro repo, e non si chiede. Nel suo Delminio ci
sono già altri repo collegati? Li vede nell'app, nella vista Git. Se ci sono e
questo è **lo stesso progetto** (lo stesso lavoro, la stessa squadra), lancia con
la risposta già data, così lo script non si ferma dopo l'approvazione e non serve
approvare due volte:

    DELMINIO_STESSA_STORIA=si bash <(curl -fsS __DELMINIO_URL__/aggancia.sh)

Se è **un altro progetto**, non lanciare niente: va in un altro spazio (nell'app,
«Spazi»), e si collega lì. Se non lo sa, lancia il comando normale: se lo script
lo chiede, riporti la domanda all'utente e rilanci con la sua risposta.

⚠️ Così, da un file: mai `curl … | bash`, che si mangia il resto dello script
e finisce muto.

Lo script stampa un **indirizzo da aprire**: dallo all'utente, che lo apre nel
browser dove è già dentro Delminio e preme **Approva**. Poi aspetti: lo script
riceve il permesso da solo e va avanti. Alla fine stampa cosa ha fatto e gli
avvisi: riportali all'utente in parole sue, uno per riga — e dov'è la copia di
sicurezza: il `LEGGIMI.md` lì dentro dice cosa contiene, e cosa non ha copiato e
perché.

⛔ **Il lavoro non finisce qui**: il computer è collegato, ma nessun agente con
Delminio è ancora partito, e il riquadro dei primi passi resta aperto sull'ultima
tappa, «Avvia l'agente». I punti 4 e 5 si fanno sempre, anche se l'utente ha fretta:
senza, resta con un riquadro che non va via e non sa perché.

## 4. Il comando dell'agente — ancora «Collega il computer»

Delminio ha nel suo registro gli agenti che l'utente ha acceso nella tappa «I tuoi
agenti», tutti con le regole di Delminio in cima: per esempio `opus5.5` su Claude
Code, `sol6.1` su Codex, `zen` su OpenCode coi modelli gratuiti (l'elenco intero è la
vista Agenti). Chiedi il sì all'utente, poi:

    delminio eseguibili

`delminio` è il comando che il collegamento ha appena messo accanto a quelli degli
agenti (in `~/.local/bin`): funziona da qualunque cartella del progetto, ed è il nome
con cui da qui in avanti si scrivono i comandi di Delminio. Se il terminale non lo
trova, quella cartella non è nel PATH: aiutalo ad aggiungerla al profilo della sua
shell, e intanto lancia `~/.local/bin/delminio eseguibili`.

Scrive su questa macchina il comando di ogni agente la cui CLI c'è; quella che
non c'è non la scarica. Se dice che la cartella dei comandi non è nel PATH,
aiutalo ad aggiungerla. Poi chiedigli quale vuole usare fra quelli scritti.

Se fra gli agenti accesi non ce n'è uno della CLI che sei tu, `delminio eseguibili`
non ne scrive per lei. Chi amministra lo spazio (nel Cloud, da solo, è spesso l'utente
stesso) lo aggiunge nella vista Agenti → **«Aggiungi agente»**: lì accende il modello,
sceglie il ruolo e il nome, per OpenCode anche i gratuiti, per Qwen Code il modello
del fornitore. Con questa sessione aperta il comando arriva da solo in pochi secondi:
la vista dice «Pronto su …». Se non arriva, rilanci `delminio eseguibili`. Con Qwen Code la chiave del fornitore sta nell'ambiente della
persona, mai in chat.

## 5. Ripartire con Delminio — tappa «Avvia l'agente»

**Se sei Grok Build** è più corto: Delminio sta già nel progetto, e l'utente continua a usare il
suo `grok`. Digli di chiudere questa sessione, riaprire `grok` nella cartella del progetto,
rispondere di sì quando chiede se si fida della cartella, e scrivere **`/apertura`**. Il punto 4 non gli
serve, a meno che voglia un agente col modello e il ruolo scelti nella vista Agenti. Se il collegamento
ha detto che c'è già un `.grok/config.toml` del progetto, ripetigli i passi che ha stampato: lì il
plugin lo accende lui, una volta. Per tutte le altre CLI:

Tu ti sei avviato prima del collegamento: Delminio non lo vedi, e non lo vedrai in
questa sessione. Di' all'utente:

1. di chiudere questa sessione;
2. di aprire un terminale nella cartella del progetto e lanciare il comando del
   modello che ha scelto (per esempio `sol6.1` o `opus5.5`: i nomi li ha
   stampati il punto 4). Se è `zen`, digli perché si chiama così: è il nome dei modelli
   gratuiti di OpenCode, e in questo progetto si usa al posto di `opencode`;
3. **con Codex**: al primo avvio risponde sì a «Trust this folder?», e poi con
   `/hooks` dà la fiducia ai ganci del plugin di Delminio («Trust all»).
   Gli aggiornamenti si applicano automaticamente e non chiedono di ridare la
   fiducia ai ganci invariati. Se Codex segnala ganci nuovi o modificati,
   rivedete solo quelli. Senza fiducia, quei ganci non partono;
4. di scrivere **`/apertura`** (con Claude Code e Qwen Code) o **`apertura`** (con
   Codex, senza la barra).

Da lì l'agente nuovo si avvia con Delminio, e il resto glielo spiega lui. L'ultima tappa dei primi passi, «Avvia l'agente», si spunta da sola appena si avvia.

## Se sei Codex

⚠️ **Se sei Codex**: spiega prima, in poche righe, che la sandbox limita file e
rete dei comandi, mentre le conferme decidono quando chiedi il permesso. Non
dedurre la modalità attiva dai default: `/permissions` la mostra e permette
all'utente di sceglierla, incluso accesso completo. Senza sandbox non significa
senza conferme; non proporre `--yolo` come scorciatoia e non cambiare tu le
protezioni. Una scelta personale non cambia la riga condivisa nella vista Agenti.
Per un comando necessario fuori dai limiti, chiedi l'approvazione di quel comando.

**Codex su Linux, prima del collegamento**: prova il meccanismo, non soltanto la
presenza di un pacchetto: `codex sandbox -c 'sandbox_mode="read-only"' -- true`.
Se cade prima di eseguire `true`, è l'ambiente della sandbox che non parte,
non un divieto sul lavoro chiesto. Su Ubuntu serve `bubblewrap`; su Ubuntu
24.04 possono servire anche il profilo AppArmor del pacchetto `apparmor-profiles`
e `apparmor-utils`. Proponi la cura, aspetta il sì, e riprova lo stesso comando.
Non disabilitare la restrizione degli user namespace per tutta la macchina.
Le istruzioni per l'utente, se quel profilo manca, sono:

    sudo apt install bubblewrap apparmor-profiles apparmor-utils
    sudo install -m 0644 /usr/share/apparmor/extra-profiles/bwrap-userns-restrict /etc/apparmor.d/
    sudo apparmor_parser -r /etc/apparmor.d/bwrap-userns-restrict

I comandi `sudo` cambiano il sistema: non eseguirli per abitudine né fuori dal
sì dato per questa cura. Dall'eseguibile Delminio la prova si fa a ogni lancio,
non a ogni gancio: anche dopo un verde possono cambiare le protezioni di sistema.
