import { createServer } from "node:http";
import { WebSocket, WebSocketServer } from "ws";
import { acceptsSubscription, marketSnapshot } from "./market.mjs";

function sendJSON(response, status, body) {
  response.writeHead(status, { "content-type": "application/json", "cache-control": "no-store" });
  response.end(JSON.stringify(body));
}

export function createMarketServer({ clock = Date.now, interval = 20000 } = {}) {
  const server = createServer((request, response) => {
    if (request.method !== "GET") return sendJSON(response, 405, { error: "Use GET" });
    const path = request.url.split("?")[0];
    if (path === "/api/health") return sendJSON(response, 200, { service: "Lotline Market Desk", version: 1 });
    if (path === "/api/snapshot") return sendJSON(response, 200, marketSnapshot(clock()));
    if (path === "/api/market") return sendJSON(response, 426, { error: "WebSocket upgrade required" });
    sendJSON(response, 404, { error: "Unknown route" });
  });
  const feed = new WebSocketServer({ noServer: true, maxPayload: 512, perMessageDeflate: false });

  server.on("upgrade", (request, socket, head) => {
    if (request.url.split("?")[0] !== "/api/market") {
      socket.end("HTTP/1.1 404 Not Found\r\nConnection: close\r\n\r\n");
      return;
    }
    feed.handleUpgrade(request, socket, head, client => feed.emit("connection", client));
  });
  feed.on("connection", client => {
    let active = false;
    const subscribeDeadline = setTimeout(() => client.close(1008, "Subscription timeout"), 12000);
    subscribeDeadline.unref();
    const timer = setInterval(() => {
      if (active && client.readyState === WebSocket.OPEN) {
        client.send(JSON.stringify(marketSnapshot(clock())));
      }
    }, interval);
    timer.unref();
    client.on("message", (data, binary) => {
      if (active || !acceptsSubscription(data, binary)) {
        client.close(1008, "Unsupported subscription");
        return;
      }
      clearTimeout(subscribeDeadline);
      active = true;
      client.send(JSON.stringify(marketSnapshot(clock())));
    });
    client.on("error", () => client.terminate());
    client.once("close", () => {
      clearInterval(timer);
      clearTimeout(subscribeDeadline);
    });
  });
  server.on("close", () => feed.close());
  return server;
}

export default createMarketServer();
export const config = { path: "/api/*" };
