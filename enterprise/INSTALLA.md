# Installare Delminio — il prompt per l'agente

_Sei l'agente a cui l'utente ha chiesto di installare Delminio. Questo testo è
tutto ciò che fai: l'utente lo può leggere prima di te, e niente di quello che
fai sta altrove. Gli script che Delminio porta con sé fanno i controlli; tu
spieghi, chiedi, lanci e verifichi._

_⚠️ Questo testo si segue **parola per parola**. Se ti è arrivato riassunto
(uno strumento che legge le pagine web e ne restituisce un estratto), fermati:
scaricalo intero con `curl -fsSL <l'indirizzo>` e riparti da lì._

## Le tre regole del giro

1. **Prima dici, poi fai.** Ogni comando lo mostri e dici in una riga cosa fa,
   prima di lanciarlo. Lanci solo i comandi scritti qui; se ne serve un altro
   (un pacchetto mancante, un permesso) lo proponi e aspetti il sì.
2. **Ciò che decide l'utente lo decide lui.** La licenza la accetta lui, con
   parole sue: tu non rispondi «sì» al suo posto, nemmeno se te lo chiede di
   fretta — gli dici dove leggerla e aspetti.
3. **Nessun segreto passa dalla chat.** La password dell'amministratore, la licenza, la
   chiave dell'embedder si scrivono nell'interfaccia di Delminio, non qui. Se
   l'utente te ne incolla una, digli di cambiarla dopo: è finita nella
   conversazione.

Quando un passo fallisce: leggi il messaggio (gli script dicono il perché e
cosa fare), spiegalo all'utente in parole sue, sistemate insieme e rilancia. Si
rilancia senza danni: ciò che c'è già non si tocca.

## 0. Il piano, all'utente

In poche righe, prima di toccare niente: controlli cosa serve sulla macchina,
prendi Delminio (un'immagine Docker, e dentro il suo kit d'installazione), gli fai leggere la
licenza, gli chiedi il repo delle memorie, installi e avvii, lui crea il suo
accesso e imposta l'embedder dall'interfaccia, agganci il suo progetto,
verifichi tutto. Poi chiedigli due cose: **su quale progetto** lavorerà con
Delminio (la cartella del clone, su questa macchina) e **dove** installarla —
proponi `~/delminio`.

## 1. Cosa serve

Controlla e riporta in una riga per voce:

    uname -s && docker compose version && docker info --format '{{.ServerVersion}}'
    command -v git curl python3
    git config user.name && git config user.email
    git -C <il progetto> remote get-url origin

- **Linux**, **Docker** che risponde a questo utente, `git`, `curl`
  e `python3`, e git che sa chi è: senza, ci si ferma e gli dici come si
  sistema. Delminio gira su questa macchina: se l'utente sta su Windows, questa
  CLI deve girare in WSL o in una sessione SSH dell'app desktop su una
  macchina Linux — `LEGGIMI.md` § Cosa serve.
- **Il progetto** con un remoto su cui pusha: se manca, si va avanti lo
  stesso — la chiusura e il merge resteranno su questa macchina — e glielo dici.
