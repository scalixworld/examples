import { serve } from "@hono/node-server";
import { Hono } from "hono";

const app = new Hono();
app.get("/health", (c) => c.json({ status: "ok", runtime: "hono" }));
app.get("/", (c) => c.json({ message: "Hello from Hono on Scalix Run" }));

const port = Number(process.env.PORT || 3000);
serve({ fetch: app.fetch, hostname: "0.0.0.0", port });
