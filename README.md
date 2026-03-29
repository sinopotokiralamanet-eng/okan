# Okan Vural E-Arşiv Fatura Portalı

Bu depo, **muhasebeciler için veri kaybını önleyen** ve GİB portalı üzerinden manuel e-Arşiv kesim sürecini hızlandıran masaüstü yardımcı programının başlangıç iskeletini içerir.

## Bu sürümde neler var?
- Ürün kapsamı ve kırmızı çizgiler için mimari dokümanı.
- SQLite veritabanı şeması (taslak, kesim, doğrulama ve log akışları).
- Durum makinesi (Taslak → Kesim Aşamasında → Kesildi).
- C# tarafında domain katmanı için temel entity ve model dosyaları.

## Planlanan teknoloji
- **Platform:** C# .NET (Windows masaüstü)
- **GİB portalı gösterimi:** WebView2
- **Veritabanı:** SQLite
- **Dosya sistemi:** `Data/Database`, `Data/Invoices`, `Data/Backups`, `Data/Logs`

## Klasör yapısı
- `docs/architecture.md`: kapsam, modüller, iş akışı, güvenlik kuralları
- `database/schema.sql`: SQLite tabloları ve indeksler
- `src/OkanEArsivPortal.Core`: domain entity/model iskeleti

## Sonraki adımlar
1. Windows üzerinde .NET SDK ile WPF/WinForms kabuk uygulaması açmak.
2. WebView2 ile GİB portal panelini entegre etmek.
3. ZIP içinden XML/HTML ayrıştırma ve HTML→PDF üretim servisini eklemek.
4. Doğrulama servisi ile XML ana veri alanlarını PDF/HTML ile eşlemek.
5. Gönderim (mail/WhatsApp kontrollü) için kuyruk ve log mekanizmasını bağlamak.
