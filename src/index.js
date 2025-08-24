const express = require('express');
const mongoose = require('./db');
const app = express();

app.get('/', (req, res) => {
  res.send('Aplicación Node.js + MongoDB funcionando en Docker');
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Servidor corriendo en http://localhost:${PORT}`);
});