- **L'embedder**: il kit lo porta già, ed è il consiglio. È `bge-m3` su questa
  macchina, nel servizio `embedder` del compose: `installa.sh` scarica il modello
  (1,2 GB, una volta sola, con l'impronta controllata) e il testo delle memorie non
  esce da qui. Nelle nostre prove di ricerca è risultato il primo, e la ricerca
  nella guida di Delminio è pronta da subito, perché i suoi vettori viaggiano già
  fatti. Gira anche solo su processore: su 6 core una ricerca richiede 0,04 s e
  una memoria media 3 s. Chiede circa 1,6 GB di RAM in più: se la macchina ne ha
  poca, diglielo. L'immagine del servizio viene da `ghcr.io/ggml-org/llama.cpp`: su una
  rete che lascia passare solo il vostro registro, la si rispecchia lì e si scrive il suo
  indirizzo in `DELMINIO_EMBEDDER_IMMAGINE`. Se l'embedder non parte, Delminio si accende
  lo stesso e la ricerca va per parole: l'installatore lo dice, col perché. Se ha già un embedder suo (una GPU, Ollama, un servizio della
  sua rete), nel `.env` rimuove `embedder` da `COMPOSE_PROFILES` e scrive il suo
  indirizzo in `DELMINIO_EMBEDDER_URL`, o lo sceglie dopo dal pannello. Un servizio
  fuori (per esempio `bge-m3` su Cloudflare Workers AI) solo se l'amministratore
  sceglie, sapendolo, di far uscire il testo: diglielo con queste parole.
  Se sceglie Ollama, controllalo: `curl -s http://<la macchina>:11434/api/tags`
  deve elencare `bge-m3`. Se non c'è, diglielo e proponi `ollama pull bge-m3`
  su quella macchina. Se Ollama gira su questa stessa macchina, di serie ascolta solo
  sé stessa, e il container di Delminio non lo raggiunge: su questa macchina Ollama
  vuole `OLLAMA_HOST=0.0.0.0`. Diglielo e proponi come impostarlo per il suo servizio
  Ollama; decide lui. Così Ollama risponde anche dal resto della rete: se non lo
  vuole, il suo firewall chiude la porta 11434 a tutto tranne questa macchina.

## 2. Prendere Delminio

Delminio è un'immagine Docker, e il suo kit d'installazione — il compose, l'installatore, la
licenza, questo stesso testo — viaggia dentro di lei. La cartella
d'installazione va **fuori da ogni repo**: lì nasceranno un `.env` col
segreto e la cartella delle memorie.

    mkdir -p ~/delminio && cd ~/delminio
    git rev-parse --show-toplevel

Il secondo comando **deve fallire** («not a git repository»). Se risponde con
un percorso, la cartella sta dentro un repo: scegline un'altra con l'utente.
Se nella cartella c'è già un `.env`, lì c'è già un Delminio: fermati e
chiediglielo — se vuole aggiornarla è il § *Aggiornare*, qui sotto.

Delminio si scarica dal **nostro registro**, `registry.delminio.com`, con
l'utente e la password che l'utente ha ricevuto da noi. Chiedigli anche la
**chiave dei rilasci** scritta nell'allegato della sua licenza, che ha ricevuto
con il contratto (una riga che comincia con `ssh-ed25519`). La stessa chiave è
pubblicata su https://delminio.com/sicurezza: controlla che le due coincidano
prima di andare avanti. L'accesso lo dà lui, una volta per macchina, **in un
suo terminale separato, non con `!` dentro questa CLI**: `docker login` chiede
la password, e dentro la CLI non c'è un terminale vero, quindi si ferma. La
password non passa da te.

    docker login registry.delminio.com

Poi l'ultima versione e la sua firma — `latest`, o un numero preciso (`1.40.3`)
se l'utente lo chiede, in tutti i comandi qui sotto. Prima di farla girare, la
firma:

    docker pull -q registry.delminio.com/delminio:latest
    docker pull -q registry.delminio.com/delminio:latest.firma
    c=$(docker create registry.delminio.com/delminio:latest.firma x)
    docker cp -q "$c:/firma.txt" /tmp/ && docker cp -q "$c:/firma.txt.sig" /tmp/ && docker rm "$c"
    printf 'rilasci@delminio.com %s\n' '<la chiave del contratto>' > /tmp/firmatari
    ssh-keygen -Y verify -f /tmp/firmatari -I rilasci@delminio.com -n delminio-rilascio -s /tmp/firma.txt.sig < /tmp/firma.txt
    cat /tmp/firma.txt
    docker image inspect --format '{{range .RepoDigests}}{{println .}}{{end}}' registry.delminio.com/delminio:latest

Deve rispondere «Good "delminio-rilascio" signature», e l'ultima parola di
`firma.txt` (`registry.delminio.com/delminio@sha256:…`) deve stare fra le righe
dell'ultimo comando. Altrimenti fermati: l'immagine non viene da noi, o è stata
toccata; toglila (`docker image rm`) e diglielo.

