const http = require('http');
// internal health on 8081 so ttyd owns 8080 for Railway public domain
const port = parseInt(process.env.HEALTH_PORT || '8081', 10);
const server = http.createServer((req, res) => {
  if (req.url === '/health' || req.url === '/') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({
      status: 'ok',
      service: 'rafzhost',
      uptime: Math.floor(process.uptime()),
      ts: new Date().toISOString()
    }));
    return;
  }
  res.writeHead(404);
  res.end('not found');
});
server.listen(port, '127.0.0.1', () => {
  console.log(`[rafz] health :${port}`);
});
