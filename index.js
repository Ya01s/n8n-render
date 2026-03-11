const express = require('express');
const axios = require('axios');
const cron = require('node-cron');

const app = express();

const PORT = process.env.PORT || 3000;
const SELF_URL = process.env.SELF_URL || `http://localhost:${PORT}`;

let lastPing = null;

app.get('/ping', (req, res) => {
    res.json({
        service: 'n8n',
        status: 'alive',
        lastPing,
        time: new Date()
    });
});

cron.schedule('*/14 * * * *', async () => {
    try {
        await axios.get(`${SELF_URL}/ping`);
        lastPing = new Date();

        console.log("Ping Success", lastPing);
    }
    catch (err) {
        console.error("Ping Failed", err.message);
    }
});


app.listen(PORT, () => {
    console.log(`Server is running on port ${PORT}`);
});