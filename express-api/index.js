const express = require("express");
const app = express();
const port = Number(process.env.PORT || 3000);
app.get("/health", (_req, res) => res.json({ status: "ok", runtime: "node-express" }));
app.get("/", (_req, res) => res.json({ message: "Hello from Express on Scalix Run" }));
app.listen(port, "0.0.0.0", () => console.log(`listening on 0.0.0.0:${port}`));
