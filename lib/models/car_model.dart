// Temiz ve düzenli bir kod yapısı oluşturmak için, uygulamada kullanacağım verilerin iskeletini (kalıplarını) bu ayrı dosyada hazırladım.

// Kategori verilerim için bu şablon sınıfı oluşturdum.
class BodyTypeCategory {
  // Kategorinin adını tutmak için bu değişkeni tanımladım. Sonradan değişmeyeceği için güvenli olması adına 'final' anahtar kelimesini kullandım.
  final String name; 
  // Kategorinin resmini çekmek için dosya yolunu burada saklıyorum. Kendi hazırladığım resimleri kullanacağım için metin olarak tutuyorum.
  final String imageUrl;

  // Yeni bir kategori eklerken bu bilgilerin boş bırakılmasını engellemek ve mutlaka girilmesini sağlamak için 'required' kullandım.
  BodyTypeCategory({required this.name, required this.imageUrl});
}

// Uygulamada listelenen arabaların tüm özelliklerini düzenli tutmak için bu ana kalıbı tasarladım.
class CarModel {
  // Her arabayı birbirinden ayırmak ve karıştırmamak için benzersiz bir kimlik numarası (id) ekledim.
  final String id; 
  final String marka; // Arabanın markasını ekrana yazdırmak için oluşturdum.
  final String model; // Arabanın modelini tutmak için oluşturdum.
  final String yil; // Arabanın üretim yılını tutuyorum.
  final String fiyat; // Satış fiyatını "1.500.000 ₺" şeklinde hazır formatlı göstermek için metin olarak tanımladım.
  final String kilometre; // Arabanın ne kadar kullanıldığını göstermek için ekledim.
  final String yakit; // Benzin, dizel veya elektrikli olduğunu belirtmek için kullandım.
  final String motor; // Motor hacmi veya gücü bilgisini tutuyorum.
  final String sanziman; // Otomatik veya manuel vites bilgisini ekrana basmak için oluşturdum.
  final String tramer; // Aracın hasar/boya geçmişini göstermek için tanımladım.
  // Aracın birden fazla öne çıkan donanımı olabileceği için bunları liste (List) şeklinde alt alta tutmayı tercih ettim.
  final List<String> donanimlar; 
  // Uygulamanın hızlı açılması ve internete bağımlı olmaması için resimleri yerel klasörden çekeceğim yolu tutuyorum.
  final String imageUrl; 
  // Kullanıcının ana sayfada kategoriye tıklayarak sadece o tipteki araçları görebilmesi (filtreleme) için arabanın gövde tipini burada belirttim.
  final String govdeTipi; 

  // Bu şablondan yeni bir araç oluşturduğumda tüm bilgilerin eksiksiz doldurulmasını istediğim için hepsine 'required' ekledim, böylece boş veri hatası almayacağım.
  CarModel({
    required this.id,
    required this.marka,
    required this.model,
    required this.yil,
    required this.fiyat,
    required this.kilometre,
    required this.yakit,
    required this.motor,
    required this.sanziman,
    required this.tramer,
    required this.donanimlar,
    required this.imageUrl,
    required this.govdeTipi,
  });
}
