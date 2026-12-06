
const express = require("express");
const cors = require("cors");

const app = express();
const PORT = 5000;

app.use(cors({
  origin: [
    "http://localhost:5173",
    "http://localhost:8080"
  ]
}));

app.use(express.json());

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "UP",
    message: "NovaPay backend is running"
  });
});

// Start server only when this file is run directly
if (require.main === module) {
  app.listen(PORT, () => {
    console.log(`NovaPay backend running on port ${PORT}`);
  });
}

module.exports = app;
