# Staccare un progetto da Delminio — il testo per l'agente

_Sei l'agente — Claude Code, Codex, Qwen Code, OpenCode o Grok Build — a cui l'utente ha chiesto di
staccare il suo progetto da Delminio. Dopo lo stacco, su questa macchina il
progetto torna com'era prima del collegamento: le impostazioni della CLI, i suoi
comandi, i suoi server MCP. Le memorie del progetto non si perdono: stanno nel
repository delle memorie, che è dell'utente. L'utente può leggere questo testo
prima di te, e niente di quello che fai sta altrove._

_⚠️ Questo testo si segue **parola per parola**. Se ti è arrivato riassunto
(uno strumento che legge le pagine web e ne restituisce un estratto), fermati:
scaricalo intero con `curl -fsSL __DELMINIO_URL__/stacca.md` e riparti da lì._

## Le tre regole del giro

1. **Lo stacco lo lancia l'utente, non tu.** Il comando vuole un terminale suo
   e si rifiuta di partire dalla chat di un agente: staccarsi è una decisione
   di una persona. Tu prepari, spieghi, e dopo controlli.
2. **Prima dici, poi fai.** Ogni comando lo mostri e dici in una riga cosa fa,
   prima di lanciarlo. Lanci solo i comandi scritti qui, e solo quelli che
   leggono; ciò che cancella lo decide l'utente, una cosa per volta.
3. **Nessun segreto passa dalla chat.** Il token di Delminio non serve
   incollarlo da nessuna parte: lo stacco lo trova da sé.

## 0. Il piano, all'utente

In poche righe, prima di toccare niente: controlli che il lavoro sia al sicuro,
lui lancia lo stacco dal suo terminale, tu guardi cosa è rimasto e glielo dici,
e si ripete su ogni macchina dove lavora un agente su questo progetto. Lo
spazio in Delminio non si chiude da qui: vedi il punto 5.

⚠️ Va fatto **con Delminio acceso**: è lui che consegna le memorie personali e
revoca la chiave. Se non risponde, lo stacco va avanti lo stesso, ma le
personali restano in Delminio e la chiave va revocata dall'interfaccia.

## 1. Il lavoro al sicuro

Dentro la cartella del progetto (il clone principale, non un worktree):

    git status --short
    git worktree list
    git log --oneline @{u}..HEAD 2>/dev/null

- **Lavoro non committato** o **commit non spinti**: diglielo, e decide lui se
  committarli e spingerli prima.
- **Worktree delle sessioni** (rami `sessione/…`): lo stacco non li tocca. Se
  il loro lavoro è già unito si possono eliminare dopo
  (`git worktree remove <cartella>`); se no, prima si uniscono.

## 2. Lo stacco

Di' all'utente di aprire un terminale **suo** nella cartella del progetto e di
lanciare:

    delminio stacca

Chiede conferma, poi, nell'ordine:

1. salva le **memorie personali** di chi lo lancia accanto alla copia di
   sicurezza, in `~/.local/share/delminio/backup/<repo>-<impronta>/personali-<quando>/`,
   fuori dal repo;
2. su Claude Code spegne in questo progetto il plugin di Delminio (resta
   installato per gli altri progetti collegati della macchina), e rimette le
   impostazioni della CLI com'erano (`.claude/settings.local.json`, e per Codex e
   Qwen Code `.codex/hooks.json` e `.qwen/settings.json`): rimuove solo i pezzi di
   Delminio, e ciò che l'utente ha aggiunto dopo il collegamento resta.
   Con OpenCode rimuove dal progetto il file del plugin di Delminio e la cartella che
   Delminio teneva per OpenCode; la configurazione della persona non la tocca;
   con Grok Build rimuove dal progetto il plugin di Delminio, la sua regola e il
   `.grok/config.toml` se l'aveva scritto Delminio; la `~/.grok` non la tocca;
3. rimuove i comandi `/apertura` e `/chiusura` di Delminio, e rimette quelli
   di prima se c'erano;
4. rimuove il server MCP «delminio» dalla CLI, e rimette quello di prima se
   c'era;
5. elimina i ganci git di Delminio (`commit-msg`, `post-commit`, `post-rewrite`); se un gancio
   è dell'utente e chiama Delminio, lo dice e lo lascia a lui;
6. rimuove da `.git/info/exclude` le righe di Delminio;
7. **revoca la chiave d'accesso** di questa macchina, se nessun altro progetto
   collegato qui la usa;
8. elimina i comandi degli agenti di questo spazio (i nomi come `opus5.5`,
   `sol6.1`), se nessun altro progetto di qui li usa;
9. elimina il clone delle memorie che Delminio teneva su questa macchina;
10. per ultimo elimina `.claude/delminio.sh`, sé stesso.

Alla fine stampa cosa ha fatto e gli avvisi: fatteli dire o incollare (non c'è
niente di segreto) e riportali in parole tue, uno per riga.

## 3. Cosa è rimasto, apposta

Controlla e riporta in una riga per voce:

    ls -a .claude
    claude mcp list 2>/dev/null | grep -i delminio
    git config core.hooksPath || git rev-parse --git-path hooks

Restano di proposito, e li decide l'utente:

- **La copia di sicurezza**, in `~/.local/share/delminio/backup/<repo>-<impronta>/`
  (lo stacco stampa il percorso; un collegamento più vecchio la faceva dentro il
  repo, in `.claude/delminio-prima/`): com'erano, prima del collegamento,
  impostazioni, comandi, istruzioni e memorie di Claude Code, Codex e Qwen Code.
  Serve se vuole ricollegare o confrontare; se non gli serve si cancella.
- **Le sue memorie personali**, in Markdown, nella stessa cartella in
  `personali-<quando>/` (un collegamento più vecchio le lasciava in
  `.claude/delminio-personali/`). Sono sue: non entrano in git, e le tiene dove vuole.
- **I commit delle consegne** che gli agenti hanno lasciato nel repository del codice («Chiusura S…»): sono storia del progetto, e restano.
- **I worktree delle sessioni**, se ce n'erano (punto 1).

Se `claude mcp list` mostra ancora «delminio», o in `.claude` c'è ancora
`delminio.sh`, lo stacco non è finito: rileggi gli avvisi con l'utente e
rilancialo.

## 4. Le altre macchine e il repository delle memorie

- **Ogni macchina** dove un agente lavora su questo progetto ha il suo
  collegamento: lo stacco si ripete su ognuna, sempre dal terminale dell'utente.
- **Il repository delle memorie** resta suo, completo, leggibile anche senza
  Delminio. Quando nessuna macchina è più collegata, la **chiave di deploy**
  di Delminio si rimuove dal repository, nel suo git host: Impostazioni → Chiavi
  di deploy. Finché c'è, Delminio può ancora scriverci.
- Se una chiave non si è revocata (lo stacco l'ha detto), l'utente la revoca
  dall'interfaccia di Delminio, in Impostazioni → Sicurezza.

## 5. Lo spazio in Delminio

Lo stacco riguarda le macchine, non lo spazio: ciò che è stato creato in Delminio resta in Delminio finché lo spazio vive. Come si chiude uno spazio lo dice la guida,
alla pagina «I vostri dati», § Andarsene. Non è una cosa da fare tu: diglielo, e ti
fermi qui.
