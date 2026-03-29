using OkanEArsivPortal.Core.Enums;

namespace OkanEArsivPortal.Core.Entities;

public sealed class Fatura
{
    public long Id { get; set; }
    public long MukellefId { get; set; }
    public FaturaDurumu Durum { get; set; } = FaturaDurumu.Taslak;
    public string? FaturaNo { get; set; }
    public string? Uuid { get; set; }
    public DateTime? FaturaTarihi { get; set; }
    public decimal GenelToplam { get; set; }
    public string? XmlYolu { get; set; }
    public string? HtmlYolu { get; set; }
    public string? PdfYolu { get; set; }
    public bool DogrulamaBasarili { get; set; }
    public string? DogrulamaMesaji { get; set; }
}
