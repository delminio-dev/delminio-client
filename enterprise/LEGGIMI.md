# Delminio — installare, aggiornare, disinstallare

Delminio gira sul tuo server in un container: le memorie restano tue, in un
database e in una cartella di file di testo sotto git. Prima di tutto leggi
`LICENZA.md` e `INFORMATIVA.md`.

## Cosa serve

Per partire servono:

- **Una macchina Linux** — un PC, un server o una VM, in casa o in ufficio —
  con Docker e il plugin `docker compose`, `git`, `curl`, `python3`. Delminio
  gira qui. Delminio non si espone su internet: da fuori ci si entra con la VPN
  della propria rete.
- **Gli agenti, sul PC di chi lavora**: Linux, macOS o Windows con WSL, con
  `git`, `curl` e `python3`. Le memorie le salva Delminio nel loro repo: un
  agente non ha bisogno del suo disco, solo di raggiungerlo.
- **Claude Code, Codex, Qwen Code, OpenCode o Grok Build**: la CLI `claude` col tuo account (o
  la scheda Code dell'app desktop, che è lo stesso motore e legge gli stessi file), la CLI
  `codex` col tuo account ChatGPT, Qwen Code col modello che scegli, OpenCode (la versione 2)
  coi suoi modelli gratuiti o con la chiave di un fornitore, la CLI `grok` col tuo account. Anche insieme nella stessa squadra: le memorie sono le stesse.
- **Un repo vuoto per le memorie** su un git host — GitHub, Forgejo o Gitea —
  su cui puoi pushare: è la copia delle memorie fuori da questa macchina (quello
  di un Delminio di prima va bene pieno: Delminio se lo riprende). Le
  credenziali di git (una chiave SSH, o un token) già su questa macchina, e
  `git config user.name` / `user.email` impostati.

**Da Windows**: dentro **WSL** (Ubuntu), come su un Linux. Windows senza WSL
non è supportato: il client di Delminio è fatto di script bash. Tieni il clone del
progetto nella home di WSL, non in `/mnt/c`: lì git e gli script vanno lenti,
e i permessi del token si reggono solo con l'opzione `metadata`.

**Una macchina condivisa in SSH** (l'app desktop o la CLI collegate a una
macchina Linux della rete) resta possibile, ed è una scelta: ogni agente pesa
qualche centinaio di MB più il lavoro che lancia, moltiplicato per gli agenti
di tutti — e ognuno ci entra **col suo utente Linux**, mai con uno in comune.

**Consigliato: `tmux`** per chi lavora con la CLI in SSH (anche dal telefono):
la sessione dell'agente sopravvive a una connessione che cade, e ci si
rientra dove si era.

**Più persone**: una persona = l'utente della sua macchina = un account di
Delminio = il suo token, generato in **Impostazioni → Sicurezza** (`~/.config/delminio/`,
600). È tutto il riconoscimento: due persone sullo stesso utente Linux sono una
persona sola per Delminio, e le loro memorie personali si mescolano. Chi lavora da
più dispositivi ha **un token per dispositivo**, con la sua etichetta: perso il
portatile, l'amministratore revoca quello. Ognuno ha il suo clone del progetto e le sue
credenziali di git. Le memorie le committa e
le pusha Delminio alla chiusura di ogni sessione, o poco dopo ogni scrittura se
la consegna verificata è spenta (Impostazioni → Il progetto → Questo spazio → «Le memorie su git»): nessun agente tocca la loro cartella, quindi ognuno può avere il suo
account Linux, o lavorare da un'altra macchina della rete che raggiunge Delminio.
⚠️ Chi è nel gruppo `docker` della macchina di Delminio è di fatto root lì e
legge il `.env` col segreto. Chi ha bisogno di container per il suo lavoro usa
**docker rootless**: un docker suo, che gira col suo utente, senza toccare
quello di sistema né Delminio. Anche **Delminio stesso** si installa con un docker
rootless: l'installatore se ne accorge e la fa girare come il tuo utente.
⚠️ Su Ubuntu 24.04 il pacchetto `docker.io` non porta gli script del rootless
(`dockerd-rootless-setuptool.sh`): servono i `docker-ce-rootless-extras` del
repository di Docker.

E questo serve per lavorare bene, ma senza si parte lo stesso, e il collegamento dice cosa manca:

- **il progetto su un git host su cui pushi** (clonato da lì, o un tuo fork):
  senza, la consegna e il merge restano su questa macchina;
- **l'embedder**, che trasforma i testi in vettori per la ricerca per senso: il kit
  porta `bge-m3` su questa macchina (il servizio `embedder` del compose, acceso di
  serie), e il testo delle memorie non esce. È quello che consigliamo: nelle nostre
  prove di ricerca è risultato il primo, la ricerca nella guida è pronta da subito,
  e gira anche solo su processore, con circa 1,6 GB di RAM e 1,2 GB di disco per il
  modello. Uno vostro (una GPU, Ollama, un servizio della vostra rete) si sceglie in
  Impostazioni → Il progetto → Memorie → L'embedder, rimuovendo `embedder` da `COMPOSE_PROFILES` nel
  `.env`. Un servizio fuori, come `bge-m3` su Cloudflare Workers AI, solo se
  scegliete di far uscire il testo. L'immagine del servizio viene da
  `ghcr.io/ggml-org/llama.cpp`; se la vostra rete non la raggiunge, rispecchiatela nel
  vostro registro e scrivetela in `DELMINIO_EMBEDDER_IMMAGINE`. Senza embedder si parte lo stesso, e le memorie
  si cercano per parole, senza la ricerca semantica.

## Un'installazione, più spazi

Un'installazione tiene uno o più spazi, quanti ne permette la licenza. Ogni
spazio ha i suoi repo, le sue memorie, il suo Backlog e le sue persone, e
nessuno legge quelli di un altro. Un repo è di uno spazio solo: un lavoro che
non c'entra va in uno spazio nuovo (**Impostazioni → Spazi**). I posti della licenza si
contano per persona, su tutti gli spazi. Il collegamento di un repo nuovo, se lo
spazio ne tiene già altri, chiede se è lo stesso progetto.

## Le funzioni, e cosa è vostro

Delminio parte con una base di funzioni. In Impostazioni → Il progetto → **Funzioni** l'amministratore spegne ciò che al
progetto non serve — la consegna verificata, più agenti insieme, la revisione
della memoria, le decisioni protette, il Backlog: spenta, una funzione tace, e la sua regola non arriva più
agli agenti.

Le memorie che Delminio porta sono di due specie. Le **regole di Delminio**
descrivono una funzione: non si modificano, e ogni versione nuova le
aggiorna. Ciò che vale solo per voi va nella loro **aggiunta** («<titolo> — da
noi»), che gli agenti ricevono subito dopo la regola. Le memorie **predefinite** — la mappa, il perché del progetto, quando si spezza il codice, le trappole del modello — sono vostre dal
primo giorno: si cambiano e si cancellano, e Delminio non le tocca più.

## Installare

Apri la CLI che usi (Claude Code, Codex, Qwen Code, OpenCode o Grok Build) in una cartella qualunque e scrivile: «installa Delminio: leggi
con curl https://app.delminio.com/installa.md e seguilo». È il testo
d'installazione della versione in vigore, lo stesso `INSTALLA.md` che trovi qui: lo
puoi leggere prima di lui. L'agente ti guida: spiega ogni passo prima di farlo, prende
l'immagine e ne estrae questo kit d'installazione, ti chiede ciò che decidi tu (la licenza la
accetti tu, la password la scrivi solo nell'interfaccia), lancia
l'installatore e alla fine verifica che tutto risponda.

Delminio si scarica dal nostro **registro**, `registry.delminio.com`, con
l'utente e la password che vi abbiamo dato. Chi preferisce a mano entra una
volta (`docker login registry.delminio.com`), scarica l'immagine e ne verifica la
firma con la chiave del proprio contratto (`INSTALLA.md` § Prendere Delminio) —
e, se la vostra azienda la vuole, anche con cosign, che porta l'elenco dei componenti
(SBOM) e la provenienza —, poi, in una cartella fuori da ogni repo:

    docker run --rm registry.delminio.com/delminio:latest kit | tar -x
    bash installa.sh

L'installatore ti chiede di accettare la licenza, controlla l'immagine, scrive il
`.env` (versione, un segreto nuovo, il tuo utente), clona in `memoria/` il
repo delle memorie (ti chiede l'indirizzo, o passalo in
`DELMINIO_MEMORIA_REMOTO`) e prova che ci puoi pushare, crea `progetto/` e avvia
Delminio. Alla fine ti dà l'indirizzo e il
codice del primo accesso. Dall'interfaccia web, il **Cruscotto** ti guida coi **primi passi**:
1. **La licenza**: incolla quella che hai ricevuto;
2. **La copia delle memorie**: la chiave con cui Delminio pubblica le memorie
   nel loro repo;
3. **Collega il tuo repo**: il comando da lanciare dentro il clone del tuo
   repo. Controlla che git sappia chi sei, che tu possa pushare, e che
   l'embedder risponda.

   Se il progetto aveva già roba tua — le note che la CLI si era scritta, le
   istruzioni per la tua CLI, quale che sia (`CLAUDE.md`, `AGENTS.md`,
   `QWEN.md`), le impostazioni e i comandi `/apertura` e `/chiusura` —, prima di
   toccare qualunque cosa il collegamento ne fa una copia di sicurezza fuori dal
   repo, in `~/.local/share/delminio/backup/`, e l'agente la ripassa
   con te alla prima sessione: le note diventano memorie col tuo sì, e i
   `CLAUDE.md` li tieni o li passi a Delminio. Se la tua CLI teneva le note in una
   cartella scelta da te, il collegamento si ferma e te lo chiede.
   Gli altri tuoi comandi, agenti e il `.claude/settings.json` non li tocca, e
   quindi non li copia.
   Tornare com'era, da un tuo terminale: `delminio stacca`.

E in **Impostazioni → Il progetto → Memorie → L'embedder** premi Prova: deve rispondere il `bge-m3` del kit, o quello che hai scelto tu.

Nomi, porta e cartelle stanno nel `.env`: cambiali prima del primo avvio se si
scontrano con i tuoi.

Delminio sa rispondere anche in **HTTPS**, su una seconda porta
(`DELMINIO_HTTPS_PORTA`, di solito 8402), col certificato che si fa da sé: serve
per installarlo sul telefono come un'app. La accende l'amministratore da
Impostazioni → Il progetto → Installazione → «L'app sul telefono», dove si scarica il certificato e si legge
come installarla. `DELMINIO_HTTPS_NOMI=no` la spegne per sempre.

## Come si lavora

**Si apre.** Lancia il tuo agente dentro il repo collegato (o una sua sottocartella:
dalla cartella sopra, quella con tutti i tuoi repo, Delminio non arriva) e scrivi `/apertura`:
parte l'apertura del tuo ruolo (la scrivi tu in **Ruoli**).
Con **Codex** si parte dall'agente che l'amministratore ha creato nella vista **Agenti**
(CLI Codex): al primo avvio Codex chiede se fidarsi della cartella e, con `/hooks`, dei
controlli di Delminio — rispondi sì a tutti e due, o parte senza memoria. Codex non ha
i comandi `/apertura` e `/chiusura`: scrivi **`apertura`** (o **`chiusura`**) da sola,
come unico messaggio.
L'agente legge le regole, l'ultima consegna (quella di chi c'era prima) e
il Backlog, ti dice in poche righe da dove si riparte e aspetta: il lavoro
del giorno lo dici tu.

**Si lavora.** Il ritmo è tuo, le scelte tecniche sono sue. Le memorie le
scrive col tool `delminio`, mai come file (un controllo lo blocca), e una memoria nuova si crea solo col tuo sì. Il lavoro che resta per un altro giorno va nel
**Backlog**: un'attività, o un controllo a data se va guardato in un giorno preciso. Lo apre solo
con le tue parole, così il registro non si riempie di «domani».

**Si chiude.** Quando vuoi tu — lui non te lo propone — scrivi `/chiusura`,
e dopo il comando ciò che vuoi ancora. L'agente committa e pusha il lavoro,
ti dice dov'è e ti fa una domanda sola; alla tua risposta scrive la consegna, che Delminio verifica: se manca qualcosa lo rifiuta col perché, se
regge committa e pusha le memorie e ci aggiunge il loro hash. È quello che leggerà chi apre domani.

**Più sessioni insieme** sullo stesso PC: ognuna nel suo worktree, si parlano
sul canale di Delminio; l'apertura dice a ognuna chi c'è e cosa tocca.

**Dalla UI**: il **Cruscotto** (cosa aspetta te, chi lavora adesso, la salute
della memoria), **Memorie** (leggere, cercare, rivedere), **Backlog** (attività,
controlli a data e le decisioni che aspettano te come amministratore), **Git**
(la consegna di ogni sessione, e i repo dello spazio), **Agenti** (i comandi, i
modelli e le versioni della CLI, macchina per macchina), **Ruoli** (chi è un
agente quando si avvia), **Utilizzo** (cosa chiedono gli agenti, e cosa non
trovano), **Impostazioni** (dall'ingranaggio: il vostro
account, il piano e la licenza, le persone e gli inviti, le funzioni, l'embedder).

## Aggiornare

Chiedilo a un agente («aggiorna Delminio»): il giro è in `INSTALLA.md` §
Aggiornare. A mano, scarica e verifica l'ultima versione come per la prima
installazione, poi dalla cartella dove hai installato:

    docker run --rm registry.delminio.com/delminio:latest kit | tar -x
    bash installa.sh

Il `.env`, `memoria/` e il database restano dove sono: l'installatore riconosce
la versione nuova, la scarica se manca e riavvia Delminio, che fa una copia del proprio
database prima di cambiarne la struttura. Le regole di Delminio si riallineano da sole
alla versione nuova — le vostre aggiunte («… — da noi») restano come sono, e le
memorie predefinite sono vostre e non si toccano — e l'installatore le committa nel repo delle
memorie.
**Aggiorna a sessioni chiuse**: un agente al lavoro avrebbe file a metà. I progetti collegati si aggiornano da soli: alla prima apertura dopo l'aggiornamento il client vede la versione nuova e si ricollega, col suo token.

**Andarsene**: su ogni macchina, dentro il repo e da un tuo terminale, `delminio stacca` — ti lascia le tue memorie personali accanto
alla copia di sicurezza, in `~/.local/share/delminio/backup/`, revoca il token e rimette la CLI com'era (va fatto con
Delminio acceso). Poi, dalla cartella d'installazione, `bash installa.sh via`: ferma
Delminio, lascia una copia del database accanto al `.env`, e non cancella niente. Le
memorie del progetto sono già vostre, nel repo delle memorie.

**Tornare indietro**: se la versione nuova vi dà un problema, dalla stessa
cartella e col kit di adesso, `bash installa.sh indietro` rimette l'immagine di
prima e il database dello spazio principale com'era prima dell'aggiornamento
(quello di adesso resta fra le copie). I database degli altri spazi non vengono
ripristinati da questo comando. Ciò che avete scritto nel frattempo non è in quel database: i `.md`
restano in `memoria/`, da risalvare se servono. `bash installa.sh` riaggiorna.

## Disinstallare

    docker compose down

ferma Delminio e lascia tutto il resto. `memoria/` contiene ogni memoria come file
di testo: è tua anche senza Delminio. Per cancellare anche il database:
`docker compose down -v` (non si torna indietro).
