const http = require('http');
const net = require('net');
const { spawn } = require('child_process');

const publicPort = parseInt(process.env.PORT || '8080', 10);
const termPort = 7681;
const key = process.env.ACCESS_KEY || process.env.ROOT_PASSWORD || 'rafz';

// start ttyd on internal port (no auth header complexity; gate via our proxy basic check optional)
const ttyd = spawn('/usr/local/bin/ttyd', [
  '--port', String(termPort),
  '--writable',
  '-t', 'titleFixed=RafzHost',
  '-t', 'fontSize=15',
  'bash', '-l'
], { stdio: 'ignore' });
ttyd.on('exit', (c) => console.log('[rafz] ttyd exit', c));

function proxy(req, res) {
  const opts = {
    hostname: '127.0.0.1',
    port: termPort,
    path: req.url,
    method: req.method,
    headers: { ...req.headers, host: '127.0.0.1:' + termPort }
  };
  const p = http.request(opts, (pr) => {
    res.writeHead(pr.statusCode || 502, pr.headers);
    pr.pipe(res);
  });
  p.on('error', () => {
    res.writeHead(502);
    res.end('terminal unavailable');
  });
  req.pipe(p);
}

const server = http.createServer((req, res) => {
  if (req.url === '/health') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ status: 'ok', service: 'rafzhost', uptime: Math.floor(process.uptime()) }));
    return;
  }
  // very light gate: require Authorization basic root:key OR query k=
  const auth = req.headers.authorization || '';
  let ok = false;
  if (auth.startsWith('Basic ')) {
    try {
      const dec = Buffer.from(auth.slice(6), 'base64').toString();
      if (dec === 'root:' + key || dec === 'rafz:' + key) ok = true;
    } catch (_) {}
  }
  if (!ok) {
    res.writeHead(401, {
      'WWW-Authenticate': 'Basic realm="RafzHost"',
      'Content-Type': 'text/plain'
    });
    res.end('Auth required');
    return;
  }
  proxy(req, res);
});

server.on('upgrade', (req, socket, head) => {
  const auth = req.headers.authorization || '';
  let ok = false;
  if (auth.startsWith('Basic ')) {
    try {
      const dec = Buffer.from(auth.slice(6), 'base64').toString();
      if (dec === 'root:' + key || dec === 'rafz:' + key) ok = true;
    } catch (_) {}
  }
  if (!ok) {
    socket.write('HTTP/1.1 401 Unauthorized\r\nWWW-Authenticate: Basic realm="RafzHost"\r\n\r\n');
    socket.destroy();
    return;
  }
  const upstream = net.connect(termPort, '127.0.0.1', () => {
    const lines = [
      req.method + ' ' + req.url + ' HTTP/1.1',
      'Host: 127.0.0.1:' + termPort,
      'Connection: Upgrade',
      'Upgrade: websocket'
    ];
    for (const [k, v] of Object.entries(req.headers)) {
      if (['host', 'connection', 'upgrade'].includes(k.toLowerCase())) continue;
      lines.push(k + ': ' + v);
    }
    lines.push('', '');
    upstream.write(lines.join('\r\n'));
    if (head && head.length) upstream.write(head);
    upstream.pipe(socket);
    socket.pipe(upstream);
  });
  upstream.on('error', () => socket.destroy());
  socket.on('error', () => upstream.destroy());
});

server.listen(publicPort, '0.0.0.0', () => {
  console.log('[rafz] public :' + publicPort);
});
