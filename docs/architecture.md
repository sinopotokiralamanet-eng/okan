# Mimari Tasarım (v0.1)

## 1) Kapsam
Bu uygulama yalnızca **giden (kesilen) e-Arşiv faturalar** için tasarlanır. Gelen fatura yönetimi kapsam dışıdır.

### Kırmızı çizgiler
- Kalıcı belge sessizce silinmez (arşivleme/pasife alma uygulanır).
- XML doğrulanmadan kayıt `Kesildi` durumuna geçmez.
- PDF oluşmadan işlem tamamlanmaz.
- Tam otomatik GİB form botu yoktur.
- Tam otomatik WhatsApp botu yoktur.

## 2) Katmanlı yapı
- **UI Katmanı (Desktop):**
  - Sol menü
  - Orta hazırlık paneli
  - Sağda GİB portalı (WebView2)
- **Application Katmanı:**
  - Taslak yönetimi
  - Durum geçişleri
  - ZIP işleme orkestrasyonu
  - Doğrulama ve tamamlama
- **Infrastructure Katmanı:**
  - SQLite repository
  - Dosya sistemi erişimi
  - Loglama
  - PDF üretim adaptörü

## 3) Durum makinesi
- `Taslak`
- `KesimAsamasinda`
- `DogrulamaBekliyor`
- `Kesildi`
- `Arsivde`

### Geçiş kuralları
1. Taslak oluşturma -> `Taslak`
2. Kesim modu başlatma -> `KesimAsamasinda`
3. ZIP alındı + XML/HTML ayıklandı -> `DogrulamaBekliyor`
4. XML/PDF doğrulama başarılı -> `Kesildi`
5. Kullanıcı arşivle dedi -> `Arsivde`

## 4) Temel modüller

### 4.1 Mükellef yönetimi
- VKN/TCKN, unvan, e-posta, telefon
- GİB giriş için kullanıcı adı, şifre referansı (şifre plaintext tutulmamalı)

### 4.2 Taslak fatura hazırlama
- Varsayılan belge tipi: `E-Arşiv Fatura`
- Varsayılan KDV: `%0`
- Kalem satırları: ürün/hizmet, miktar, birim, birim fiyat, KDV

### 4.3 Kesim modu
- UI genişletilmiş portal görünümü
- Yardımcı kopyalama butonları (ünvan, VKN, tutar vb.)
- Adım adım işlem checklist'i

### 4.4 ZIP alma ve ayrıştırma
- Kullanıcı ZIP seçer
- Aynı kök ada sahip XML + HTML eşleştirilir
- Dosyalar `Data/Invoices/Active/<fatura_no>/` altına kopyalanır

### 4.5 PDF üretim ve doğrulama
- HTML render -> PDF
- XML içinden şu alanlar çıkarılır:
  - FaturaNo
  - UUID
  - Tarih
  - VKN/TCKN
  - Alıcı unvan/ad
  - Vergiler
  - Toplam tutar
- Bu alanlar PDF/HTML kaydıyla karşılaştırılır
- Eşleşmezse tamamlanma engellenir

### 4.6 Gönderim
- E-posta: yarı otomatik (kullanıcı onayı)
- WhatsApp: kontrollü yönlendirme (tam otomasyon yok)
- Tüm işlemler `gonderim_loglari` tablosuna yazılır

## 5) Veri dizin standardı

```text
Data/
  Database/
    okan_portal.db
  Invoices/
    Active/
    Archive/
    Temp/
  Backups/
  Logs/
```

## 6) Hata yönetimi
- Her kritik adım için işlem logu tutulur
- Her logda: seviy e, kod, kullanıcı, tarih, stack/message
- Kullanıcıya anlaşılır Türkçe hata mesajı gösterilir

## 7) Güvenlik
- GİB şifresi plaintext saklanmaz (en azından OS secret store tercih edilir)
- Hassas log maskeleme (TCKN/VKN kısmi maske)
- Yedekleme dosyaları tarih/saat etiketli tutulur
