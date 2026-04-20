import 'package:flutter/material.dart'; // Ekrandaki görsel bileşenleri (widget) oluşturabilmek için Flutter'ın temel arayüz kütüphanesini projeme dahil ettim.
import 'screens/home_screen.dart'; // Uygulama açıldığında ilk olarak Ana Sayfa'yı göstermek istediğim için o dosyayı buraya bağladım.

// Dart dilinde programın başlangıç noktası olduğu için main fonksiyonunu kullandım.
void main() {
  runApp(const BrmAutoApp()); // Hazırladığım uygulamayı ekranda çalıştırmak için bu komutu yazdım.
}

// Uygulamamda gece/gündüz modu geçişi yapacağım için arayüzün anlık değişmesi gerekiyordu, bu yüzden StatelessWidget yerine durumu güncellenebilen StatefulWidget kullandım.
class BrmAutoApp extends StatefulWidget {
  const BrmAutoApp({Key? key}) : super(key: key);

  // Uygulamanın farklı sayfalarından (örneğin detay sayfasından) temayı değiştirebilmek için bu statik yardımcı metodu yazdım. Böylece heryerden kolayca ulaşabiliyorum.
  static BrmAutoAppState of(BuildContext context) =>
      context.findAncestorStateOfType<BrmAutoAppState>()!;

  @override
  State<BrmAutoApp> createState() => BrmAutoAppState(); // Ekranın değişen durumlarını yönetecek sınıfı oluşturdum.
}

class BrmAutoAppState extends State<BrmAutoApp> {
  // Uygulama açıldığında varsayılan olarak aydınlık modda başlaması için başlangıç değerini ThemeMode.light yaptım.
  ThemeMode _themeMode = ThemeMode.light; 

  // Temayı değiştirmek için bu fonksiyonu yazdım. Eğer aydınlıksa karanlık, karanlıksa aydınlık yapıyor ve ardından ekranı güncelliyor (setState).
  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  // Şu anki modun karanlık olup olmadığını başka sayfalardan kolayca kontrol edebilmek için bu kısa yolu (getter) ekledim.
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // Uygulamanın içindeki sayfalar arası geçişleri (rotaları) ve genel görsel kurallarını belirlemek için sarmalayıcı MaterialApp kullandım.
      title: 'BRM AUTO', // Arka planda veya görev yöneticisinde uygulamanın adının düzgün görünmesi için bu ismi verdim.
      debugShowCheckedModeBanner: false, // Sağ üst köşede çıkan çirkin kırmızı 'Debug' yazısını kaldırmak için kapattım, daha temiz bir görünüm istedim.
      themeMode: _themeMode, // Seçtiğim temanın aktif olmasını bu satırla sağladım.
      
      // Gündüz Modu (Light Theme) ayarlarım:
      theme: ThemeData(
        brightness: Brightness.light, // Açık renkli tasarımı aktifleştirdim.
        primarySwatch: Colors.blue, // Uygulamanın ana vurgu rengini mavi seçtim.
        scaffoldBackgroundColor: Colors.grey[50], // Göz yormaması için arkaplanı tam beyaz değil, çok açık ve kırık bir gri yaptım.
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white, // Üst menünün beyaz olmasını istedim.
          elevation: 0, // Üst menünün altındaki gölgeyi sıfırladım çünkü daha modern ve düz (flat) bir tasarım elde etmek istedim.
          iconTheme: IconThemeData(color: Colors.black87), // İkonların beyaz zemin üzerinde belirgin olması için siyaha yakın bir renk seçtim.
          titleTextStyle: TextStyle(color: Colors.black87, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        cardTheme: CardThemeData( // Listelerdeki araba kartlarının tasarımını belirledim.
          color: Colors.white,
          elevation: 2, // Kartlara hafif bir derinlik ve havada duruyor hissi katmak için gölge verdim.
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // Kart köşelerini yumuşatmak için yuvarlattım.
        ),
        dividerColor: Colors.grey[300], // Araya koyduğum ince bölücü çizgilerin rengini açık gri yaptım.
      ),
      
      // Gece Modu (Dark Theme) ayarlarım:
      darkTheme: ThemeData(
        brightness: Brightness.dark, // Koyu renkli tasarımı aktifleştirdim.
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF121212), // Arkaplanı tam siyah yapmak yerine, modern uygulamalardaki gibi antrasit/koyu gri yaptım.
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E), // Üst menüyü de arkaplanla uyumlu daha koyu bir renk yaptım.
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white), // Karanlık modda ikonların okunaklı olması için beyaz yaptım.
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E1E1E), 
          elevation: 2,
          shadowColor: Colors.black54, // Gölgelerin karanlıkta belli olması için rengini koyulaştırdım.
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        dividerColor: Colors.grey[800], 
      ),
      
      // Uygulama ilk açıldığında kullanıcıyı doğrudan Ana Sayfa'ya yönlendirmek için home alanına HomeScreen'i atadım.
      home: const HomeScreen(),
    );
  }
}
