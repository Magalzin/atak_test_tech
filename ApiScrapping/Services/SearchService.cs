using ApiScrapping.Models;   
using ApiScrapping.Services.Interfaces;   

namespace ApiScrapping.Services;

public class SearchService : ISearchService
{
    private readonly ISearchClient _client;

    public SearchService(ISearchClient client)
    {
        _client = client;
    }

    public Task<IReadOnlyList<SearchResult>> SearchAsync(string query, int count, CancellationToken ct = default)
    {
        if (string.IsNullOrWhiteSpace(query))
            throw new ArgumentException("query é obrigatória.", nameof(query));

        var clamped = Math.Clamp(count <= 0 ? 10 : count, 1, 20);
        return _client.SearchAsync(new SearchQuery(query, clamped), ct);
    }
}