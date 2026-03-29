namespace OkanEArsivPortal.Core.Models;

public sealed class FaturaDogrulamaSonucu
{
    public bool Basarili { get; init; }
    public List<string> Hatalar { get; init; } = new();

    public string OzetMesaj()
    {
        if (Basarili)
        {
            return "Doğrulama başarılı.";
        }

        return $"Doğrulama hatalı ({Hatalar.Count}): {string.Join(" | ", Hatalar)}";
    }
}
