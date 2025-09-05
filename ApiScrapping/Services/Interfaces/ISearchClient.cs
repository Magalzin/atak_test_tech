using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;
using ApiScrapping.Models;

namespace ApiScrapping.Services.Interfaces;

public interface ISearchClient
{
    Task<IReadOnlyList<SearchResult>> SearchAsync(SearchQuery query, CancellationToken ct = default);
}