import '../models/car_model.dart'; // Oluşturduğum araba ve kategori şablonlarını veri girerken kullanmak için bu dosyayı projeme çağırdım.

// Henüz gerçek bir sunucu/veritabanı bağlamadığım için uygulamanın ana sayfasında göstereceğim kategorileri elimle sahte veri (mock) olarak oluşturdum.
final List<BodyTypeCategory> mockCategories = [
  // Kendi hazırladığım suv2.png isimli resim dosyasını bu kategoriye bağladım.
  BodyTypeCategory(name: 'SUV', imageUrl: 'assets/images/suv2.png'),
  // Kendi hazırladığım sedan.png isimli resim dosyasını bu kategoriye bağladım.
  BodyTypeCategory(name: 'Sedan', imageUrl: 'assets/images/sedan.png'),
  // Kendi hazırladığım hatchback.png isimli resim dosyasını bu kategoriye bağladım.
  BodyTypeCategory(name: 'Hatchback', imageUrl: 'assets/images/hatchback.png'),
  // Kendi hazırladığım pickup.png isimli resim dosyasını bu kategoriye bağladım.
  BodyTypeCategory(name: 'Pick-up', imageUrl: 'assets/images/pickup.png'),
  // Kendi hazırladığım coupe.png isimli resim dosyasını bu kategoriye bağladım.
  BodyTypeCategory(name: 'Coupe', imageUrl: 'assets/images/coupe.png'),
];

