// Plays automatio.ai for the tests: one key works, the first look finds the question still running.
// The answers are ones the real agent wrote. node stand-in.mjs <file for the calls>
import fs from "node:fs";
import http from "node:http";

const read = (name) => fs.readFileSync(new URL(name, import.meta.url), "utf8");
const looks = {};
let asked = 0;
http.createServer((request, response) => {
  let body = "";
  request.on("data", (part) => (body += part));
  request.on("end", () => {
    const key = (request.headers.authorization ?? "").replace("Bearer ", "");
    fs.appendFileSync(process.argv[2], `${JSON.stringify({ method: request.method, url: request.url, agent: request.headers["user-agent"], key, body: body && JSON.parse(body) })}\n`);
    const send = (status, value) => response.writeHead(status, { "content-type": "application/json" }).end(JSON.stringify(value));
    if (key !== "test-key") return send(401, { error: "Invalid API key" });
    if (request.method === "POST") return send(202, { jobId: `${JSON.parse(body).goal.includes("kind json") ? "table" : "text"}-${++asked}`, status: "running" });
    looks[request.url] = (looks[request.url] ?? 0) + 1;
    const jobId = request.url.split("/").at(-1);
    if (looks[request.url] === 1) return send(200, { jobId, status: "running" });
    if (looks[request.url] === 2) return send(502, { error: "One lost look" });
    send(200, { jobId, status: "completed", result: read(jobId.startsWith("table") ? "table.txt" : "text.txt") });
  });
}).listen(8099, "127.0.0.1");
