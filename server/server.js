// dungeon_rpg save backend — 의존성 없는 Node http 서버
// POST /api/save  body: { nick, data }   → /data/<sanitized>.json 으로 저장
// GET  /api/load?nick=<nick>              → 저장된 JSON 반환 (없으면 {})
// GET  /api/health                        → "ok"

const http = require("http");
const fs   = require("fs");
const path = require("path");
const url  = require("url");

const PORT     = parseInt(process.env.PORT || "8787", 10);
const DATA_DIR = process.env.DATA_DIR || "/data";

if (!fs.existsSync(DATA_DIR)) fs.mkdirSync(DATA_DIR, { recursive: true });

function sanitize(nick) {
  // 파일명 안전: 알파벳/숫자/콜론·점·언더스코어·하이픈·한글만 허용. 콜론은 _로 치환.
  const cleaned = String(nick || "").replace(/[^A-Za-z0-9가-힣._:-]/g, "_").replace(/:/g, "_");
  return cleaned.slice(0, 120) || "anon";
}

function readBody(req, limitBytes = 256 * 1024) {
  return new Promise((resolve, reject) => {
    let buf = "", size = 0;
    req.on("data", (chunk) => {
      size += chunk.length;
      if (size > limitBytes) { reject(new Error("too large")); req.destroy(); return; }
      buf += chunk;
    });
    req.on("end", () => resolve(buf));
    req.on("error", reject);
  });
}

function send(res, status, body, extra = {}) {
  res.writeHead(status, {
    "Content-Type": "application/json; charset=utf-8",
    "Access-Control-Allow-Origin": "*",
    "Access-Control-Allow-Methods": "GET,POST,OPTIONS",
    "Access-Control-Allow-Headers": "Content-Type",
    ...extra,
  });
  res.end(typeof body === "string" ? body : JSON.stringify(body));
}

const server = http.createServer(async (req, res) => {
  try {
    if (req.method === "OPTIONS") return send(res, 204, "");
    const u = url.parse(req.url, true);

    if (u.pathname === "/api/health") return send(res, 200, { ok: true, ts: Date.now() });

    if (u.pathname === "/api/load" && req.method === "GET") {
      const nick = sanitize(u.query.nick);
      const file = path.join(DATA_DIR, nick + ".json");
      if (!fs.existsSync(file)) return send(res, 200, { ok: true, data: null });
      const raw = fs.readFileSync(file, "utf-8");
      try {
        const data = JSON.parse(raw);
        return send(res, 200, { ok: true, data });
      } catch (e) {
        return send(res, 200, { ok: true, data: null, parseError: true });
      }
    }

    if (u.pathname === "/api/save" && req.method === "POST") {
      const body = await readBody(req);
      let parsed;
      try { parsed = JSON.parse(body); }
      catch (e) { return send(res, 400, { ok: false, error: "invalid json" }); }
      const nick = sanitize(parsed.nick);
      if (!nick || nick === "anon" && !parsed.nick) {
        return send(res, 400, { ok: false, error: "missing nick" });
      }
      if (!parsed.data || typeof parsed.data !== "object") {
        return send(res, 400, { ok: false, error: "missing data" });
      }
      const file = path.join(DATA_DIR, nick + ".json");
      fs.writeFileSync(file, JSON.stringify(parsed.data), "utf-8");
      return send(res, 200, { ok: true, savedAt: Date.now() });
    }

    return send(res, 404, { ok: false, error: "not found" });
  } catch (e) {
    return send(res, 500, { ok: false, error: String(e && e.message || e) });
  }
});

server.listen(PORT, () => {
  console.log(`[dungeon_rpg-server] listening on :${PORT}, data=${DATA_DIR}`);
});