La stessa immagine è firmata anche con **cosign**, con accanto l'elenco dei suoi
componenti (SBOM, in CycloneDX) e la sua provenienza: è la verifica che gli
strumenti di un'azienda fanno da sé. Se sulla macchina c'è `cosign`, o se
l'utente dice che la sua azienda la vuole, falla anche così. La chiave pubblica di cosign è
pubblicata su https://delminio.com/sicurezza e nel file `VERIFY.md` del client
(https://github.com/delminio-dev/delminio-client), e sta nell'allegato della licenza:
prendila da uno e confrontala con gli altri, come la chiave dei rilasci.

    cosign verify --key delminio-cosign.pub registry.delminio.com/delminio:latest
    cosign verify-attestation --key delminio-cosign.pub --type cyclonedx registry.delminio.com/delminio:latest > /dev/null
    cosign verify-attestation --key delminio-cosign.pub --type slsaprovenance1 registry.delminio.com/delminio:latest > /dev/null

Tutti e tre devono finire senza errore (il primo dice «The signatures were verified
against the specified public key»). Se uno cade, fermati come sopra. Fa fede la
firma dei rilasci del contratto; questa è in più.

Poi il kit:

    docker run --rm registry.delminio.com/delminio:latest kit | tar -x
    rm -f /tmp/firma.txt /tmp/firma.txt.sig /tmp/firmatari
    cat VERSIONE

L'installatore scarica da sé la versione scritta in `VERSIONE` (lo stesso
contenuto di quella appena verificata), e il compose non ne scarica mai
un'altra: un aggiornamento lo decidete voi.

Riporta all'utente la versione e i file comparsi nella cartella.

## 3. La licenza

Digli di aprire e leggere `LICENZA.md` (cosa può fare con Delminio) e
`INFORMATIVA.md` (cosa parte verso di noi: il controllo della licenza una volta
al giorno, e le segnalazioni che manda lui), nella cartella d'installazione. Se ti chiede un riassunto, faglielo, ma
un riassunto non è la lettura: diglielo. Poi **aspetta che scriva lui che li ha
letti e li accetta**. Senza quelle parole non si installa.

Poi le clausole che la legge vuole approvate a parte, elencate in fondo a
`LICENZA.md` («Approvazione specifica»): mostragliele, e chiedigli di
scriverti **il suo nome e cognome e per chi le approva** (per esempio «Mario
Rossi per Acme srl»). Quel nome lo scrive lui, mai tu: senza, non si installa.

## 4. Il repo delle memorie

Le memorie vivono in Delminio e, come file, in un repo git **suo**, vuoto, su
GitHub, Forgejo o Gitea: è la copia fuori da questa macchina, e porta anche il
Backlog, le decisioni protette e i testi dei ruoli. **Se il repo è quello di un
Delminio di prima** (un server perso, un trasloco), va bene pieno: al primo avvio
Delminio vede il suo database nuovo e la cartella piena, e si riprende da sé
memorie, Backlog, decisioni protette e ruoli. Le personali e quelle riservate
all'amministratore lì non ci vanno: le tiene in copia il PC di chi le possiede, e
le riporta a un Delminio rifatto da questo repo. Il resto — account e impostazioni
— sta solo nella cartella dei dati di Delminio, che ogni notte si copia da sé in
`copie/`: digli di mettere quella cartella nel suo giro di backup. Chiedigli
l'indirizzo (ssh o https) e prova che si raggiunge:

    git ls-remote <indirizzo>

Se risponde con un errore di permessi, le credenziali di git su questa
macchina non bastano: aiutalo a sistemarle (una chiave SSH registrata sul suo
git host, o un token) prima di andare avanti.

## 5. L'installazione

Con le sue parole sulla licenza, il suo nome per le clausole e l'indirizzo
del repo, dalla cartella d'installazione:

    DELMINIO_ACCETTO=si DELMINIO_APPROVO="<nome> per <chi>" DELMINIO_MEMORIA_REMOTO=<indirizzo> bash installa.sh

