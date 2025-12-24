const express = require('express');
const mysql = require('mysql2/promise');
require('dotenv').config();

const app = express();
app.use(express.json());

const pool = mysql.createPool({
  host: process.env.DB_HOST || 'db',
  user: process.env.DB_USER || 'appuser',
  password: process.env.DB_PASSWORD || 'apppassword123',
  database: process.env.DB_NAME || 'attractions_db'
});

app.get('/health', (req, res) => {
  res.json({ status: 'ok' });
});

app.get('/attractions', async (req, res) => {
  const [rows] = await pool.query("SELECT * FROM attraction");
  res.json(rows);
});

app.listen(3001, () => {
  console.log("API running on port 3001");
});