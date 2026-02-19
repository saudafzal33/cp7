import { Router } from 'express';
import { z } from 'zod';
import jwt from 'jsonwebtoken';
import { db } from '../../storage/memory.db';

export const authRouter = Router();

const signupSchema = z.object({ email: z.string().email(), password: z.string().min(6) });
const loginSchema = z.object({ email: z.string().email(), password: z.string().min(6) });

function hash(pw: string) {
  return 'hash_' + Buffer.from(pw).toString('base64');
}

authRouter.post('/signup', (req, res) => {
  const body = signupSchema.safeParse(req.body);
  if (!body.success) return res.status(400).json({ error: body.error.flatten() });

  const exists = Array.from(db.users.values()).some(u => u.email === body.data.email);
  if (exists) return res.status(409).json({ error: 'Email already exists' });

  const id = `u_${Math.random().toString(36).slice(2, 10)}`;
  db.users.set(id, { id, email: body.data.email, passwordHash: hash(body.data.password), role: 'both', isVerified: false, rating: 0 });

  const token = jwt.sign({ sub: id }, process.env.JWT_SECRET || 'dev_secret', { expiresIn: '30d' });
  return res.json({ token });
});

authRouter.post('/login', (req, res) => {
  const body = loginSchema.safeParse(req.body);
  if (!body.success) return res.status(400).json({ error: body.error.flatten() });

  const user = Array.from(db.users.values()).find(u => u.email === body.data.email);
  if (!user) return res.status(401).json({ error: 'Invalid credentials' });
  if (user.passwordHash !== hash(body.data.password)) return res.status(401).json({ error: 'Invalid credentials' });

  const token = jwt.sign({ sub: user.id }, process.env.JWT_SECRET || 'dev_secret', { expiresIn: '30d' });
  return res.json({ token });
});