// Uygulamanın içinde sergileyeceğim tüm arabaların detaylı verilerini tek bir listede (mockCars) topladım.
final List<CarModel> mockCars = [
  // SUV kategorisinde sergilemek için ilk aracımı tanımladım.
  CarModel(
    id: 's1', 
    marka: 'Peugeot', 
    model: '3008', 
    yil: '2023', 
    fiyat: '1.850.000 ₺', 
    kilometre: '12.000 km', 
    yakit: 'Benzin (MHEV)', 
    motor: '1.2 PureTech 130hp', 
    sanziman: 'Otomatik', 
    tramer: 'Hatasız, Boyasız', 
    // Donanımları detay sayfasında yan yana şık kutucuklar halinde göstermek istediğim için liste içine yazdım.
    donanimlar: ['Panoramik Cam Tavan', '360° Çevre Görüş Kamerası', 'Kör Nokta Uyarı Sistemi', 'Elektrikli Bagaj Kapağı', 'Isıtmalı Ön Koltuklar', 'Şerit Takip Asistanı', 'Adaptif Hız Sabitleyici', 'Focal Premium Ses Sistemi', 'Anahtarsız Giriş ve Çalıştırma'], 
    // Kendi hazırladığım peugeot3008.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/peugeot3008.png', 
    // Ana sayfada tıklandığında sadece SUV listesinde çıkması için bu eşleştirme etiketini ekledim.
    govdeTipi: 'SUV' 
  ),
  CarModel(
    id: 's2', marka: 'Nissan', model: 'Qashqai', yil: '2022', fiyat: '1.750.000 ₺', kilometre: '34.500 km', yakit: 'Benzin (MHEV)', motor: '1.3 DIG-T 158hp', sanziman: 'Otomatik', tramer: 'Lokal Boyalı', 
    donanimlar: ['ProPILOT Otonom Sürüş', 'Panoramik Cam Tavan', 'Bose Ses Sistemi', 'Kablosuz Apple CarPlay', 'Geri Görüş Kamerası', 'Trafik İşareti Tanıma', 'Çift Bölgeli Dijital Klima', 'Elektrikli Sürücü Koltuğu'], 
    // Kendi hazırladığım nissan.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/nissan.png', govdeTipi: 'SUV'
  ),
  CarModel(
    id: 's3', marka: 'Togg', model: 'T10X', yil: '2024', fiyat: '1.950.000 ₺', kilometre: '6.000 km', yakit: 'Elektrik', motor: '160 kW / 218hp', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['Meridian Premium Ses', 'V2L Dışarıya Enerji Verme', 'Devasa Cam Tavan', 'Uçtan Uca Akıllı Ekran', 'Akıllı Şerit Takip', 'Otomatik Park Asistanı', 'Trumore Akıllı Cihaz Entegrasyonu', 'Isıtmalı ve Soğutmalı Koltuklar'], 
    // Kendi hazırladığım toggt10x.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/toggt10x.png', govdeTipi: 'SUV'
  ),
  CarModel(
    id: 's4', marka: 'Volkswagen', model: 'T-Roc', yil: '2023', fiyat: '1.650.000 ₺', kilometre: '28.000 km', yakit: 'Benzin', motor: '1.5 TSI 150hp', sanziman: 'Otomatik (DSG)', tramer: 'Ön tampon değişen', 
    donanimlar: ['R-Line Dış Tasarım', 'IQ.Light Matrix LED Farlar', 'Hayalet Gösterge (Active Info Display)', 'App-Connect', 'Geri Görüş Kamerası', 'Park Assist', 'Katlanabilir Yan Aynalar', 'Yarı Deri R-Line Koltuklar'], 
    // Kendi hazırladığım trock.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/trock.png', govdeTipi: 'SUV'
  ),
  CarModel(
    id: 's5', marka: 'Dacia', model: 'Duster', yil: '2023', fiyat: '1.150.000 ₺', kilometre: '45.000 km', yakit: 'Benzin', motor: '1.3 TCe 150hp', sanziman: 'Manuel', tramer: 'Hatasız', 
    donanimlar: ['4x4 Çekiş Sistemi', '8 inç Multimedya Ekranı', 'Kör Nokta Uyarı Sistemi', 'Otomatik Klima', '360° Kamera (Multiview)', 'Gündüz LED Farları', 'Hız Sabitleyici', 'Yokuş Kalkış Desteği'], 
    // Kendi hazırladığım dacia.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/dacia.png', govdeTipi: 'SUV'
  ),

  // Sedan Kategorisi
  CarModel(
    id: 'se1', marka: 'Fiat', model: 'Egea', yil: '2023', fiyat: '950.000 ₺', kilometre: '15.000 km', yakit: 'Benzin', motor: '1.4 Fire', sanziman: 'Manuel', tramer: 'Değişen yok', 
    donanimlar: ['Uconnect 7" Multimedya', 'City Fonksiyonlu Direksiyon', 'Apple CarPlay & Android Auto', 'Geri Görüş Kamerası', 'Hız Sabitleyici', 'Dijital Klima', 'Çelik Alaşım Jantlar', 'Park Sensörü'], 
    // Kendi hazırladığım egea.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/egea.png', govdeTipi: 'Sedan'
  ),
  CarModel(
    id: 'se2', marka: 'Toyota', model: 'Corolla', yil: '2023', fiyat: '1.550.000 ₺', kilometre: '22.000 km', yakit: 'Hibrit', motor: '1.8 Hybrid', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['Toyota Safety Sense', 'Kablosuz Şarj Ünitesi', 'Head-Up Display', 'Çift Bölgeli Otomatik Klima', 'Adaptif Hız Sabitleyici', 'Şerit Takip Asistanı', 'Otomatik Yanan Farlar', 'Geri Görüş Kamerası'], 
    // Kendi hazırladığım toyotacorolla.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/toyotacorolla.png', govdeTipi: 'Sedan'
  ),
  CarModel(
    id: 'se3', marka: 'Renault', model: 'Megane', yil: '2022', fiyat: '1.200.000 ₺', kilometre: '40.000 km', yakit: 'Dizel', motor: '1.5 Blue dCi', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['9.3 inç Dikey (Tesla) Ekran', 'Joy Comfort Paketi', 'Apple CarPlay', 'Otomatik Yanan Farlar', 'Eller Serbest Park Asistanı', 'Çok Renkli Ambiyans Aydınlatması', 'C Şeklinde LED Gündüz Farları'], 
    imageUrl: 'assets/images/toyotacorolla.png', govdeTipi: 'Sedan'
  ),
  CarModel(
    id: 'se4', marka: 'Volkswagen', model: 'Passat', yil: '2021', fiyat: '2.100.000 ₺', kilometre: '65.000 km', yakit: 'Dizel', motor: '2.0 TDI', sanziman: 'Otomatik (DSG)', tramer: 'Boyasız', 
    donanimlar: ['Elegance Donanım Paketi', 'IQ.Light Matrix LED Farlar', 'Masajlı ErgoComfort Sürücü Koltuğu', 'Discover Pro Navigasyon', 'Panoramik Cam Tavan', '3 Bölgeli Klima (Climatronic)', 'Elektrikli Bagaj', 'Adaptif Şasi Kontrolü (DCC)'], 
    // Kendi hazırladığım passat.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/passat.png', govdeTipi: 'Sedan'
  ),
  CarModel(
    id: 'se5', marka: 'Honda', model: 'Civic', yil: '2023', fiyat: '1.650.000 ₺', kilometre: '18.000 km', yakit: 'Benzin', motor: '1.5 VTEC', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['Honda Sensing Güvenlik Sistemi', 'Elektrikli Sunroof', '9 inç Dokunmatik Ekran', 'Kablosuz Şarj', 'Kör Nokta Bilgi Sistemi', 'Çift Bölgeli Klima', 'LED Ön ve Arka Farlar', 'Geri Görüş Kamerası'], 
    // Kendi hazırladığım civic.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/civic.png', govdeTipi: 'Sedan'
  ),

  // Hatchback Kategorisi
  CarModel(
    id: 'h1', marka: 'Renault', model: 'Clio', yil: '2023', fiyat: '1.050.000 ₺', kilometre: '20.000 km', yakit: 'Benzin', motor: '1.0 TCe', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['RS Line Dış Tasarım', '16 inç Elmas Kesim Jantlar', '7 inç Multimedya Ekranı', 'Hız Sabitleyici', 'Geri Görüş Kamerası', 'Otomatik Klima', 'LED Pure Vision Farlar'], 
    // Kendi hazırladığım clio.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/clio.png', govdeTipi: 'Hatchback'
  ),
  CarModel(
    id: 'h2', marka: 'Volkswagen', model: 'Polo', yil: '2022', fiyat: '1.150.000 ₺', kilometre: '30.000 km', yakit: 'Benzin', motor: '1.0 TSI', sanziman: 'Otomatik', tramer: 'Boyasız', 
    donanimlar: ['Life Donanım Paketi', 'Kablosuz App-Connect (CarPlay/Android Auto)', 'Dijital Gösterge Paneli', 'LED Ön Farlar', 'Ön-Arka Park Sensörü', 'Hız Sabitleyici', 'Çok Fonksiyonlu Deri Direksiyon'], 
    // Kendi hazırladığım polo.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/polo.png', govdeTipi: 'Hatchback'
  ),
  CarModel(
    id: 'h3', marka: 'Hyundai', model: 'i20', yil: '2023', fiyat: '1.000.000 ₺', kilometre: '14.000 km', yakit: 'Benzin', motor: '1.4 MPI', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['Style Plus Paketi', 'Açılabilir Sunroof', '8 inç Multimedya Ekranı', 'Geri Görüş Kamerası', 'Kablosuz Şarj Sistemi', 'LED Gündüz Farları', 'Hız Sabitleyici'], 
    // Kendi hazırladığım i20.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/i20.png', govdeTipi: 'Hatchback'
  ),
  CarModel(
    id: 'h4', marka: 'Volkswagen', model: 'Golf', yil: '2022', fiyat: '1.500.000 ₺', kilometre: '25.000 km', yakit: 'Benzin', motor: '1.0 eTSI', sanziman: 'Otomatik', tramer: 'Boyalı', 
    donanimlar: ['Impression Paket', 'Hayalet Ekran (Digital Cockpit Pro)', 'Anahtarsız Çalıştırma', 'LED Farlar', 'App-Connect', 'Otomatik Klima', 'Elektronik El Freni'], 
    // Kendi hazırladığım golf.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/golf.png', govdeTipi: 'Hatchback'
  ),
  CarModel(
    id: 'h5', marka: 'Seat', model: 'Leon', yil: '2023', fiyat: '1.450.000 ₺', kilometre: '19.000 km', yakit: 'Benzin', motor: '1.5 eTSI FR', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['FR Spor Paket', 'Matrix LED Farlar', 'Açılabilir Panoramik Cam Tavan', '10 inç Dokunmatik Ekran', 'Hayalet Gösterge', 'Ambiyans Aydınlatması', 'Sürüş Modları (Eco, Normal, Sport)'], 
    // Kendi hazırladığım leon.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/leon.png', govdeTipi: 'Hatchback'
  ),

  // Pick-up Kategorisi
  CarModel(
    id: 'p1', marka: 'Ford', model: 'Ranger', yil: '2023', fiyat: '2.150.000 ₺', kilometre: '10.000 km', yakit: 'Dizel', motor: '2.0 EcoBlue', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['Wildtrak Tasarım Paketi', '4x4 Çekiş Sistemi', 'Diferansiyel Kilidi', 'SYNC 4 Multimedya Sistemi', '360 Derece Kamera', 'Koltuk Isıtma', 'Arazi Sürüş Modları', 'Elektrikli Rulo Kasa Kapağı'], 
    // Kendi hazırladığım ranger.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/ranger.png', govdeTipi: 'Pick-up'
  ),
  CarModel(
    id: 'p2', marka: 'Toyota', model: 'Hilux', yil: '2022', fiyat: '1.950.000 ₺', kilometre: '35.000 km', yakit: 'Dizel', motor: '2.4 D-4D', sanziman: 'Otomatik', tramer: 'Lokal Boyalı', 
    donanimlar: ['Invincible Donanım', '4x4 Arazi Modları', 'JBL Premium Ses Sistemi', 'Akıllı Giriş ve Çalıştırma', 'Toyota Safety Sense', 'Koltuk Isıtma', 'LED Farlar', 'Ön ve Arka Park Sensörleri'], 
    // Kendi hazırladığım toyota.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/toyota.png', govdeTipi: 'Pick-up'
  ),
  CarModel(
    id: 'p3', marka: 'Mitsubishi', model: 'L200', yil: '2021', fiyat: '1.450.000 ₺', kilometre: '60.000 km', yakit: 'Dizel', motor: '2.2 DI-D', sanziman: 'Otomatik', tramer: 'Değişensiz', 
    donanimlar: ['Tornado Paket', 'Super Select 4WD-II Çekiş Sistemi', 'Off-Road Modu', 'Yokuş İniş Kontrolü', 'Anahtarsız Çalıştırma', 'Geri Görüş Kamerası', 'Çift Bölgeli Otomatik Klima'], 
    // Kendi hazırladığım l200.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/l200.png', govdeTipi: 'Pick-up'
  ),
  CarModel(
    id: 'p4', marka: 'Volkswagen', model: 'Amarok', yil: '2023', fiyat: '2.400.000 ₺', kilometre: '12.000 km', yakit: 'Dizel', motor: '3.0 V6 TDI', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['Aventura Özel Seri', '4Motion Sürekli Dört Çeker', 'Matrix LED Farlar', 'Harman Kardon Ses Sistemi', '12 inç Dikey Ekran', 'Deri Döşeme Koltuklar', '360 Kamera', '20 inç Jantlar'], 
    // Kendi hazırladığım amarok.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/amarok.png', govdeTipi: 'Pick-up'
  ),
  CarModel(
    id: 'p5', marka: 'Nissan', model: 'Navara', yil: '2020', fiyat: '1.350.000 ₺', kilometre: '85.000 km', yakit: 'Dizel', motor: '2.3 dCi', sanziman: 'Otomatik', tramer: 'Tramer var', 
    donanimlar: ['Platinum Donanım', '4x4 Çekiş Sistemi', '360° Çevre Görüş Kamerası', 'Deri Koltuklar', 'Koltuk Isıtma', 'Navigasyon Sistemi', 'LED Farlar', 'Yokuş Kalkış/İniş Desteği'], 
    // Kendi hazırladığım navara.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/navara.png', govdeTipi: 'Pick-up'
  ),

  // Coupe Kategorisi
  CarModel(
    id: 'c1', marka: 'BMW', model: '420i Coupe', yil: '2022', fiyat: '2.850.000 ₺', kilometre: '25.000 km', yakit: 'Benzin', motor: '2.0 TwinPower Turbo', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['M Sport Tasarım Paketi', 'Harman Kardon Ses Sistemi', 'Laserlight Farlar', 'M Deri Direksiyon', 'Spor Süspansiyon', 'Head-Up Display', 'Elektrikli Hafızalı Koltuklar', 'Sunroof'], 
    // Kendi hazırladığım 420i.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/420i.png', govdeTipi: 'Coupe'
  ),
  CarModel(
    id: 'c2', marka: 'Mercedes-Benz', model: 'C200 Coupe', yil: '2023', fiyat: '3.100.000 ₺', kilometre: '15.000 km', yakit: 'Benzin', motor: '1.5 EQ Boost', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['AMG Tasarım Konsepti', 'Burmester Surround Ses Sistemi', 'Panoramik Cam Tavan', 'Multibeam LED Farlar', 'MBUX Multimedya Sistemi', '64 Renkli Ambiyans Aydınlatması', 'Isıtmalı Ön Koltuklar', 'Kör Nokta Yardımcısı'], 
    // Kendi hazırladığım c200.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/c200.png', govdeTipi: 'Coupe'
  ),
  CarModel(
    id: 'c3', marka: 'Audi', model: 'A5 Coupe', yil: '2021', fiyat: '2.600.000 ₺', kilometre: '40.000 km', yakit: 'Benzin', motor: '40 TFSI', sanziman: 'Otomatik', tramer: 'Sağ kapı boyalı', 
    donanimlar: ['S line Dış Görünüm Paketi', 'Matrix LED Farlar', 'Audi Virtual Cockpit Plus', 'MMI Navigasyon Plus', 'Bang & Olufsen Ses Sistemi', 'S line Spor Koltuklar', 'Dinamik Süspansiyon', 'Cam Tavan'], 
    // Kendi hazırladığım a5.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/a5.png', govdeTipi: 'Coupe'
  ),
  CarModel(
    id: 'c4', marka: 'Ford', model: 'Mustang', yil: '2020', fiyat: '4.500.000 ₺', kilometre: '30.000 km', yakit: 'Benzin', motor: '2.3 EcoBoost', sanziman: 'Otomatik', tramer: 'Hatasız', 
    donanimlar: ['Shaker Pro Ses Sistemi', 'Recaro Spor Koltuklar', 'SYNC 3 Sesli Komut Sistemi', 'Aktif Valf Egzos Sistemi', 'Track Apps (Pist Uygulamaları)', 'Brembo Fren Sistemi', 'Adaptif Hız Sabitleyici', 'Soğutmalı Ön Koltuklar'], 
    // Kendi hazırladığım mustang.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/mustang.png', govdeTipi: 'Coupe'
  ),
  CarModel(
    id: 'c5', marka: 'Porsche', model: '911 Carrera', yil: '2022', fiyat: '9.500.000 ₺', kilometre: '12.000 km', yakit: 'Benzin', motor: '3.0 Boxer', sanziman: 'Otomatik (PDK)', tramer: 'Hatasız, Boyasız', 
    donanimlar: ['Sport Chrono Paketi', 'Bose Surround Ses Sistemi', 'Spor Egzos Sistemi', 'PDLS Plus Farlar', 'PASM Spor Süspansiyon', 'Porsche Connect', '20/21 inç Carrera S Jantlar', 'GT Spor Direksiyon Simidi'], 
    // Kendi hazırladığım carrera.png resim dosyasını buraya bağladım.
    imageUrl: 'assets/images/carrera.png', govdeTipi: 'Coupe'
  ),
];
