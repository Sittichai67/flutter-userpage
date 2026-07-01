// lib/pfp.dart
import 'package:flutter/material.dart';

class UserProfile {
  final String name;
  final int level;
  final int currentXp;
  final int maxXp;
  final int streakDays;

  UserProfile({
    required this.name,
    required this.level,
    required this.currentXp,
    required this.maxXp,
    required this.streakDays,
  });
}

class Transaction {
  final String title;
  final String dateTime;
  final String xpChange;
  final bool isPositive;

  Transaction({
    required this.title,
    required this.dateTime,
    required this.xpChange,
    required this.isPositive,
  });
}

final mockProfile = UserProfile(
  name: "สิทธิชัย ลบยุทธ",
  level: 5,
  currentXp: 350,
  maxXp: 500,
  streakDays: 12,
);

final List<Map<String, dynamic>> mockAchievements = [
  {"label": "ออกกำลังกาย", "icon": Icons.eco, "isLocked": false},
  {"label": "กินน้ำ", "icon": Icons.shopping_bag, "isLocked": false},
  {"label": "อ่านหนังสือ", "icon": Icons.map, "isLocked": false},
  {"label": "ซักผ้า", "icon": Icons.card_giftcard, "isLocked": false},
  {"label": "ตากผ้า", "icon": Icons.lock, "isLocked": true},
];

final List<Transaction> mockTransactions = [
  Transaction(title: "ออกกำลังกาย", dateTime: "02/09/2568 • 14:32", xpChange: "+10 XP", isPositive: true),
  Transaction(title: "กินน้ำ", dateTime: "01/09/2568 • 10:18", xpChange: "+5 XP", isPositive: true),
  Transaction(title: "ไม่อ่านหนังสือ", dateTime: "03/08/2568 • 17:45", xpChange: "-50 XP", isPositive: false),
  Transaction(title: "ซักผ้า", dateTime: "28/07/2568 • 09:20", xpChange: "+20 XP", isPositive: true),
];

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ส่วนโปรไฟล์
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(mockProfile.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        Text('Level ${mockProfile.level}', style: TextStyle(color: Colors.green[700])),
                        Text('XP: ${mockProfile.currentXp} / ${mockProfile.maxXp}'),
                        Text('ใช้แอปต่อเนื่อง: ${mockProfile.streakDays} วัน 🔥'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),
            
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Achievements', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () {},
                  child: const Text('ดูทั้งหมด >', style: TextStyle(color: Colors.green)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            
            SizedBox(
              height: 100, 
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: mockAchievements.length,
                itemBuilder: (context, index) {
                  final item = mockAchievements[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 16.0), 
                    child: Column(
                      children: [
                        Opacity(
                          opacity: item['isLocked'] ? 0.4 : 1.0,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.amber[100],
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.amber, width: 2),
                              boxShadow: const [
                                BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                              ],
                            ),
                            child: Icon(item['icon'], color: Colors.amber[800], size: 30),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item['label'],
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 25),
            const Text('ประวัติทำรายการ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: mockTransactions.length,
              itemBuilder: (context, index) {
                final item = mockTransactions[index];
                return Card(
                  child: ListTile(
                    leading: Icon(
                      item.isPositive ? Icons.add_circle : Icons.remove_circle,
                      color: item.isPositive ? Colors.green : Colors.red,
                    ),
                    title: Text(item.title, style: const TextStyle(fontSize: 14)),
                    subtitle: Text(item.dateTime, style: const TextStyle(fontSize: 11)),
                    trailing: Text(
                      item.xpChange,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: item.isPositive ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}