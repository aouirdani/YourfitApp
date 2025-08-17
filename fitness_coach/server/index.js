import express from 'express';
import cors from 'cors';
import { v4 as uuid } from 'uuid';
import fs from 'fs';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

const app = express();
app.use(cors());
app.use(express.json());

const PORT = process.env.PORT || 3000;
const prefix = '/api';

// Load seed data
const seedPath = join(__dirname, 'data', 'seed.json');
const db = JSON.parse(fs.readFileSync(seedPath, 'utf-8'));

// In-memory token storage
const tokens = new Map(); // accessToken -> userId
const refresh = new Map(); // refreshToken -> userId

function makeTokens(userId) {
  const accessToken = 'dev-' + uuid();
  const refreshToken = 'devr-' + uuid();
  tokens.set(accessToken, userId);
  refresh.set(refreshToken, userId);
  return { accessToken, refreshToken };
}

function auth(req, res, next) {
  const h = req.headers.authorization || '';
  const token = h.startsWith('Bearer ') ? h.slice(7) : null;
  if (!token || !tokens.has(token)) {
    return res.status(401).json({ message: 'Unauthorized' });
  }
  req.userId = tokens.get(token);
  next();
}

// Health check
app.get(prefix + '/health', (req, res) => {
  res.json({ status: 'ok', timestamp: new Date().toISOString() });
});

// Auth endpoints
app.post(prefix + '/auth/register', (req, res) => {
  const { email, password, username } = req.body || {};
  
  if (!email || !password) {
    return res.status(400).json({ message: 'Email and password are required' });
  }
  
  const exists = db.users.find(u => u.email === email);
  if (exists) {
    return res.status(409).json({ message: 'User already exists' });
  }
  
  const user = {
    id: uuid(),
    email,
    username: username || email.split('@')[0],
    createdAt: new Date().toISOString(),
    updatedAt: new Date().toISOString()
  };
  
  db.users.push(user);
  const t = makeTokens(user.id);
  
  console.log(`New user registered: ${user.email}`);
  
  return res.json({ ...t, user });
});

app.post(prefix + '/auth/login', (req, res) => {
  const { email, password } = req.body || {};
  
  if (!email || !password) {
    return res.status(400).json({ message: 'Email and password are required' });
  }
  
  // In mock, password is not checked - any password works
  let user = db.users.find(u => u.email === email);
  
  // If user doesn't exist, use the first user or create a demo user
  if (!user) {
    if (db.users.length > 0) {
      user = db.users[0];
    } else {
      return res.status(401).json({ message: 'Invalid credentials' });
    }
  }
  
  const t = makeTokens(user.id);
  
  console.log(`User logged in: ${user.email}`);
  
  return res.json({ ...t, user });
});

app.get(prefix + '/auth/me', auth, (req, res) => {
  const user = db.users.find(u => u.id === req.userId);
  
  if (!user) {
    return res.status(404).json({ message: 'User not found' });
  }
  
  return res.json(user);
});

// Workouts endpoints
app.get(prefix + '/workouts', (req, res) => {
  console.log('Fetching workouts');
  res.json(db.workouts);
});

app.get(prefix + '/workouts/:id', (req, res) => {
  const workout = db.workouts.find(w => w.id === req.params.id);
  
  if (!workout) {
    return res.status(404).json({ message: 'Workout not found' });
  }
  
  res.json(workout);
});

app.post(prefix + '/workout-logs', auth, (req, res) => {
  const { workoutId, durationSec, timestamp, notes } = req.body || {};
  
  if (!workoutId || !durationSec) {
    return res.status(400).json({ message: 'workoutId and durationSec are required' });
  }
  
  const log = {
    id: uuid(),
    userId: req.userId,
    workoutId,
    durationSec,
    timestamp: timestamp || new Date().toISOString(),
    notes,
    createdAt: new Date().toISOString()
  };
  
  db.workoutLogs.push(log);
  
  console.log(`Workout logged: ${log.id}`);
  
  res.status(201).json(log);
});

// Plans endpoints
app.get(prefix + '/plans/active', auth, (req, res) => {
  console.log('Fetching active plan');
  res.json(db.activePlan);
});

app.put(prefix + '/plans/active', auth, (req, res) => {
  db.activePlan = req.body;
  console.log('Active plan updated');
  res.json(db.activePlan);
});

// Error handling
app.use((err, req, res, next) => {
  console.error('Error:', err);
  res.status(500).json({ message: 'Internal server error' });
});

// 404 handler
app.use((req, res) => {
  res.status(404).json({ message: 'Endpoint not found' });
});

// Start server
app.listen(PORT, () => {
  console.log(`
🚀 Mock Fitness API Server Running
📍 URL: http://localhost:${PORT}${prefix}
📝 Endpoints:
   - POST ${prefix}/auth/register
   - POST ${prefix}/auth/login
   - GET  ${prefix}/auth/me
   - GET  ${prefix}/workouts
   - GET  ${prefix}/workouts/:id
   - POST ${prefix}/workout-logs
   - GET  ${prefix}/plans/active
   - PUT  ${prefix}/plans/active
   - GET  ${prefix}/health
  `);
});