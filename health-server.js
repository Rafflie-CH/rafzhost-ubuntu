const http = require('http');
const port = parseInt(process.env.PORT || '8080', 10);
const sshPort = process.env.SSH_PORT || '2222';
const server = http.createServer((req, res) => {
  if (req.url === '/health' || req.url === '/') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({
      status: 'ok',
      ssh_port: Number(sshPort),
      node: process.version,
      ts: new Date().toISOString()
    }));
    return;
  }
  res.writeHead(404);
  res.end('not found');
});
server.listen(port, '0.0.0.0');
