import { Hono } from 'hono';

const app = new Hono();

app.get('/', (c) => {
  return c.json({
    status: 'berhasil',
    aplikasi: 'GudangPro',
    pesan: 'Backend Hono aktif!'
  });
});

app.get('/api/barang', async (c) => {
  const { results } = await c.env.DB
    .prepare('SELECT * FROM barang')
    .all();

  return c.json(results);
});

export default app;