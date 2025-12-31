const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

app.get('/', (req, res) => {
  res.send(`Hello from DevSecOps App! Environment: ${process.env.NODE_ENV || 'development'}`);
});

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'UP', timestamp: new Date() });
});

app.listen(port, () => {
    console.log(`App running on port ${port}`);
});