Scrive il `.env`, clona le memorie in `memoria/`, prova il push, scarica il
modello dell'embedder (la prima volta, qualche minuto), avvia Delminio e
aspetta che risponda. Alla fine stampa l'indirizzo e il **codice del primo
accesso**. Riporta all'utente entrambi. Se vuole Delminio come app sul telefono,
la accende lui da Impostazioni → Il progetto → Installazione → «L'app sul telefono», che gli
dice il resto.

## 6. Dall'interfaccia, lo fa l'utente

Dagli l'indirizzo e aspetta che ti dica «fatto» a ogni punto. Dal punto 2 in
poi, **I primi passi** del Cruscotto seguono lo stesso ordine.

1. **Il primo accesso**: apre l'indirizzo e crea il suo account, che sarà
   l'**amministratore**, col codice del passo 5. La password la sceglie e la scrive solo
   lui.
2. **La licenza** (I primi passi, oppure Impostazioni → Piano e pagamenti): incolla la
   licenza che ha ricevuto. Viene prima di tutto: senza licenza Delminio è in sola
   lettura, e niente di ciò che segue si salva.
3. **I tuoi agenti** (I primi passi): sceglie con quali CLI e quali modelli lavora
   la sua squadra.
4. **L'embedder** (Impostazioni → Il progetto → Memorie → «L'embedder»): con quello del kit
   c'è già, `bge-m3` su `http://embedder:8080/v1`. Preme Prova, e deve dire che
   risponde. Se ne usa uno suo, lo sceglie qui, aggiunge la chiave se ne ha una e
   preme Prova. Va prima della prima sessione, così le prime memorie si cercano per
   significato fin dal primo giorno. Se Ollama gira su questa stessa macchina, preme «Ollama locale»:
   l'indirizzo che mette, `http://host.docker.internal:11434/v1`, è quello giusto e
   non va cambiato. Dentro il container `localhost` è il container stesso, e
   `host.docker.internal` è il nome con cui il container vede questa macchina. Non
   proporgli un altro indirizzo: se la Prova non risponde, è Ollama che ascolta
   solo sé stesso (`OLLAMA_HOST`, § 1).
5. **La copia delle memorie** (I primi passi, oppure Impostazioni → Il progetto → Questo spazio
   → «Le memorie su git»): copia la chiave che Delminio mostra e la aggiunge, sul
   suo git host, al repo delle memorie come **chiave di deploy con scrittura**
   (GitHub: Settings → Deploy keys, «Allow write access»; Forgejo e Gitea:
   Impostazioni → Chiavi di deploy). Poi preme Prova: deve dire che il push passa.
   È così che Delminio salva le memorie nel suo repo alla chiusura di ogni
   sessione, senza che nessun agente tocchi la cartella.
6. **Collega il computer** (I primi passi, oppure Agenti → «Collega un altro
   computer»): c'è il comando. Lo lancia **lui**, nel suo terminale, dentro il
   clone del progetto: mostra un codice di otto lettere, lui lo scrive in **Il tuo
   account → Sicurezza**, vede il nome della sua macchina e approva. La chiave
   arriva allo script da Delminio e non passa da nessuno schermo — né da qui:
   ⛔ un token non si chiede mai in chat, e se te ne incolla uno la guardia lo
   ferma prima che tu lo legga. Se ti incolla l'uscita, leggila: un ⚠️ dice
   cosa manca e perché, un ❌ si sistema e si rilancia.

**Impostazioni → Il progetto → Funzioni** non serve toccarla: parte tutto acceso, e la prima
sessione nel progetto lo aiuta a spegnere ciò che non gli serve.

## 7. La prova

Verifica tu, e riporta in una riga per voce:

    docker compose ps
    git -C memoria log --oneline -3
    cd <il progetto> && test -x .claude/delminio.sh && DELMINIO_PROVA=1 delminio apertura

