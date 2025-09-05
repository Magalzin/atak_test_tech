namespace ApiScrapping.Infra.SerpApi;


public class SerpApiOptions
{
    public string ApiKey { get; set; } = "856ee434ad93443d3f03f5cea571da670e5aeefdbb55eda64b41a9c68af69a91";
    public string Engine { get; set; } = "google";
    public string Hl { get; set; } = "pt-BR";
    public string Gl { get; set; } = "br";
    public int DefaultNum { get; set; } = 10;
}