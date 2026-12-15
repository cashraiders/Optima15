const status = document.getElementById("status");
const endpoint = new URL("/api/market", location.href);
endpoint.protocol = location.protocol === "https:" ? "wss:" : "ws:";

function connect() {
  const socket = new WebSocket(endpoint);
  socket.addEventListener("open", () => {
    socket.send(JSON.stringify({ type: "subscribe", version: 1 }));
  });
  socket.addEventListener("message", event => {
    const pulse = JSON.parse(event.data);
    if (pulse.type !== "market" || pulse.version !== 1) return;
    status.textContent = "Connected · Edition " + pulse.edition;
    for (const segment of ["budget", "sport", "collector"]) {
      const value = pulse[segment];
      document.getElementById(segment).textContent = (value > 0 ? "+" : "") + value + "%";
    }
    if (endpoint.protocol === "wss:") document.getElementById("settings").hidden = false;
  });
  socket.addEventListener("close", () => {
    status.textContent = "Feed unavailable. Reconnecting…";
    setTimeout(connect, 5000);
  });
}

const plist = '<?xml version="1.0" encoding="UTF-8"?><plist version="1.0"><dict><key>SocketURL</key><string>' +
  endpoint.href + '</string></dict></plist>';
document.getElementById("settings").href = URL.createObjectURL(new Blob([plist], { type: "application/xml" }));
connect();
