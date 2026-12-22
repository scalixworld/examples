const port = Number(process.env.PORT ?? 8080);
Bun.serve({
  hostname: "0.0.0.0",
  port,
  fetch(req) {
    const url = new URL(req.url);
    if (url.pathname === "/health") return Response.json({ status: "ok", runtime: "bun" });
    return Response.json({ message: "Hello from Bun on Scalix Run" });
  },
});
