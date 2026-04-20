import 'package:flutter/material.dart'; // Arayüz widget'ları için Flutter kütüphanesini ekledim.
import '../models/car_model.dart'; // Araç verilerinin yapısını okuyabilmek için şablonumu çağırdım.
import '../data/mock_data.dart'; // Tüm arabaların listesini çekmek için sahte veri dosyasını bağladım.
import 'car_detail_screen.dart'; // Arabaya tıklanınca detayına gitmek için detay sayfasını dahil ettim.
import 'home_screen.dart'; // Logoya basılınca ana sayfaya dönmek için ana ekranı projeye ekledim.
import '../main.dart'; // Temayı değiştirebilmek için ana dosyaya bağlantı kurdum.

// Bu ekranda herhangi bir arama veya veri değişimi yapmadığım için uygulamanın performanslı çalışması adına StatelessWidget kullandım.
class CarListScreen extends StatelessWidget {
  // Önceki sayfadan (Ana sayfa) buraya hangi kategorinin tıklandığını aktarmak için bu değişkeni tanımladım.
  final BodyTypeCategory category;

  // Sayfa oluşturulurken kategorinin verilmesini zorunlu (required) kıldım, böylece boş sayfa hatası almaktan kurtuldum.
  const CarListScreen({Key? key, required this.category}) : super(key: key);

  // Üst menüdeki logoyu çizmek için ayrı bir fonksiyon tanımladım, kod karmaşasını önledim.
  Widget _buildLogo(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // Logoya tıklanma özelliği kazandırmak için GestureDetector içine sardım.
    return GestureDetector(
      onTap: () {
        // Logoya tıklandığında arkadaki bütün açık sayfaları kapatıp en baştan Ana Sayfaya dönmesi için bu yönlendirme (Navigator) kodunu yazdım.
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (Route<dynamic> route) => false,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: isDark ? Colors.white : Colors.black87, width: 2), // Logoya şık bir çerçeve ekledim.
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          'BRM AUTO',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Sadece seçilen kategoriye (Örn: SUV) ait arabaları veritabanından filtreleyip listelemek için bu satırı yazdım.
    final List<CarModel> categoryCars = mockCars.where((car) => car.govdeTipi == category.name).toList();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // Sayfanın iskeletini oluşturmak için Scaffold ekledim.
      appBar: AppBar(
        title: _buildLogo(context), // Logoyu buraya yerleştirdim.
        centerTitle: false,
        actions: [
          // Gece/Gündüz teması geçişi yapmak için butonu sağ üste ekledim.
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              BrmAutoApp.of(context).toggleTheme();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      // Listeyi ve başlığı alt alta dizebilmek için Column kullandım.
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            // Seçilen kategorinin adını dinamik olarak başlığa yazdırdım. (Örn: SUV Modelleri)
            child: Text(
              '${category.name} Modelleri',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
          // Liste uzun olduğunda ekrana sığmayacağı için taşmasını engellemek amacıyla Expanded kullandım. Aksi takdirde kırmızı bir ekran hatası alırdım.
          Expanded(
            // Araçları alt alta, düzgün bir düzende ve kaydırılabilir şekilde sıralamak istediğim için ListView.builder kullandım.
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: categoryCars.length, // Sadece o kategorideki araç sayısı kadar satır oluşturmasını söyledim.
              itemBuilder: (context, index) {
                final car = categoryCars[index]; // Sıradaki aracı aldım.
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  // Araçları beyaz kutucuklar (Kart) içinde göstermek için Card bileşenini kullandım.
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // Kartların köşelerini yumuşattım.
                    // Karta tıklanınca dalgalanma efekti vermesi ve tıklanabilir olması için InkWell kullandım.
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        // Karta tıklanıldığında o aracın Detay Sayfasına gitmesi için bu yönlendirme kodunu yazdım.
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CarDetailScreen(car: car), // Tıklanan arabanın bilgilerini diğer sayfaya gönderdim.
                          ),
                        );
                      },
                      // Resim ve yazıları yan yana dizebilmek için Row kullandım.
                      child: Row(
                        children: [
                          // Resmin köşelerini kartın sınırlarına uydurmak için kırptım.
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              bottomLeft: Radius.circular(16),
                            ),
                            // Kendi hazırladığım araba resmini buraya bağladım. İnternet kullanmadan doğrudan cihazdan hızlıca yüklenecek.
                            child: Image.asset(
                              car.imageUrl,
                              width: 130,
                              height: 110,
                              fit: BoxFit.cover, // Resmin boyutu bozulmadan kutuya tam sığmasını sağladım.
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 130,
                                  height: 110,
                                  color: isDark ? Colors.grey[800] : Colors.grey[300],
                                  child: Icon(Icons.directions_car, color: isDark ? Colors.grey[600] : Colors.grey[500], size: 48),
                                );
                              },
                            ),
                          ),
                          // Yan taraftaki yazıların sağ tarafta kalan tüm boşluğu kaplaması için Expanded içine aldım.
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Araç marka ve modelini yan yana tek cümlede birleştirdim.
                                  Text(
                                    '${car.marka} ${car.model}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                                    maxLines: 1, // Uzun isimlerin taşıp tasarımı bozmaması için tek satırla sınırlandırdım.
                                    overflow: TextOverflow.ellipsis, // Eğer sığmazsa sonuna üç nokta (...) koymasını söyledim.
                                  ),
                                  const SizedBox(height: 8),
                                  // Yıl, yakıt ve fiyatı karşılıklı (biri en sağda biri en solda) hizalamak için Row ve SpaceBetween kullandım.
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('${car.yil} • ${car.yakit}', style: const TextStyle(color: Colors.grey, fontSize: 14)),
                                      Text(
                                        car.fiyat,
                                        style: TextStyle(
                                          color: isDark ? Colors.blue[300] : Colors.blue[700],
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Kullanıcının bunun tıklanabilir bir liste olduğunu sezgisel olarak anlaması için sağa bir ok (chevron) işareti ekledim.
                          const Padding(
                            padding: EdgeInsets.only(right: 16.0),
                            child: Icon(Icons.chevron_right, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
