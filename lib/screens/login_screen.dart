import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  static const route = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int _currentPage = 0;
  final PageController _pageController = PageController();
  String _selectedCountry = 'Indonesia';
  final TextEditingController _phoneController = TextEditingController();

  final List<Map<String, String>> _slides = [
    {
      'image': 'assets/images/store1.jpg',
      'title': 'Pengalaman Terbaik Menikmati Kopi',
      'desc':
          'Nikmati segelas kopi penuh rasa dari Fore Coffee hanya dalam satu aplikasi.',
    },
    {
      'image': 'assets/images/store2.jpg',
      'title': 'Berbagai Keuntungan Via Fore App',
      'desc':
          'Pesan tanpa antri, dapat promo menarik setiap hari, Fore Poin, dan berbagai promo lainnya.',
    },
    {
      'image': 'assets/images/store3.jpg',
      'title': 'Menikmati Kopi Kapanpun, Di Manapun',
      'desc':
          'Bebas pilih cara pengambilan, bisa pick up di store atau dikirim langsung ke tujuanmu.',
    },
  ];

  // 🔹 Fungsi untuk menampilkan pop-up dialog login
  void _showPhoneDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔙 Tombol kembali + judul
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.green),
                    ),
                    const Spacer(),
                    const Text(
                      "Masuk",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.green),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 10),

                const Text(
                  "Masukkan no telepon",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                const SizedBox(height: 12),

                // 🔢 Input Nomor Telepon
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF3EF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Text("+62",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          Icon(Icons.arrow_drop_down, color: Colors.grey),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          hintText: "8123456789",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 30, thickness: 1),

                // 🔘 Tombol Lanjutkan
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Tutup pop-up
                      Navigator.pushReplacementNamed(context, '/home');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade400,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      "Lanjutkan",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                const Text.rich(
                  TextSpan(
                    text: "Dengan masuk Fore Coffee, kamu telah menyetujui ",
                    style: TextStyle(fontSize: 12),
                    children: [
                      TextSpan(
                        text: "Syarat & Ketentuan",
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: " dan "),
                      TextSpan(
                        text: "Kebijakan Privasi",
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 🖼 Bagian gambar slide
          Expanded(
            flex: 2,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  _slides[index]['image']!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
            ),
          ),

          // 🔘 Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _slides.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
                width: _currentPage == index ? 10 : 6,
                height: _currentPage == index ? 10 : 6,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? const Color(0xFF006241)
                      : Colors.grey.shade400,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          // 📝 Deskripsi dan tombol
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Text(
                  _slides[_currentPage]['title']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF004D34)),
                ),
                const SizedBox(height: 8),
                Text(
                  _slides[_currentPage]['desc']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 24),

                // 🌍 Dropdown Negara
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCountry,
                      icon: const Icon(Icons.arrow_drop_down),
                      isExpanded: true,
                      items: const [
                        DropdownMenuItem(
                          value: 'Indonesia',
                          child: Row(
                            children: [
                              Image(
                                image: AssetImage('assets/images/id.jpg'),
                                width: 24,
                                height: 16,
                              ),
                              SizedBox(width: 8),
                              Text('Indonesia'),
                              
                            ],
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'Singapore',
                          child: Row(
                            children: [
                              Image(
                                image: AssetImage('assets/images/sg.jpg'),
                                width: 24,
                                height: 16,
                              ),
                              SizedBox(width: 8),
                              Text('Singapore'),
                            ],
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() => _selectedCountry = value!);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 🟢 Tombol Masuk → Munculkan pop-up
                ElevatedButton(
                  onPressed: _showPhoneDialog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006241),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Masuk',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 12),

                // Lewati tahap ini
                TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/home'),
                  child: const Text(
                    'Lewati tahap ini',
                    style: TextStyle(
                        color: Color(0xFF006241),
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
