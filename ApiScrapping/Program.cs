using System.Net;

using System.Net.Http.Headers;
using ApiScrapping.Infra.SerpApi;
using ApiScrapping.Models;
using ApiScrapping.Services;
using ApiScrapping.Services.Interfaces;

var builder = WebApplication.CreateBuilder(args);
//  config para puxar em qualquer device localmente
builder.WebHost.ConfigureKestrel(o => o.Listen(IPAddress.Any, 5021));
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

builder.Services.Configure<SerpApiOptions>(builder.Configuration.GetSection("SerpApi"));

builder.Services.AddHttpClient("SerpApi", client =>
{
    client.BaseAddress = new Uri("https://serpapi.com/");
    client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
});

builder.Services.AddScoped<ISearchClient, SerpApiSearchClient>();
builder.Services.AddScoped<ISearchService, SearchService>();

builder.Services.AddCors(o =>
{
    o.AddPolicy("Dev", p => p
        .SetIsOriginAllowed(origin =>
        {
            var u = new Uri(origin);
            return u.IsLoopback || u.Host.EndsWith(".local");
        })
        .AllowAnyHeader()
        .AllowAnyMethod()
    );
});

var app = builder.Build();
app.UseCors("Dev");

app.Use(async (context, next) =>
{
    if (context.Request.Method == "OPTIONS")
        context.Response.Headers.Append("Access-Control-Allow-Private-Network", "true");
    await next();
});


if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI(o =>
    {
        o.SwaggerEndpoint("/swagger/v1/swagger.json", "v1");
        o.RoutePrefix = string.Empty;
    });
}


app.MapGet("/search", async (string query, int count, ISearchService service, CancellationToken ct) =>
{
    try
    {
        var data = await service.SearchAsync(query, count, ct);
        return Results.Ok(data);
    }
    catch (ArgumentException ex)
    {
        return Results.BadRequest(new { error = ex.Message });
    }
    catch (Exception ex)
    {
        // simples e direto
        return Results.Problem(title: "Erro ao consultar provedor", detail: ex.Message, statusCode: 502);
    }
})
.WithTags("Search")
.Produces<IReadOnlyList<SearchResult>>(200)
.Produces(400)
.Produces(502);

app.Run();