/*! © 2026 Delminio — tutti i diritti riservati. Software proprietario: l'uso con Delminio è regolato dal contratto con cui si usa il servizio; la lettura e la verifica da LICENCE. */
import { spawn } from "node:child_process"
import fs from "node:fs"
import os from "node:os"
import path from "node:path"

const RITI = {"apertura": "apertura", "chiusura": "chiusura"}
const FRASI = {"apertura": "", "chiusura": "", "ciclo": "", "fermo": "", "v1": "", "permesso": "", "ammessi": "", "rotta": ""}

const nome_server = (ha) => {
  const c = ha("memoria")
  return c && !JSON.stringify(c.command ?? "").includes("ponte") ? "delminio" : "memoria"
}

const file = (a) => a.path
const COME_CLAUDE = {
  read: ["Read", (a) => ({ file_path: file(a) })],
  edit: ["Edit", (a) => ({ file_path: file(a), old_string: a.oldString, new_string: a.newString })],
  write: ["Write", (a) => ({ file_path: file(a), content: a.content })],
  shell: ["Bash", (a) => ({ command: a.command, description: a.description })],
  grep: ["Grep", (a) => ({ pattern: a.pattern, path: a.path })],
  glob: ["Glob", (a) => ({ pattern: a.pattern, path: a.path })],
  apply_patch: ["apply_patch", (a) => ({ command: a.patchText })],
  patch: ["apply_patch", (a) => ({ command: a.patchText })],
  opencode_worktree_remove: ["Bash", (a) => ({ command: `git worktree remove ${a.force ? "--force " : ""}${JSON.stringify(a.directory || "")}` })],
  opencode_worktree_create: ["Bash", (a) => ({ command: `git worktree add ${JSON.stringify(a.name || "")}` })],
}
const comeClaude = (strumento, a) =>
  /^automation_(create|update)$/.test(strumento) && a?.action?.type === "shell"
    ? ["Bash", (x) => ({ command: String(x.action.command || "") })]
    : COME_CLAUDE[strumento] || [strumento, (x) => x]