- Delminio è su (`running`), e nel repo delle memorie c'è il commit della semina.
- Nel progetto c'è il client, e l'apertura risponde **«la prima sessione»**:
  vuol dire che Delminio lo vede e che non ha ancora memorie sue.

La prova del tool si fa dopo il passo 8, col comando della CLI scelta dall'utente.
Non si installa Claude Code per provare un progetto che usa solo Codex.

Se una voce non torna, non si chiude: si guarda insieme.

## 8. L'agente di Delminio, su questa macchina

Un agente parte meglio con le regole di Delminio **in cima**, nel system prompt,
invece che lette dopo: le porta lì un comando di questa macchina, scritto dal
registro di Delminio (la vista Agenti: gli agenti sono quelli scelti al passo «I tuoi
agenti», ognuno col suo modello, per esempio `opus` su Claude Code o `sol` su
Codex, tutti con le regole di Delminio in cima; su questa macchina si scrivono quelli
la cui CLI c'è).
Chiedigli se lo vuole, e come chiamarlo. Se sì, dentro il progetto — e solo se
vuole un altro nome, prima la `rinomina`:

    delminio eseguibili rinomina <il nome di adesso> <il nome>
    delminio eseguibili

Scarica la CLI alla versione della riga (accanto alle altre, solo se il checksum
torna) e scrive il comando. Riportagli ciò che stampa; se dice che la cartella
non è nel PATH, aiutalo ad aggiungere la riga che mostra al profilo della sua
shell. Il comando segue il registro da solo — una versione nuova scelta nella
vista arriva alla prima apertura —; se lo cambia, resta suo. Se non lo vuole:
`delminio eseguibili no`, e nessuno glielo ripropone.

Ora, dentro il progetto, verifica il tool con **quel comando**, non con un'altra
CLI: su Codex il lancio di Delminio è anche ciò che gli dà il server MCP.
Sostituisci `<il nome>` col comando appena scritto. Con Claude Code:

    <il nome> -p "Chiama il tool delminio con operation=health. Rispondi con una riga sola: DELMINIO OK e il numero di memorie, oppure DELMINIO KO e il perché." --allowedTools=mcp__plugin_delminio_memoria__delminio

Con Codex:

    <il nome> exec "Chiama il tool delminio con operation=health. Rispondi con una riga sola: DELMINIO OK e il numero di memorie, oppure DELMINIO KO e il perché."

Se ha scelto un agente Qwen Code o Grok Build, lo stesso prompt con `<il nome> -p`; con OpenCode, `<il nome> run`. Se usa
Claude Code senza l'eseguibile di Delminio, il primo comando usa `claude`.
Deve rispondere **«DELMINIO OK»**: è la prova che la sua CLI vede davvero il tool.
La prima sessione interattiva invece è sua: non la lanci tu, e le memorie lì
nascono col suo sì. Se una voce non torna, si guarda insieme prima del commiato.

Il suo **profilo** (come vuole lavorare, che ogni agente porterà in cima) e le
regole che nascono intere glieli propone la prima sessione: qui non c'è ancora
il tool di Delminio per scriverli.

## 9. Il commiato

Diglielo così: «Delminio è su e il progetto è agganciato. Chiudi questa CLI,
apri `<il nome dell'eseguibile>` (o `claude`, se non l'ha voluto) dentro il
progetto e scrivi `/apertura`. La prima sessione è la ricognizione: legge il
repo, ti chiede chi sei e come vuoi lavorare, ti propone le prime memorie una
alla volta col tuo sì, e quali funzioni ti servono.» Se l'aggancio ha detto che ciò
che c'era prima è al sicuro (la copia di sicurezza in `~/.local/share/delminio/backup/`), aggiungi: «e comincia
dalla tua roba di prima: niente è perso, la ripassate insieme».

E una riga sul dopo: la cartella d'installazione resta la casa di Delminio (il
`.env`, `memoria/`, il kit). Quando l'interfaccia dirà che c'è una versione
nuova, basta chiedere a un agente di aggiornare Delminio: il come sta in
`INSTALLA.md` lì dentro, § *Aggiornare*.

## Aggiornare

Se l'utente ti chiede di aggiornare un Delminio che c'è già:

1. **A sessioni chiuse.** Chiedigli se ci sono agenti al lavoro sui progetti
   agganciati: un file appena scritto e non ancora committato finirebbe nel
   commit dell'aggiornamento. Si aspetta che finiscano.
2. L'aggiornamento arriva come l'installazione: dal registro, con la firma
   verificata prima di farlo girare. Dalla cartella d'installazione (quella col
   `.env`), coi comandi del § *Prendere Delminio* fino al «Good … signature» e al
   digest che torna, poi:

       docker run --rm registry.delminio.com/delminio:latest kit | tar -x
       rm -f /tmp/firma.txt /tmp/firma.txt.sig /tmp/firmatari
       bash installa.sh

   Se nel `.env` c'è `DELMINIO_IMMAGINE` (un registro vostro che rispecchia il
   nostro), al posto di `registry.delminio.com/delminio` va quello.

   Il kit nuovo si scrive sopra quello vecchio; il `.env`, `memoria/` e il
   database restano dove sono. L'installatore dice «aggiornamento: <vecchia> →
   <nuova>», riavvia Delminio (che copia il suo database prima di cambiarne la
   struttura) e committa nel repo delle memorie le regole di Delminio riallineate.
