const { Client } = require('pg');
require('dotenv').config();

// Используем DATABASE_URL из переменных окружения
const client = new Client({
  connectionString: process.env.DATABASE_URL,
  ssl: { rejectUnauthorized: false } // обязательно для Render
});

client.connect()
  .then(() => console.log('✅ Connected to PostgreSQL database'))
  .catch(err => console.error('❌ Connection error', err.stack));

module.exports = client;
