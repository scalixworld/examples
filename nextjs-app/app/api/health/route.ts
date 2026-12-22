export async function GET() {
  return Response.json({ status: "ok", runtime: "scalix-run" });
}
