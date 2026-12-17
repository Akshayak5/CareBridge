const path = require("path");
const express = require("express");

const app = express();
app.use(express.json());

// Serve the HTML, CSS and JS frontend
app.use(express.static(path.join(__dirname, "..", "..", "frontend")));

// Routes
app.get("/api/health", (req, res) => {
  res.json({ status: "UP", app: "CareBridge" });
});

module.exports = app;
