const { spawn } = require('child_process');

const express = spawn('node', ['index.js'], { stdio: 'inherit' });
const n8n = spawn('n8n', [], { stdio: 'inherit' });

express.on('exit', (code) => {
    console.error(`express exited with code ${code}`);
    process.exit(code);
});

n8n.on('exit', (code) => {
    console.error(`n8n exited with code ${code}`);
    process.exit(code);
});