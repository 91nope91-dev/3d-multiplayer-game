# 3D Online Multiplayer Game

A real-time 3D multiplayer game built with Three.js and Socket.io.

🌐 **Want it on a real domain?** See [DEPLOYMENT.md](DEPLOYMENT.md) for step-by-step instructions!

## Features

- 3D graphics powered by Three.js
- Real-time multiplayer with Socket.io
- Player movement and synchronization
- Modern, responsive UI

## Setup

### Quick Start (Windows)

Simply double-click `start.bat` to install dependencies and start the server!

### Manual Setup

1. Install dependencies:
```bash
npm install
```

2. Start the server:
```bash
npm start
```

3. Open your browser and navigate to the URL shown in the console

## Playing Online

### LAN (Same WiFi Network)
- Start the server with `start.bat` or `npm start`
- Note the "Network access" URL from the console (e.g., `http://192.168.1.100:3000`)
- Share this URL with friends on the same WiFi network

### Internet (Play with anyone)
1. **Port Forward**: Log into your router and forward port 3000 to your computer's local IP
2. **Find Public IP**: Visit https://whatismyipaddress.com
3. **Share URL**: Give friends your URL: `http://YOUR_PUBLIC_IP:3000`
4. **Firewall**: Make sure Windows Firewall allows Node.js connections

**Note**: Keep the server running while playing. Your computer must stay on and connected to the internet.

## Controls

- **W/A/S/D** or **Arrow Keys**: Move your player
- **Mouse**: Look around (click to enable)
- **Space**: Jump

## How It Works

- The server manages all connected players and broadcasts position updates
- Each client renders the 3D scene and sends input to the server
- Player positions are synchronized in real-time across all clients
