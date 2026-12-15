export const editionMilliseconds = 15 * 60 * 1000;

const sessions = [
  [7, -2, 0],
  [1, 8, -3],
  [-2, 0, 9],
  [4, 3, -1],
  [-3, 5, 6],
  [8, -4, 2],
  [0, 6, 3],
  [3, -2, 7],
  [5, 0, -3],
  [-1, 7, 4],
  [2, 3, 8]
];

export function marketSnapshot(now = Date.now()) {
  const edition = Math.floor(now / editionMilliseconds);
  const [budget, sport, collector] = sessions[edition % sessions.length];
  return { type: "market", version: 1, edition, budget, sport, collector };
}

export function acceptsSubscription(data, binary) {
  if (binary) return false;
  try {
    const request = JSON.parse(data.toString());
    return request?.type === "subscribe" && request?.version === 1;
  } catch {
    return false;
  }
}
