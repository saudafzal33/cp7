import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import dotenv from 'dotenv';
import http from 'http';
import { WebSocketServer } from 'ws';
import { authRouter } from './modules/auth/auth.router';
import { db } from './storage/memory.db';

dotenv.config();
const app = express();
app.use(helmet());
app.use(cors());
app.use(express.json());

app.get('/health', (_, res) => res.json({ ok: true }));
app.use('/api/v1/auth', authRouter);

const server = http.createServer(app);
const wss = new WebSocketServer({ server, path: '/ws' });

type ClientMeta = { userId: string; joinedThreads: Set<string>; trackingRides: Set<string> };
const meta = new WeakMap<any, ClientMeta>();

function broadcast(filter: (m: ClientMeta) => boolean, payload: any) {
  const msg = JSON.stringify(payload);
  wss.clients.forEach((c: any) => {
    if (c.readyState !== 1) return;
    const m = meta.get(c);
    if (!m) return;
    if (filter(m)) c.send(msg);
  });
}

wss.on('connection', (ws) => {
  const userId = 'u_demo';
  meta.set(ws, { userId, joinedThreads: new Set(), trackingRides: new Set() });

  ws.on('message', (raw) => {
    let data: any;
    try { data = JSON.parse(String(raw)); } catch { return; }
    const m = meta.get(ws);
    if (!m) return;

    if (data.type === 'chat_join') {
      m.joinedThreads.add(String(data.threadId));
      if (!db.chats.has(String(data.threadId))) db.chats.set(String(data.threadId), { threadId: String(data.threadId), messages: [] });
      return;
    }

    if (data.type === 'chat_send') {
      const threadId = String(data.threadId);
      const text = String(data.text || '').slice(0, 1000);
      const thread = db.chats.get(threadId) || { threadId, messages: [] };
      const msgObj = { from: m.userId, text, ts: new Date().toISOString() };
      thread.messages.push(msgObj);
      db.chats.set(threadId, thread);
      broadcast(mm => mm.joinedThreads.has(threadId), { type: 'chat_message', threadId, from: msgObj.from, text: msgObj.text, ts: msgObj.ts });
      return;
    }

    if (data.type === 'track_subscribe') {
      m.trackingRides.add(String(data.rideId));
      return;
    }

    if (data.type === 'driver_location_update') {
      const rideId = String(data.rideId);
      const lat = Number(data.lat);
      const lng = Number(data.lng);
      broadcast(mm => mm.trackingRides.has(rideId), { type: 'driver_location', rideId, lat, lng, ts: new Date().toISOString() });
      return;
    }
  });
});

const port = Number(process.env.PORT || 8080);
server.listen(port, () => console.log(`PakPool backend HTTP+WS on :${port}`));
