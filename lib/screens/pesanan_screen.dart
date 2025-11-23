import 'package:flutter/material.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Riwayat Pemesanan',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.tune, color: Colors.black),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildOrderCard(
            status: 'Berhasil',
            location: 'Ahmad Yani Lampung',
            date: 'Kamis, 03 Apr 2025 18:41',
            items: '1 Iced Green Tea Jasmine, 1 Iced Butter...',
            total: '2 item • Rp 52.000',
          ),
          buildOrderCard(
            status: 'Berhasil',
            location: 'Antasari, Lampung',
            date: 'Selasa, 10 Des 2024 20:27',
            items: '1 Iced Classic Latte',
            total: '1 item • Rp 24.000',
          ),
          buildOrderCard(
            status: 'Berhasil',
            location: 'Antasari, Lampung',
            date: 'Senin, 02 Des 2024 17:26',
            items: '1 Iced Classic Latte',
            total: '1 item • Rp 16.000',
          ),
          buildOrderCard(
            status: 'Berhasil',
            location: 'Antasari, Lampung',
            date: 'Minggu, 29 Sep 2024 17:55',
            items: '1 Strawberry Ice Blended, 1 Caramel Pr...',
            total: '2 item • Rp 33.000',
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF006241),
        unselectedItemColor: Colors.grey,
        currentIndex: 2, // posisi "Pesanan"
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, '/home');
          } else if (index == 1) {
            Navigator.pushNamed(context, '/voucher');
          } else if (index == 2) {
            // tetap di halaman pesanan
          } else if (index == 3) {
            Navigator.pushNamed(context, '/profile');
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.local_offer_outlined),
            label: 'Voucher',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Pesanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Akun',
          ),
        ],
      ),
    );
  }

  // Widget Kartu Pesanan
  Widget buildOrderCard({
    required String status,
    required String location,
    required String date,
    required String items,
    required String total,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            status,
            style: const TextStyle(
              color: Color(0xFF006241),
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            location,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          Text(
            date,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  items,
                  style: const TextStyle(fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              const Row(
                children: [
                  Text(
                    'Pemesanan via Aplikasi ',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  Icon(Icons.phone_iphone, size: 14, color: Colors.grey),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            total,
            style: const TextStyle(
              color: Color(0xFF006241),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00A86B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              ),
              child: const Text(
                'PESAN LAGI',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
