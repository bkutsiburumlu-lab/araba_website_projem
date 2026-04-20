import 'package:flutter/material.dart'; // Ekranı ve görsel öğeleri tasarlamak için Flutter'ın temel kütüphanesini ekledim.
import '../data/mock_data.dart'; // Arabaları ve kategorileri çekmek için hazırladığım sahte veri dosyasını çağırdım.
import '../models/car_model.dart'; // Araç verilerinin yapısını kullanabilmek için şablonumu ekledim.
import 'car_list_screen.dart'; // Kategoriye tıklanınca açılacak olan liste sayfasını projeye dahil ettim.
import '../main.dart'; // Tema değiştirme fonksiyonuna ulaşmak için ana dosyayı çağırdım.

// Arama kutusuna yazı yazıldıkça ekrandaki kategorilerin anlık olarak güncellenmesi (filtrelenmesi) gerektiği için bu sayfayı StatefulWidget olarak tasarladım.
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Kullanıcının arama kutusuna yazdığı kelimeyi tutmak için bu değişkeni tanımladım. Başlangıçta boş bıraktım.
  String searchQuery = '';

  // Sol üstteki logoyu oluşturmak için ayrı bir fonksiyon yazdım, böylece ana kod bloğumu (build metodu) çok kalabalıklaştırmadım.
  Widget _buildLogo(BuildContext context) {
    // Gece mi yoksa gündüz modunda mı olduğumuzu öğrenmek için temanın durumunu çektim.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {}, // Ana sayfadayken logoya tıklanınca bir şey yapmasını istemediğim için boş bıraktım.
      child: Row(
        mainAxisSize: MainAxisSize.min, // Logonun sadece gerektiği kadar yer kaplamasını sağladım.
        children: [
          Icon(
            Icons.directions_car, // Araba ikonu ekleyerek logoyu görselleştirdim.
            size: 36,
            color: isDark ? Colors.grey[300] : Colors.grey[500], // İkonun rengini karanlık moda göre ayarladım.
          ),
          const SizedBox(width: 8), // İkonla yazı arasına biraz boşluk bıraktım.
          const Text(
            'BRM AUTO',
            style: TextStyle(
              color: Colors.redAccent,
              fontSize: 26,
              fontWeight: FontWeight.w900, // Yazıyı kalınlaştırarak daha kurumsal ve vurucu bir logo tasarladım.
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Arama kutusuna yazılan kelimeye göre kategorileri anlık olarak filtrelemek için bu listeyi oluşturdum.
    List<BodyTypeCategory> filteredCategories = mockCategories.where((category) {
      return category.name.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    // Renkleri ayarlamak için temanın karanlık olup olmadığını kontrol ettim.
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Sayfanın genel iskeletini oluşturmak için Scaffold kullandım.
    return Scaffold(
      appBar: AppBar(
        title: _buildLogo(context), // Yukarıda hazırladığım logoyu menü çubuğuna yerleştirdim.
        centerTitle: false, // Logoyu sola yaslamak için bu ayarı false yaptım.
        actions: [
          // Temayı değiştirecek olan gece/gündüz butonunu sağ üst köşeye ekledim.
          IconButton(
            iconSize: 32,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              // Butona basıldığında main.dart'ta yazdığım tema değiştirme fonksiyonunu tetikledim.
              BrmAutoApp.of(context).toggleTheme();
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      // Sayfayı tek parça halinde pürüzsüz kaydırabilmek ve karmaşık yapıları (banner + ızgara) birleştirmek için CustomScrollView tercih ettim.
      body: CustomScrollView(
        slivers: [
          // Normal widget'ları (kutu, metin vb.) CustomScrollView içinde kullanabilmek için SliverToBoxAdapter içine sardım.
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sayfaya şık bir giriş yapmak için büyük bir reklam/karşılama alanı (banner) oluşturdum.
                  Container(
                    width: double.infinity, // Kutunun ekran genişliğini tamamen kaplamasını istedim.
                    height: 500, // Büyük ve gösterişli olması için yüksekliği 500 verdim.
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[850] : Colors.blue[900],
                      borderRadius: BorderRadius.circular(24), // Köşelerini yuvarlatıp modern bir hava kattım.
                      boxShadow: [
                        // Havada duruyor hissi vermek için altına hafif bir gölge ekledim.
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24), // İçindeki resmin de köşelerinin kutuya uyup yuvarlak çıkması için ClipRRect kullandım.
                      child: Stack(
                        fit: StackFit.expand, // Resmi kutunun tamamına yaymak ve üzerine yazı yazabilmek için Stack kullandım.
                        children: [
                          // Kendi hazırladığım arkaplan resmini buraya bağladım.
                          Image.asset(
                            'assets/images/anasayfa.png',
                            fit: BoxFit.cover, // Resmin en-boy oranını bozmadan kutuyu doldurmasını sağladım.
                            errorBuilder: (context, error, stackTrace) {
                              // Resim yüklenemezse programın çökmesi yerine ortada gri bir araba ikonu gösterilmesini sağladım.
                              return Center(
                                child: Icon(Icons.directions_car, size: 100, color: isDark ? Colors.grey[700] : Colors.grey[400]),
                              );
                            },
                          ),
                          // Resmin üzerine yazılar eklendiğinde daha okunaklı olsun diye aşağı doğru koyulaşan siyah, şeffaf bir katman (gradient) yerleştirdim.
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.black.withOpacity(0.2), Colors.black.withOpacity(0.8)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                          // Yazıları resmin sol alt köşesine hizalamak için Padding ile konumlandırdım.
                          Padding(
                            padding: const EdgeInsets.all(40.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.redAccent.withOpacity(0.9),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'BRM AUTO',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                const Text(
                                  'Hayalindeki\naracı bul',
                                  style: TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    height: 1.1,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Kullanıcının araç kategorilerini kolayca filtrelemesi için bu arama çubuğunu ekledim.
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Gövde Tipi Ara (örn. SUV, Sedan)',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30), // Oval ve modern bir arama çubuğu görünümü istedim.
                        borderSide: BorderSide.none, // Dışındaki sert çizgiyi kaldırdım.
                      ),
                      filled: true,
                      fillColor: isDark ? Colors.grey[800] : Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      hintStyle: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
                    ),
                    style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                    // Kullanıcı klavyeden her harf girdiğinde durumu (state) güncelleyip kategorileri anında filtreledim.
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Kategoriler',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          // Kategorileri ekranda yan yana ızgara (Grid) şeklinde sıralamak istediğim için SliverGrid kullandım. Alt alta dizecek olsaydım ListView kullanırdım.
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 400, // Kartların maksimum genişliğini ayarladım.
                childAspectRatio: 2.5, // Kartların yüksekliği ve genişliği arasındaki oranı yatay dikdörtgen olacak şekilde ayarladım.
                crossAxisSpacing: 16, // Kartlar arasındaki yatay boşluk
                mainAxisSpacing: 16, // Kartlar arasındaki dikey boşluk
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final category = filteredCategories[index];
                  // Kullanıcı herhangi bir kategoriye tıkladığında o araçların sayfasına yönlendirmek için GestureDetector ekledim.
                  return GestureDetector(
                    onTap: () {
                      // Kategoriye tıklanınca CarListScreen'e gitmek için yönlendirme (Navigator) kodunu yazdım.
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CarListScreen(category: category),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark ? Colors.grey[850] : Colors.grey[300],
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          // Kartın sayfadan bağımsız havada durduğunu hissettirmek için gölge ekledim.
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      // Kartın içindeki resim taşmasın diye kenarlarını kırptım.
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Kendi hazırladığım resim dosyasını (örneğin suv2.png) buraya bağladım.
                            Image.asset(
                              category.imageUrl,
                              fit: BoxFit.cover, // Resmin tüm kutuyu şeklini bozmadan doldurmasını sağladım.
                              errorBuilder: (context, error, stackTrace) {
                                return Center(child: Icon(Icons.directions_car, size: 64, color: isDark ? Colors.grey[700] : Colors.grey[400]));
                              },
                            ),
                            // Yazının okunabilir olması için resmin üstüne yarı saydam siyah bir katman ekledim.
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.black.withOpacity(0.3), Colors.black.withOpacity(0.8)],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                            ),
                            // Kategori ismini tam ortaya yazdırdım.
                            Center(
                              child: Text(
                                category.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                childCount: filteredCategories.length,
              ),
            ),
          ),
          // Listenin en sonunda rahat bir kaydırma payı (boşluk) bırakmak için bu küçük alanı ekledim.
          const SliverToBoxAdapter(child: SizedBox(height: 48)),
        ],
      ),
    );
  }
}
