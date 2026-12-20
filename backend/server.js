import express from 'express';
import cors from 'cors';
import fs from 'node:fs';
import path from 'node:path';

const app = express();
app.use(cors());
app.use(express.json());

const dataDir = path.join(process.cwd(), 'backend', 'data');
const dataFile = path.join(dataDir, 'wallets.json');

fs.mkdirSync(dataDir, { recursive: true });

let data = { users: {}, gifts: [] };

if (fs.existsSync(dataFile)) {
  data = JSON.parse(fs.readFileSync(dataFile, 'utf8'));
}

function saveData() {
  fs.writeFileSync(dataFile, JSON.stringify(data, null, 2));
}

let rooms = [
  { id: 'room-1', name: 'Friends Lounge', topic: 'Meet new friends', members: 8, capacity: 12, language: 'English' },
  { id: 'room-2', name: 'Music & Chill', topic: 'Songs and chatting', members: 5, capacity: 12, language: 'Hindi' },
  { id: 'room-3', name: 'Game Night', topic: 'Party games', members: 10, capacity: 12, language: 'English' }
];

app.get('/health', (_req, res) => {
  res.json({ status: 'ok', app: 'PlayVibe API' });
});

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

// Demo account creation. Real authentication will be added later.
app.post('/api/users', (req, res) => {
  const { name } = req.body ?? {};

  if (!name || typeof name !== 'string' || !name.trim()) {
    return res.status(400).json({ error: 'Name is required' });
  }

  const id = `user-${Date.now()}-${Math.floor(Math.random() * 10000)}`;

  data.users[id] = {
    id,
    name: name.trim(),
    coins: 1000,
    charms: 0
  };

  saveData();
  res.status(201).json({ user: data.users[id] });
});

// Get user's wallet and charm balance
app.get('/api/users/:id/wallet', (req, res) => {
  const user = data.users[req.params.id];

  if (!user) {
    return res.status(404).json({ error: 'User not found' });
  }

  res.json({
    userId: user.id,
    coins: user.coins,
    charms: user.charms
  });
});

// Send a Rose: 5 Coins deducted, 1 Charm awarded
app.post('/api/gifts/rose', (req, res) => {
  const { senderId, receiverId } = req.body ?? {};

  const sender = data.users[senderId];
  const receiver = data.users[receiverId];

  if (!sender || !receiver) {
    return res.status(404).json({ error: 'Sender or receiver not found' });
  }

  if (senderId === receiverId) {
    return res.status(400).json({ error: 'Cannot send a gift to yourself' });
  }

  if (sender.coins < 5) {
    return res.status(400).json({ error: 'Not enough Coins' });
  }

  sender.coins -= 5;
  receiver.charms += 1;

  const gift = {
    id: `gift-${Date.now()}`,
    type: 'Rose',
    senderId,
    receiverId,
    coins: 5,
    charmsAwarded: 1,
    createdAt: new Date().toISOString()
  };

  data.gifts.push(gift);
  saveData();

  res.json({
    message: 'Rose sent successfully!',
    gift,
    senderCoins: sender.coins,
    receiverCharms: receiver.charms
  });
});

// Gift history for a user
app.get('/api/users/:id/gifts', (req, res) => {
  const userId = req.params.id;

  if (!data.users[userId]) {
    return res.status(404).json({ error: 'User not found' });
  }

  const gifts = data.gifts.filter(
    gift => gift.senderId === userId || gift.receiverId === userId
  );

  res.json({ gifts });
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`PlayVibe API listening on port ${port}`));
