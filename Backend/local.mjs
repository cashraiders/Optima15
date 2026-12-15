import server from "./netlify/server/index.mjs";

const port = Number(process.env.PORT ?? 41783);
server.listen(port, "127.0.0.1", () => {
  console.log(`Lotline Market Desk is listening at ws://127.0.0.1:${server.address().port}/api/market`);
});
