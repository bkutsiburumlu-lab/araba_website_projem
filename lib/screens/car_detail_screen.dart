import 'package:flutter/material.dart'; // Arayüzü oluşturmak için Flutter'ı dahil ettim.
import '../models/car_model.dart'; // Araç özelliklerini okuyabilmek için modeli çağırdım.
import 'home_screen.dart'; // Logoya tıklanınca en başa dönebilmek için çağırdım.
import '../main.dart'; // Temayı değiştirebilmek için gerekli bağlantı.

// Bu sayfada anlık olarak değişecek bir veri (sayı artırma, form doldurma vs.) olmadığı için basit ve hızlı olan StatelessWidget kullandım.
class CarDetailScreen extends StatelessWidget {
  // Önceki sayfadan tıklandığında buraya gönderilecek olan arabayı tutmak için tanımladım.
  final CarModel car;

  // Sayfa açılırken hangi arabanın görüntüleneceğinin bana verilmesini zorunlu (required) tuttum.
  const CarDetailScreen({Key? key, required this.car}) : super(key: key);

  // Üstteki logoyu çizmek için ayrı bir fonksiyon yazdım.
  Widget _buildLogo(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
        // Logoya tıklandığında aradaki bütün sayfaları hafızadan silip en baştaki ana sayfaya dönmesi için bu yönlendirmeyi kullandım.
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (Route<dynamic> route) => false,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: isDark ? Colors.white : Colors.black87, width: 2),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: _buildLogo(context),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              BrmAutoApp.of(context).toggleTheme();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      // Sayfadaki içerikler uzun olacağından, küçük ekranlı telefonlarda sığmadığında aşağı kaydırılabilmesi için hepsini SingleChildScrollView içine aldım.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Tüm yazıları sola hizaladım.
          children: [
            // Kendi hazırladığım yüksek çözünürlüklü araba görselini sayfanın en üstünde kapak fotoğrafı (Hero Image) olarak gösterdim.
            Image.asset(
              car.imageUrl, // Tıklanan arabanın kendi resmini yükledim.
              width: double.infinity, // Ekranı sağdan sola tam kaplamasını sağladım.
              height: 350, // Resmin yüksekliğini belirledim.
              fit: BoxFit.cover, // Resmin esneyip uzamadan tam alana sığması için kullandım.
              errorBuilder: (context, error, stackTrace) {
                // Eğer resim dosyasında hata olursa ekranın boş kalması yerine gri bir kutu çıkmasını sağladım.
                return Container(
                  width: double.infinity,
                  height: 350,
                  color: isDark ? Colors.grey[850] : Colors.grey[300],
                  child: const Center(child: Icon(Icons.broken_image, size: 64, color: Colors.grey)),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween, // Marka ismini sola, kategoriyi sağa ayırdım.
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Araba isminin uzun olduğu durumlarda etiketi dışarı itmemesi için Expanded kullandım.
                      Expanded(
                        child: Text(
                          '${car.marka} ${car.model}',
                          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
                        ),
                      ),
                      // Aracın kategorisini belirten şık ve renkli bir etiket (badge) tasarladım.
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.blue[900]?.withOpacity(0.5) : Colors.blue[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          car.govdeTipi,
                          style: TextStyle(
                            color: isDark ? Colors.blue[200] : Colors.blue[800],
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16), // Araya boşluk bıraktım.
                  // Aracın fiyatını sayfada özellikle vurgulamak için büyük ve renkli yazdırdım.
                  Text(
                    car.fiyat,
                    style: TextStyle(
                      fontSize: 28,
                      color: isDark ? Colors.blue[300] : Colors.blue[700],
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Aracın teknik özelliklerini ikili kartlar halinde yan yana sıralamak için GridView tercih ettim. ListView kullansaydım alt alta tekdüze olurdu.
                  GridView(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 250, // Yan yana iki kart sığması için bu genişliği verdim.
                      mainAxisExtent: 75,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    shrinkWrap: true, // GridView'in ana kaydırma (SingleChildScrollView) ile çakışıp çökmesini engellemek için kendi boyutunu hesaplamasına izin verdim.
                    physics: const NeverScrollableScrollPhysics(), // İçerideki grid'in kendi kendine kaymasını engelleyip, tüm sayfa kaydırmasına dahil ettim.
                    children: [
                      // Kodu tekrar tekrar uzunca yazmamak için aşağıda özel olarak hazırladığım '_buildInfoCard' fonksiyonunu çağırdım.
                      _buildInfoCard(context, Icons.calendar_today, 'Model Yılı', car.yil),
                      _buildInfoCard(context, Icons.speed, 'Kilometre', car.kilometre),
                      _buildInfoCard(context, Icons.local_gas_station, 'Yakıt', car.yakit),
                      _buildInfoCard(context, Icons.settings, 'Motor', car.motor),
                      _buildInfoCard(context, Icons.account_tree, 'Şanzıman', car.sanziman),
                      _buildInfoCard(context, Icons.verified_user, 'Tramer', car.tramer),
                    ],
                  ),

                  const SizedBox(height: 48),
                  const Text(
                    'Öne Çıkan Donanımlar',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  // Donanımları yan yana dizmek, eğer ekrana sığmazsa hata vermek yerine otomatik olarak alt satıra geçmelerini sağlamak için Wrap kullandım. Row kullansaydım sarı siyah çizgili taşma hatası verirdi.
                  Wrap(
                    spacing: 12, // Kutucuklar arasındaki yatay boşluk.
                    runSpacing: 12, // Alt satıra geçince oluşacak dikey boşluk.
                    children: car.donanimlar.map((donanim) {
                      // Veritabanımdaki her bir donanımı alıp şık bir hap (chip) kutucuğuna dönüştürdüm.
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[850] : Colors.white,
                          borderRadius: BorderRadius.circular(20), // Köşeleri tam oval/yuvarlak yaptım.
                          border: Border.all(color: isDark ? Colors.grey[700]! : Colors.grey[300]!),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min, // Kutunun sadece içindeki yazı kadar genişlemesi için min ayarını kullandım.
                          children: [
                            Icon(Icons.check_circle, color: isDark ? Colors.blue[300] : Colors.blue[600], size: 20),
                            const SizedBox(width: 8),
                            Text(
                              donanim,
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black87,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(), // İşlemin sonucunu listeye çevirip ekrana bastım.
                  ),
                  const SizedBox(height: 64), // Sayfanın en altında rahatça kaydırabilmek için boşluk bıraktım.
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Teknik özellikleri gösteren o şık kartları her seferinde sıfırdan tasarlamamak için, bu şablon fonksiyonu oluşturdum. Sadece ikon, başlık ve değer göndererek kart üretiyorum.
  Widget _buildInfoCard(BuildContext context, IconData icon, String title, String value) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // İkonun arkaplanına hafif şeffaf renkli bir kutu çizdim.
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? Colors.blue[900]?.withOpacity(0.3) : Colors.blue[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: isDark ? Colors.blue[300] : Colors.blue[700], size: 24),
          ),
          const SizedBox(width: 16),
          // Yazıların kendi tarafında kalan tüm boş alanı doldurması için Expanded kullandım.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: TextStyle(color: Colors.grey[500], fontSize: 13)), // Başlığı daha sönük, küçük ve gri yazdım.
                const SizedBox(height: 4),
                Text(
                  value, // Gelen araba verisini asıl odak noktası olması için siyah ve kalın yazdırdım.
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  maxLines: 1, // Veri uzun olursa taşıp kartın tasarımını bozmaması için tek satıra kıstım.
                  overflow: TextOverflow.ellipsis, // Taştığı durumlarda "..." eklemesini sağladım.
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
