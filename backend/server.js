import express from 'express';
import cors from 'cors';

const app = express();
app.use(cors());
app.use(express.json());

let rooms = [
  { id: 'room-1', name: 'Friends Lounge', topic: 'Meet new friends', members: 8, capacity: 12, language: 'English' },
  { id: 'room-2', name: 'Music & Chill', topic: 'Songs and chatting', members: 5, capacity: 12, language: 'Hindi' },
  { id: 'room-3', name: 'Game Night', topic: 'Party games', members: 10, capacity: 12, language: 'English' }
];

app.get('/health', (_req, res) => res.json({ status: 'ok', app: 'PlayVibe API' }));
app.get('/api/rooms', (_req, res) => res.json({ rooms }));

app.post('/api/rooms', (req, res) => {
  const { name, topic = 'Chat', capacity = 12 } = req.body ?? {};
  if (!name || typeof name !== 'string' || !name.trim()) {
    return res.status(400).json({ error: 'Room name is required' });
  }
  const room = {
    id: `room-${Date.now()}`,
    name: name.trim(),
    topic: String(topic),
    members: 1,
    capacity: Math.max(2, Math.min(Number(capacity) || 12, 12)),
    language: 'English'
  };
  rooms.unshift(room);
  res.status(201).json({ room });
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`PlayVibe API listening on port ${port}`));
