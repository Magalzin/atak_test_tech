namespace ApiScrapping.Models;

public record SearchQuery(string Query, int Count = 10);
public record SearchResult(string Title, string Url);

