import 'package:flutter/material.dart';

void main() {
  runApp(const YemeniWallets());
}

class YemeniWallets extends StatelessWidget {
  const YemeniWallets({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المحافظ اليمنية',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087E78),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isArabic = true;

  final List<Map<String, dynamic>> wallets = [
    {
      'name': 'جيب',
      'balance': 0.0,
      'icon': Icons.account_balance_wallet,
    },
    {
      'name': 'جوالي',
      'balance': 0.0,
      'icon': Icons.wallet,
    },
    {
      'name': 'محفظتي',
      'balance': 0.0,
      'icon': Icons.account_balance,
    },
    {
      'name': 'كاك بنك',
      'balance': 0.0,
      'icon': Icons.business,
    },
  ];

  double get totalBalance {
    return wallets.fold(
      0,
      (sum, wallet) => sum + wallet['balance'],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,

      child: Scaffold(

        backgroundColor: const Color(0xFFF4F7F8),

        appBar: AppBar(
          backgroundColor: const Color(0xFF087E78),
          foregroundColor: Colors.white,

          title: Text(
            isArabic ? 'المحافظ اليمنية' : 'Yemeni Wallets',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          actions: [
            IconButton(
              icon: const Icon(Icons.language),
              onPressed: () {
                setState(() {
                  isArabic = !isArabic;
                });
              },
            ),

            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () {},
            ),
          ],
        ),

        body: ListView(
          padding: const EdgeInsets.all(16),

          children: [

            // بطاقة إجمالي الأرصدة

            Container(
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF087E78),
                    Color(0xFF123D52),
                  ],
                ),

                borderRadius: BorderRadius.circular(22),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    isArabic
                        ? 'إجمالي أرصدتك'
                        : 'Total Balance',

                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    '${totalBalance.toStringAsFixed(0)} '
                    '${isArabic ? 'ريال يمني' : 'YER'}',

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    isArabic
                        ? 'الأرصدة المدخلة يدوياً'
                        : 'Manually entered balances',

                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // عنوان المحافظ

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  isArabic ? 'محافظي' : 'My Wallets',

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${wallets.length} ${isArabic ? 'محافظ' : 'Wallets'}',
                ),
              ],
            ),

            const SizedBox(height: 15),

            // قائمة المحافظ

            ...wallets.map((wallet) {

              return Card(
                elevation: 0,

                margin: const EdgeInsets.only(bottom: 12),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                ),

                child: ListTile(

                  contentPadding:
                      const EdgeInsets.all(12),

                  leading: CircleAvatar(
                    radius: 25,

                    backgroundColor:
                        const Color(0xFFE0F1EF),

                    child: Icon(
                      wallet['icon'],
                      color: const Color(0xFF087E78),
                    ),
                  ),

                  title: Text(
                    wallet['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    '${wallet['balance'].toStringAsFixed(0)} '
                    '${isArabic ? 'ريال' : 'YER'}',
                  ),

                  trailing: IconButton(
                    icon: const Icon(Icons.edit),

                    onPressed: () {
                      editBalance(wallet);
                    },
                  ),
                ),
              );

            }),

            const SizedBox(height: 15),

            // تنبيه

            Container(
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: const Color(0xFFFFF3DC),
                borderRadius: BorderRadius.circular(15),
              ),

              child: Text(
                isArabic
                    ? 'تنبيه: الأرصدة الحالية تجريبية ومدخلة يدوياً، وليست أرصدة مباشرة من شركات المحافظ.'
                    : 'Notice: Balances are manually entered, not live provider balances.',

                style: const TextStyle(
                  fontSize: 13,
                ),
              ),
            ),

          ],
        ),

        // القائمة السفلية

        bottomNavigationBar: NavigationBar(

          selectedIndex: 0,

          destinations: [

            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              label: isArabic ? 'الرئيسية' : 'Home',
            ),

            NavigationDestination(
              icon: const Icon(Icons.account_balance_wallet),
              label: isArabic ? 'محافظي' : 'Wallets',
            ),

            NavigationDestination(
              icon: const Icon(Icons.history),
              label: isArabic ? 'العمليات' : 'History',
            ),

            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              label: isArabic ? 'حسابي' : 'Account',
            ),

          ],
        ),
      ),
    );
  }

  // تعديل الرصيد يدوياً

  void editBalance(Map<String, dynamic> wallet) {

    final controller = TextEditingController(
      text: wallet['balance'].toString(),
    );

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: Text(
            isArabic
                ? 'تعديل رصيد ${wallet['name']}'
                : 'Edit ${wallet['name']} balance',
          ),

          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,

            decoration: InputDecoration(
              labelText: isArabic
                  ? 'الرصيد بالريال اليمني'
                  : 'Balance in YER',
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text(
                isArabic ? 'إلغاء' : 'Cancel',
              ),
            ),

            FilledButton(

              onPressed: () {

                final value =
                    double.tryParse(controller.text);

                if (value != null && value >= 0) {

                  setState(() {
                    wallet['balance'] = value;
                  });

                }

                Navigator.pop(context);
              },

              child: Text(
                isArabic ? 'حفظ' : 'Save',
              ),
            ),

          ],
        );
      },
    );
  }
}