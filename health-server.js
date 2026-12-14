// Health endpoint for Railway
const http = require('http');
const port = parseInt(process.env.PORT || '8080', 10);
const server = http.createServer((req, res) => {
  if (req.url === '/health' || req.url === '/') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({
      status: 'ok',
      service: 'rafzhost',
      uptime: process.uptime(),
      ts: new Date().toISOString()
    }));
    return;
  }
  res.writeHead(404);
  res.end('not found');
});
server.listen(port, '0.0.0.0', () => {
  console.log(`[rafzhost] health on :${port}`);
});
