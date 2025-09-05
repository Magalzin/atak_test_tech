using System.Text.Json;
using Microsoft.AspNetCore.WebUtilities;
using Microsoft.Extensions.Options;
using ApiScrapping.Models;
using ApiScrapping.Services.Interfaces;

namespace ApiScrapping.Infra.SerpApi;

public class SerpApiSearchClient : ISearchClient
{
    private readonly IHttpClientFactory _httpFactory;
    private readonly SerpApiOptions _opt;

    public SerpApiSearchClient(IHttpClientFactory httpFactory, IOptions<SerpApiOptions> options)
    {
        _httpFactory = httpFactory;
        _opt = options.Value;
    }

    public async Task<IReadOnlyList<SearchResult>> SearchAsync(SearchQuery query, CancellationToken ct = default)
    {
        var queryCount = Math.Clamp(query.Count <= 0 ? _opt.DefaultNum : query.Count, 1, 20);

        var queryString = new Dictionary<string, string?>
        {
            ["engine"] = _opt.Engine,
            ["q"] = query.Query,
            ["hl"] = _opt.Hl,
            ["gl"] = _opt.Gl,
            ["num1"] = queryCount.ToString(),
            ["api_key"] = _opt.ApiKey
        };

        var url = QueryHelpers.AddQueryString("search.json", queryString);

        var client = _httpFactory.CreateClient("SerpApi");
        var response = await client.GetAsync(url, HttpCompletionOption.ResponseHeadersRead, ct);

        if (!response.IsSuccessStatusCode)
        {
            var body = await response.Content.ReadAsStringAsync(ct);
            throw new HttpRequestException($"HTTP {(int)response.StatusCode}: {body}");
        }

        var json = await response.Content.ReadAsStringAsync(ct);

        // Caso a API devolva {"error": "..."}
        var doc = JsonDocument.Parse(json);
        if (doc.RootElement.TryGetProperty("error", out var err))
            throw new InvalidOperationException(err.GetString());

        if (!doc.RootElement.TryGetProperty("organic_results", out var resultArray) ||
            resultArray.ValueKind != JsonValueKind.Array)
        {
            return Array.Empty<SearchResult>();
        }

        var list = new List<SearchResult>(queryCount);

        foreach (var item in resultArray.EnumerateArray())
        {
            string title = item.TryGetProperty("title", out var t) ? t.GetString() : null;
            string link  = item.TryGetProperty("link", out var l) ? l.GetString() : null;

            if (!string.IsNullOrWhiteSpace(title) && !string.IsNullOrWhiteSpace(link))
            {
                list.Add(new SearchResult(title, link));
                if (list.Count >= queryCount) break;
            }
        }

        return list;
    }
}