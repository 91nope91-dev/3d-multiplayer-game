const express = require('express');
const app = express();
const http = require('http').createServer(app);
const io = require('socket.io')(http);
const path = require('path');
const os = require('os');

const PORT = process.env.PORT || 3000;
const HOST = process.env.HOST || '0.0.0.0';

// Serve static files
app.use(express.static('public'));

// Store connected players
const players = {};

io.on('connection', (socket) => {
  console.log(`Player connected: ${socket.id}`);
  
  // Initialize new player
  players[socket.id] = {
    id: socket.id,
    position: { x: 0, y: 1, z: 0 },
    rotation: { x: 0, y: 0, z: 0 },
    color: `hsl(${Math.random() * 360}, 70%, 50%)`
  };
  
  // Send current players to new player
  socket.emit('currentPlayers', players);
  
  // Notify other players about new player
  socket.broadcast.emit('newPlayer', players[socket.id]);
  
  // Handle player movement
  socket.on('playerMovement', (movementData) => {
    if (players[socket.id]) {
      players[socket.id].position = movementData.position;
      players[socket.id].rotation = movementData.rotation;
      
      // Broadcast to other players
      socket.broadcast.emit('playerMoved', {
        id: socket.id,
        position: movementData.position,
        rotation: movementData.rotation
      });
    }
  });
  
  // Handle disconnection
  socket.on('disconnect', () => {
    console.log(`Player disconnected: ${socket.id}`);
    delete players[socket.id];
    io.emit('playerDisconnected', socket.id);
  });
});

// Get local network IP
function getLocalIP() {
  const interfaces = os.networkInterfaces();
  for (const name of Object.keys(interfaces)) {
    for (const iface of interfaces[name]) {
      // Skip internal and non-IPv4 addresses
      if (iface.family === 'IPv4' && !iface.internal) {
        return iface.address;
      }
    }
  }
  return 'localhost';
}

http.listen(PORT, HOST, () => {
  const localIP = getLocalIP();
  console.log('\n====================================');
  console.log('  3D Multiplayer Game Server');
  console.log('====================================\n');
  
  if (process.env.RENDER || process.env.RAILWAY_ENVIRONMENT || process.env.FLY_APP_NAME) {
    console.log('🌐 Production server running!');
    console.log(`Port: ${PORT}`);
  } else {
    console.log(`Local access:    http://localhost:${PORT}`);
    console.log(`Network access:  http://${localIP}:${PORT}`);
    console.log('\n📱 For LAN play: Share the network URL with friends on the same WiFi');
    console.log('🌐 For online play:');
    console.log('   1. Forward port 3000 in your router settings');
    console.log('   2. Find your public IP at: https://whatismyipaddress.com');
    console.log('   3. Share: http://YOUR_PUBLIC_IP:3000');
  }
  console.log('\n✅ Server ready for connections!\n');
});
