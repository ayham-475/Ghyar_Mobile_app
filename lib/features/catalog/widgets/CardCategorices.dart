import 'package:flutter/material.dart';

class Cardcategorices extends StatelessWidget {
  const Cardcategorices({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Cardicon(
            icon: Icons.person_outlined,
            name: 'Person',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const Users()),
              );
            },
          ),
          const SizedBox(width: 12),
          Cardicon(
            icon: Icons.settings,
            name: 'Setting',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const Settings()),
              );
            },
          ),
          const SizedBox(width: 12),
          Cardicon(
            icon: Icons.card_travel,
            name: 'Cart',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const Carts()),
              );
            },
          ),
          const SizedBox(width: 12),
          Cardicon(
            icon: Icons.facebook_outlined,
            name: 'Facebook',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SimplePage(title: 'Facebook'),
                ),
              );
            },
          ),
          const SizedBox(width: 12),
          Cardicon(
            icon: Icons.phone,
            name: 'Contact',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SimplePage(title: 'Contact'),
                ),
              );
            },
          ),
          const SizedBox(width: 12),
          Cardicon(
            icon: Icons.shop_2_outlined,
            name: 'Shop',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SimplePage(title: 'Shop'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// ويدجت البطاقة (مدمج في نفس الملف بدون استيراد)
class Cardicon extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback onTap;

  const Cardicon({
    super.key,
    required this.icon,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 78,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE6ECF2)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: const Color(0xFF1A5191)),
            const SizedBox(height: 6),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
/// الصفحات المدمجة مؤقتاً في نفس الملف حتى لا تحتاج لأي استيراد
class Users extends StatelessWidget {
  const Users({super.key});

  @override
  Widget build(BuildContext context) => const SimplePage(title: 'Users');
}

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) => const SimplePage(title: 'Settings');
}

class Carts extends StatelessWidget {
  const Carts({super.key});

  @override
  Widget build(BuildContext context) => const SimplePage(title: 'Carts');
}

class SimplePage extends StatelessWidget {
  final String title;
  const SimplePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}