const ROTTE_CHE_SCRIVONO = /^(?:(?:POST|DELETE) \/api\/worktree|(?:POST|PATCH) \/api\/experimental\/automation(?:\/[^/?#]+)?|PATCH \/api\/project\/[^/?#]+)\/?(?:[?#].*)?$/
const conMotivo = (errore) => {
  const b = errore?.error
  if (b?._tag !== "Permission.BlockedError" || !Array.isArray(b.rules)) return null
  const tocca = (schema, testo) => new RegExp("^" + String(schema).split("*")
    .map((x) => x.replace(/[.+?^${}()|[\]\\]/g, "\\$&")).join(".*") + "$", "s").test(String(testo))
  const regola = (r) => b.rules.findLast((x) => tocca(x.action, b.permission) && tocca(x.resource, r))
  const tutti = (b.resources || []).map(String)
  const vietati = tutti.filter((r) => regola(r)?.effect !== "allow")
  const ammessi = [...new Set(b.rules.filter((x) => x.action === b.permission && x.effect === "allow" && x.resource !== "*")
    .map((x) => x.resource))].slice(0, 20)
  const elenco = (xs) => xs.map((x) => `«${x}»`).join(", ")
  return FRASI.permesso.replace("{permesso}", b.permission || "")
    .replace("{rifiutati}", elenco(vietati.length ? vietati : tutti))
    .replace("{ammessi}", ammessi.length ? FRASI.ammessi.replace("{elenco}", elenco(ammessi)) : "")
}

const PRIMA = [
  ["tocco", ["Write", "Edit", "apply_patch"]],
  ["guardia", ["Read", "Grep", "Glob", "Write", "Edit", "apply_patch", "Bash"]],
  ["condiviso", ["Bash"]],
  ["gesto", ["*"], ["40"], 60000],   
]

const nucleo = (radice, { ferma = null } = {}) => {
  const gancio = path.join(radice, ".claude", "delminio.sh")
  if (!fs.existsSync(gancio)) return null

  const ancore = new Map()
  const ancora = (id) => {
    if (!id) return ""
    let a = ancore.get(id)
    if (!a || a.exitCode !== null || a.signalCode) {
      a = spawn("bash", ["-c", 'while kill -0 "$1" 2>/dev/null; do sleep 20; done', "delminio-opencode", String(process.pid)],
                { stdio: "ignore" })
      a.on("error", () => {})
      ancore.set(id, a)
    }
    return a.pid ? String(a.pid) : ""
  }
  const chiudi = () => { for (const a of ancore.values()) try { a.kill() } catch {} ancore.clear() }

  const gesto = (nome, evento, argomenti = [], tempo = 30000, id = evento?.session_id) =>
    new Promise((fine) => {
      let out = "", err = "", finito = false
      const pid = ancora(id)
      const p = spawn("bash", [gancio, nome, ...argomenti], {
        cwd: radice,
        env: { ...process.env, DELMINIO_CLI_NOME: "opencode", ...(pid ? { DELMINIO_CLI_PID: pid } : {}) },
        stdio: ["pipe", "pipe", "pipe"],
      })
      const basta = (codice) => { if (!finito) { finito = true; clearTimeout(t); fine({ codice, out, err }) } }
      const t = tempo ? setTimeout(() => { p.kill("SIGTERM"); basta(124) }, tempo) : null
      p.stdout.setEncoding("utf8")
      p.stderr.setEncoding("utf8")
      p.stdout.on("data", (d) => (out += d))
      p.stderr.on("data", (d) => (err += d))
      p.on("error", () => basta(127))
      p.on("close", (c) => basta(c ?? 1))
      p.stdin.on("error", () => {})
      p.stdin.end(evento === undefined ? "" : JSON.stringify(evento))
    })
  const contesto = (r) => {
    try { return JSON.parse(r.out).hookSpecificOutput?.additionalContext || "" } catch { return "" }
  }
  const rifiuto = (r) => {
    if (r.codice === 2) return r.err.trim() || "Delminio"
    try {
      const h = JSON.parse(r.out).hookSpecificOutput || {}
      if (h.permissionDecision === "deny") return h.permissionDecisionReason || "Delminio"
    } catch {}
    return ""
  }

  const sessioni = new Map()
  const di = (id) => { if (!sessioni.has(id)) sessioni.set(id, { detti: {} }); return sessioni.get(id) }
  const CICLO = 12
  const FERMATE = 3
  const ripete = (s, firma) => {
    const uguali = (s.storia || []).filter((x) => x.firma === firma)
    return uguali.length >= 2 && uguali[uguali.length - 1].esito === uguali[uguali.length - 2].esito
  }
  const evento = (id, nome, piu = {}) => ({ session_id: id, hook_event_name: nome, cwd: radice, ...piu })

  const nasci = (id, origine) => {
    const s = di(id)
    if (s.figlia) return Promise.resolve("")
    if (!s.nascita)
      s.nascita = gesto("apertura", evento(id, "SessionStart", { source: origine }), [], 90000).then((r) => {
        s.apertura = contesto(r)
        return s.apertura
      })
    return s.nascita
  }

  const messaggio = async (id, testo) => {
    const s = di(id)
    s.fermate = 0
    await nasci(id, "resume")
    const e = evento(id, "UserPromptSubmit", { prompt: testo, model: s.modello || "", coda: (s.coda || "").slice(-1200) })
    pulisci(id, conversazioni === "subito")
    const no = rifiuto(await gesto("segreto", e, [], 5000))
    if (no) return { no }
    const aggiunte = []
    for (const [nome, tempo] of [["umano", 30000], ["memorie", 5000]]) {
      const c = contesto(await gesto(nome, e, [], tempo))
      if (c) aggiunte.push(c)
    }
    return { aggiunte }
  }

  const rito = async (canonico, dopo, id) => {
    dopo = (dopo || "").replace(/^"(.*)"$/s, "$1").trim()
    const r = canonico === "apertura" ? await gesto("prompt", undefined, [], 30000, id)
                                      : await gesto("chiusura", undefined, dopo ? [dopo] : [], 30000, id)
    if (canonico === "chiusura") pulisci(id, true)
    return [r.out.trim(), canonico === "apertura" ? dopo : ""].filter((x) => x).join("\n\n")
  }

  const primaDelTool = async (id, strumento, a, chiamata) => {
    a = a || {}
    const [nome, argomenti] = comeClaude(strumento, a)
    const firma = `${strumento} ${JSON.stringify(a)}`
    const st = di(id)
    st.firme = { ...(st.firme || {}), [chiamata]: firma }
    if (ripete(st, firma)) {
      st.fermate = (st.fermate || 0) + 1
      if (ferma && st.fermate >= FERMATE) {
        st.fermate = 0
        setTimeout(() => Promise.resolve(ferma(id)).catch(() => {}), 0)
        throw new Error(FRASI.fermo || FRASI.ciclo || "Delminio")
      }
      throw new Error(FRASI.ciclo || "Delminio")
    }
    const cwd = nome === "Bash" && a.workdir ? path.resolve(radice, a.workdir) : radice
    const e = { ...evento(id, "PreToolUse"), cwd, tool_name: nome, tool_input: argomenti(a) }
    const s = di(id)
    if (s.figlia) e.agent_id = id
    const detti = []
    for (const [g, quali, piu = [], tempo = 10000] of PRIMA) {
      if (!quali.includes("*") && !quali.includes(nome)) continue
      const r = await gesto(g, e, piu, tempo)
      const no = rifiuto(r)
      if (no) throw new Error(no)
      const c = contesto(r)
      if (c) detti.push(c)
    }
    if (detti.length) s.detti[chiamata] = detti.join("\n\n")
  }

  const db = path.join(process.env.XDG_DATA_HOME || path.join(os.homedir(), ".local", "share"), "opencode", "opencode.db")
  const consumi = (id, nome) => {
    if (di(id).figlia || !fs.existsSync(db)) return
    gesto(nome, { ...evento(id, nome === "consumi" ? "Stop" : "PostToolUse"), transcript_path: db, cli: "opencode" }, [], 10000, id)
  }

  const dopoIlTool = async (id, strumento, chiamata, esito) => {
    const s = di(id)
    const firma = (s.firme || {})[chiamata]
    if (firma !== undefined) {
      delete s.firme[chiamata]
      s.storia = [...(s.storia || []), { firma, esito: String(esito ?? "").slice(0, 4000) }].slice(-CICLO)
    }
    const prima = s.detti[chiamata]
    delete s.detti[chiamata]
    const e = { ...evento(id, "PostToolUse"), tool_name: strumento }
    const posta = s.figlia ? "" : contesto(await gesto("volo", e, [], 10000))
    consumi(id, "consumi-tool")
    return [prima, posta].filter((x) => x).join("\n\n")
  }

  const conversazioni = process.env.DELMINIO_CONVERSAZIONI || ""
  const pulisci = (id, finita) => {
    if (conversazioni && !di(id).figlia) gesto("pulizia", evento(id, finita ? "SessionEnd" : "Stop"), [], 10000, id)
  }

  const aspetta = (id, sveglia) => {
    const s = di(id)
    consumi(id, "consumi")
    pulisci(id, conversazioni === "subito")
    if (s.figlia || s.attesa) return
    s.attesa = gesto("attesa-codex", undefined, [ancora(id) || String(process.pid), id], 0, id).then((r) => {
      s.attesa = null
      const avviso = r.out.trim()
      if (r.codice === 0 && avviso) return Promise.resolve(sveglia(avviso)).catch(() => {})
    })
  }

  return { gancio, di, nasci, messaggio, rito, primaDelTool, dopoIlTool, aspetta, chiudi }
}

const v1 = async ({ client, directory, worktree }) => {
  const radice = worktree || directory
  if (!fs.existsSync(path.join(radice, ".claude", "delminio.sh"))) return {}
  const detto = new Set()
  const avviso = FRASI.v1 || "Delminio: OpenCode 1 is not supported. opencode upgrade --major"
  const mostra = () => client.tui.showToast({ body: { message: avviso, variant: "error", duration: 30000 } }).catch(() => {})
  mostra()
  return {
    "chat.message": async (input, output) => {
      if (detto.has(input.sessionID)) return
      detto.add(input.sessionID)
      mostra()
      const accanto = (output.parts || []).find((x) => x.type === "text")
      if (accanto)
        output.parts.push({ id: `${accanto.id}z`, sessionID: accanto.sessionID, messageID: accanto.messageID,
                            type: "text", text: avviso, synthetic: true })
    },
  }
}

const v2 = async (ctx) => {
  const n = nucleo(ctx.location?.directory || ctx.location?.project?.directory || "", {
    ferma: (id) => ctx.session.interrupt({ sessionID: id }),
  })
  if (!n) return
  const agente = Boolean(process.env.DELMINIO_PORTA)
  if (agente)
    await ctx.skill.transform((ed) => {
      for (const x of ed.list()) if (String(x?.path || "").startsWith("skill://")) ed.remove(x.id)
    }).catch(() => {})
  const figlia = async (id) => {
    const s = n.di(id)
    if (s.figlia === undefined) {
      try {
        const info = await ctx.session.get({ sessionID: id })
        s.figlia = Boolean(info?.parentID ?? info?.data?.parentID)
      } catch { s.figlia = false }
    }
    return s.figlia
  }

  await ctx.mcp.transform((mcp) => {
    const k = nome_server((x) => mcp.get(x))
    if (!mcp.get(k))
      mcp.set(k, { type: "local", command: ["bash", n.gancio, "ponte"], codemode: false, timeout: { execution: 120000 } })
  })
  await ctx.command.transform((comandi) => {
    for (const [nome, canonico] of Object.entries(RITI))
      comandi.add({
        name: nome,
        description: FRASI[canonico] || nome,
        execute: async ({ sessionID, prompt }) => {
          const testo = await n.rito(canonico, prompt?.text, sessionID)
          if (testo) await ctx.session.prompt({ sessionID, text: testo })
        },
      })
  })

  await ctx.session.hook("prompt", async (ev) => {
    const testo = (ev.prompt?.text || "").trim()
    if (!testo || (await figlia(ev.sessionID))) return
    const r = await n.messaggio(ev.sessionID, testo)
    if (r.no) { ev.prompt.text = r.no; return }
    for (const c of r.aggiunte)
      await ctx.session.synthetic({ sessionID: ev.sessionID, text: c, delivery: "steer", resume: false })
  })

  await ctx.session.hook("context", async (ev) => {
    if (agente) {
      if (ev.tools?.skill) {
        let elenco = null
        try { const r = await ctx.skill.list(); elenco = Array.isArray(r) ? r : r?.data } catch {}
        if (Array.isArray(elenco) && !elenco.some((x) => !String(x?.path || "").startsWith("skill://")))
          delete ev.tools.skill
      }
      ev.system = (ev.system || []).map((x) => x?.type === "text" && x.text?.includes("/tmp/opencode")
        ? { ...x, text: x.text.split("\n").filter((r) => !r.includes("/tmp/opencode")).join("\n") } : x)
    }
    if (await figlia(ev.sessionID)) return
    const s = n.di(ev.sessionID)
    if (ev.model) s.modello = `${ev.model.providerID}/${ev.model.id}`
    const apertura = s.apertura ?? (await n.nasci(ev.sessionID, "resume"))
    if (apertura) ev.system.push({ type: "text", text: apertura })
  })

  await ctx.session.hook("experimental.idle", async (ev) => {
    if (await figlia(ev.sessionID)) return
    n.aspetta(ev.sessionID, (avviso) => ctx.session.prompt({ sessionID: ev.sessionID, text: avviso }))
  })

  await ctx.permission.hook("evaluate", (ev) => {
    if (ev.action !== "opencode_api") return
    const rotta = (ev.resources || []).find((x) => ROTTE_CHE_SCRIVONO.test(String(x)))
    if (!rotta) return
    ev.effect = "deny"
    ev.message = (FRASI.rotta || "Delminio: {rotta}").replace("{rotta}", rotta)
  })
  await ctx.tool.hook("execute.before", async (ev) => {
    await figlia(ev.sessionID)
    await n.primaDelTool(ev.sessionID, ev.tool, ev.input, ev.id)
  })
  await ctx.tool.hook("execute.after", async (ev) => {
    const motivo = ev.status === "error" && FRASI.permesso ? conMotivo(ev.error) : null
    if (motivo) try { ev.error = new ev.error.constructor({ message: motivo }) } catch {}
    const piu = await n.dopoIlTool(ev.sessionID, ev.tool, ev.id, JSON.stringify(ev.result?.content ?? ev.error ?? ""))
    if (piu && ev.status === "completed") ev.result.content = [...(ev.result.content || []), { type: "text", text: piu }]
  })

  ;(async () => {
    try {
      for await (const e of ctx.event.subscribe()) {
        const p = e.properties || e.data || {}
        if (e.type === "session.created" && p.sessionID && !p.parentID) n.nasci(p.sessionID, "startup")
      }
    } catch {}
  })()
  return () => n.chiudi()
}

export default { id: "delminio", server: v1, setup: v2 }
