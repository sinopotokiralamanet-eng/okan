namespace OkanEArsivPortal.Core.Entities;

public sealed class Mukellef
{
    public long Id { get; set; }
    public string Kod { get; set; } = string.Empty;
    public string UnvanAdSoyad { get; set; } = string.Empty;
    public string VknTckn { get; set; } = string.Empty;
    public string? VergiDairesi { get; set; }
    public string? Email { get; set; }
    public string? Telefon { get; set; }
    public bool Aktif { get; set; } = true;
}
