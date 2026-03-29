PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS mukellefler (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    kod TEXT NOT NULL UNIQUE,
    unvan_adsoyad TEXT NOT NULL,
    vkn_tckn TEXT NOT NULL,
    vergi_dairesi TEXT,
    email TEXT,
    telefon TEXT,
    gib_kullanici_adi TEXT,
    gib_sifre_ref TEXT,
    aktif INTEGER NOT NULL DEFAULT 1,
    olusturma_tarihi TEXT NOT NULL,
    guncelleme_tarihi TEXT
);

CREATE TABLE IF NOT EXISTS fatura_taslaklari (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    mukellef_id INTEGER NOT NULL,
    belge_turu TEXT NOT NULL DEFAULT 'E-Arşiv Fatura',
    durum TEXT NOT NULL DEFAULT 'Taslak',
    fatura_tarihi TEXT NOT NULL,
    para_birimi TEXT NOT NULL DEFAULT 'TRY',
    notlar TEXT,
    ara_toplam NUMERIC NOT NULL DEFAULT 0,
    toplam_kdv NUMERIC NOT NULL DEFAULT 0,
    genel_toplam NUMERIC NOT NULL DEFAULT 0,
    olusturma_tarihi TEXT NOT NULL,
    guncelleme_tarihi TEXT,
    FOREIGN KEY(mukellef_id) REFERENCES mukellefler(id)
);

CREATE TABLE IF NOT EXISTS fatura_kalemleri (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    taslak_id INTEGER NOT NULL,
    satir_no INTEGER NOT NULL,
    aciklama TEXT NOT NULL,
    miktar NUMERIC NOT NULL,
    birim TEXT NOT NULL,
    birim_fiyat NUMERIC NOT NULL,
    kdv_orani NUMERIC NOT NULL DEFAULT 0,
    satir_toplam NUMERIC NOT NULL,
    FOREIGN KEY(taslak_id) REFERENCES fatura_taslaklari(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS faturalar (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    taslak_id INTEGER,
    mukellef_id INTEGER NOT NULL,
    durum TEXT NOT NULL,
    fatura_no TEXT,
    uuid TEXT,
    fatura_tarihi TEXT,
    vkn_tckn TEXT,
    alici_unvan TEXT,
    para_birimi TEXT,
    genel_toplam NUMERIC,
    xml_yolu TEXT,
    html_yolu TEXT,
    pdf_yolu TEXT,
    zip_yolu TEXT,
    dogrulama_basarili INTEGER NOT NULL DEFAULT 0,
    dogrulama_mesaji TEXT,
    olusturma_tarihi TEXT NOT NULL,
    guncelleme_tarihi TEXT,
    FOREIGN KEY(taslak_id) REFERENCES fatura_taslaklari(id),
    FOREIGN KEY(mukellef_id) REFERENCES mukellefler(id)
);

CREATE TABLE IF NOT EXISTS gonderim_loglari (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    fatura_id INTEGER NOT NULL,
    kanal TEXT NOT NULL,
    durum TEXT NOT NULL,
    hedef TEXT,
    mesaj TEXT,
    gonderim_tarihi TEXT NOT NULL,
    FOREIGN KEY(fatura_id) REFERENCES faturalar(id)
);

CREATE TABLE IF NOT EXISTS islem_loglari (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    seviye TEXT NOT NULL,
    olay_kodu TEXT,
    kaynak TEXT,
    aciklama TEXT NOT NULL,
    iliskili_tablo TEXT,
    iliskili_kayit_id INTEGER,
    kullanici TEXT,
    olusma_tarihi TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS sistem_ayarlari (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ayar_anahtari TEXT NOT NULL UNIQUE,
    ayar_degeri TEXT,
    aciklama TEXT,
    guncelleme_tarihi TEXT
);

CREATE INDEX IF NOT EXISTS idx_mukellefler_vkn_tckn ON mukellefler(vkn_tckn);
CREATE INDEX IF NOT EXISTS idx_taslaklar_mukellef ON fatura_taslaklari(mukellef_id);
CREATE INDEX IF NOT EXISTS idx_faturalar_mukellef ON faturalar(mukellef_id);
CREATE INDEX IF NOT EXISTS idx_faturalar_durum ON faturalar(durum);
CREATE INDEX IF NOT EXISTS idx_faturalar_fatura_no ON faturalar(fatura_no);
CREATE INDEX IF NOT EXISTS idx_gonderim_fatura ON gonderim_loglari(fatura_id);
CREATE INDEX IF NOT EXISTS idx_islem_olusma ON islem_loglari(olusma_tarihi);

INSERT OR IGNORE INTO sistem_ayarlari (ayar_anahtari, ayar_degeri, aciklama, guncelleme_tarihi)
VALUES
('varsayilan_kdv', '0', 'Yeni taslaklarda varsayılan KDV oranı', datetime('now')),
('varsayilan_belge_turu', 'E-Arşiv Fatura', 'Yeni taslaklarda belge tipi', datetime('now')),
('data_root', 'Data', 'Program veri kök klasörü', datetime('now')),
('aktif_fatura_klasoru', 'Data/Invoices/Active', 'Aktif kesim dosyaları', datetime('now')),
('arsiv_fatura_klasoru', 'Data/Invoices/Archive', 'Arşivlenen fatura dosyaları', datetime('now')),
('temp_klasoru', 'Data/Invoices/Temp', 'Geçici işlem dosyaları', datetime('now'));