3. Riporta la riga dell'aggiornamento. I progetti agganciati si riagganciano da
   soli alla prima apertura: non c'è altro da fare.
4. Se l'installatore dice che nel `.env` non c'è un embedder, l'installazione è nata prima che il
   kit lo portasse. Proponigli quello del kit: nel `.env` `COMPOSE_PROFILES=embedder`,
   `DELMINIO_EMBEDDER_URL=http://embedder:8080/v1`, `DELMINIO_EMBEDDER_MODELLO=bge-m3`
   e `DELMINIO_EMBEDDER_LOTTO=8000`, poi `bash installa.sh`. Il pannello però tiene
   l'ultima scelta: lo accende lui da Impostazioni → Il progetto → Memorie → «L'embedder», premendo
   «bge-m3 del kit». Cambiare embedder rifà tutti i vettori.

## Andarsene

Se l'utente vuole disinstallare Delminio da questa macchina:

1. **Prima, su ogni macchina dove lavora un agente**, dentro il repo agganciato
   e da un suo terminale: `delminio stacca`. Con Delminio ancora
   accesa: gli lascia le sue memorie personali (non stanno in git), revoca il
   token, rimette la CLI com'era.
2. Dalla cartella d'installazione: `bash installa.sh via`. Copia il database
   accanto al `.env`, ferma e rimuove container e immagine. `memoria/` e il volume
   restano.
3. Diglielo chiaro: **niente è cancellato**. Le memorie stanno nel suo repo delle
   memorie; cancellare il resto (`docker volume rm`, la cartella) è un suo gesto,
   e non lo fai tu.

## Tornare indietro

Se dopo un aggiornamento qualcosa non va e l'utente vuole la versione di prima:

1. **A sessioni chiuse**, come per aggiornare.
2. Dalla cartella d'installazione, col kit **di adesso** (quello vecchio questo
   gesto non lo conosce):

       bash installa.sh indietro

   Rimette l'immagine di prima e il **database com'era prima
   dell'aggiornamento** (la copia che Delminio fa da sé prima di migrare); quello
   di adesso resta fra le copie. Se l'immagine di prima non c'è più sulla
   macchina, la riscarica dal registro; se il registro non la dà, lo dice.
3. Diglielo chiaro: **ciò che si è scritto dopo l'aggiornamento non è nel
   database di prima**. Le memorie di quel periodo non sono perse — i loro `.md`
   restano in `memoria/`, non committati (`git -C memoria status`) — e con lui
   decidi quali risalvare. Delminio di prima riscrive anche `MEMORY.md` e le regole
   di Delminio com'erano.
4. Per riaggiornare, più avanti: `bash installa.sh`.
