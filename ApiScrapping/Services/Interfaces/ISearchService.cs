using ApiScrapping.Models;

namespace ApiScrapping.Services.Interfaces;

public interface ISearchService
{
    Task<IReadOnlyList<SearchResult>> SearchAsync(string query, int count, CancellationToken ct = default);
}