var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
var port = Environment.GetEnvironmentVariable("PORT") ?? "8080";

app.MapGet("/health", () => Results.Json(new { status = "ok", runtime = "dotnet8" }));
app.MapGet("/", () => Results.Json(new { message = "Hello from .NET 8 on Scalix Run" }));

app.Run($"http://0.0.0.0:{port}");
