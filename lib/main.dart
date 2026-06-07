import 'package:flutter/material.dart';

void main() {
  runApp(const TelegramCloneApp());
}

class TelegramCloneApp extends StatelessWidget {
  const TelegramCloneApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Telegram Klonu',
      theme: ThemeData(
        // Telegram'ın klasik mavi tonu
        primaryColor: const Color(0xFF517DA2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF517DA2),
          foregroundColor: Colors.white,
          elevation: 1,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF65A9E0),
        ),
      ),
      home: const ChatListScreen(),
    );
  }
}

// Sohbet verilerini tutacağımız basit bir model
class ChatItem {
  final String name;
  final String message;
  final String time;
  final int unreadCount;
  final String avatarUrl;

  ChatItem({
    required this.name,
    required this.message,
    required this.time,
    this.unreadCount = 0,
    required this.avatarUrl,
  });
}

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({Key? key}) : super(key: key);

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  // Örnek (Dummy) Veriler
  final List<ChatItem> chats = [
    ChatItem(name: 'Ali Yılmaz', message: 'Yarın toplantı saat kaçta?', time: '14:30', unreadCount: 2, avatarUrl: 'https://i.pravatar.cc/150?img=11'),
    ChatItem(name: 'Ayşe Demir', message: 'Dosyaları e-posta ile gönderdim.', time: '12:15', unreadCount: 0, avatarUrl: 'https://i.pravatar.cc/150?img=5'),
    ChatItem(name: 'Flutter Türkiye', message: 'Yeni sürüm harika görünüyor!', time: 'Dün', unreadCount: 15, avatarUrl: 'https://i.pravatar.cc/150?img=13'),
    ChatItem(name: 'Mehmet Kaya', message: 'Tamam, teşekkürler.', time: 'Dün', unreadCount: 0, avatarUrl: 'https://i.pravatar.cc/150?img=8'),
    ChatItem(name: 'Aile Grubu', message: 'Annem: Akşama ne yemek yapayım?', time: 'Pzt', unreadCount: 4, avatarUrl: 'https://i.pravatar.cc/150?img=9'),
    ChatItem(name: 'Zeynep Çelik', message: 'Görüşürüz 👋', time: 'Pzt', unreadCount: 0, avatarUrl: 'https://i.pravatar.cc/150?img=1'),
    ChatItem(name: 'Can', message: 'Maç kaç kaç bitti?', time: 'Paz', unreadCount: 0, avatarUrl: 'https://i.pravatar.cc/150?img=3'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Telegram', style: TextStyle(fontWeight: FontWeight.w600)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (context, index) => const Padding(
          padding: EdgeInsets.only(left: 70.0),
          child: Divider(height: 1, color: Colors.black12),
        ),
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(chat.avatarUrl),
            ),
            title: Text(
              chat.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              chat.message,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 15, color: Colors.black54),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat.time,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                if (chat.unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Color(0xFFC7CDD3), // Telegram'ın okunmamış mesaj rozeti rengi (sessiz) veya yeşil/mavi yapılabilir
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${chat.unreadCount}',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  )
                else
                  const SizedBox(height: 24), // Hizalamayı korumak için boşluk
              ],
            ),
            onTap: () {
              // Sohbete tıklama eylemi
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: const CircleBorder(),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }

  // Sol Menu (Drawer) Tasarımı
  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Color(0xFF517DA2),
            ),
            accountName: Text('Kullanıcı Adı', style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: Text('+90 555 123 45 67'),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
            ),
            otherAccountsPictures: [
              Icon(Icons.brightness_3, color: Colors.white), // Tema değiştirme ikonu gibi
            ],
          ),
          ListTile(
            leading: const Icon(Icons.group),
            title: const Text('Yeni Grup'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Kişiler'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.call),
            title: const Text('Aramalar'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.bookmark_border),
            title: const Text('Kayıtlı Mesajlar'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Ayarlar'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person_add),
            title: const Text('Arkadaşlarını Davet Et'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Telegram Özellikleri'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}