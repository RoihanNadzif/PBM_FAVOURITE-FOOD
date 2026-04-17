import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

class Makanan {
  final String nama;
  final String harga;
  final String lokasi;
  final String foto;
  final int rating;

  const Makanan({
    required this.nama,
    required this.harga,
    required this.lokasi,
    required this.foto,
    required this.rating,
  });}

class AppContent {
  static final List<Makanan> data = [
    Makanan(
      nama: 'bubur ayam',
      harga: 'Mulai dari 12K',
      lokasi: 'Bubur Ayam Halmahera',
      foto: 'assets/images/bubur.png',
      rating: 5,
    ),
    Makanan(
      nama: 'Breakfast Barat',
      harga: 'Mulai dari 15K',
      lokasi: 'Sarapan Bule',
      foto: 'assets/images/bule.png',
      rating: 5,
    ),
    Makanan(
      nama: 'Mie Ayam',
      harga: 'Mulai dari 13K',
      lokasi: 'Mie Apong Sampoerna',
      foto: 'assets/images/apong.png',
      rating: 4,
    ),
    Makanan(
      nama: 'Nasi Goreng',
      harga: 'Mulai dari 10K',
      lokasi: 'Nasi Goreng Bangka ',
      foto: 'assets/images/nasgor.png',
      rating: 3,
    ),
    Makanan(
      nama: 'Soto Ayam',
      harga: 'Mulai dari 15K',
      lokasi: 'Soto Ayam Lamongan',
      foto: 'assets/images/soto.png',
      rating: 3,
    ),
    Makanan(
      nama: 'Bakso',
      harga: 'Mulai dari 8K',
      lokasi: 'Bakso & Mie AyamSumatra',
      foto: 'assets/images/bakso.png',
      rating: 3,
    ),
  ];
}

class Rating extends StatelessWidget {
  final int rating;

  const Rating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        5,
        (index) => Padding(
          padding: const EdgeInsets.only(right: 5),
          child: Icon(
            index < rating ? Icons.star : Icons.star_outline,
            color: Colors.amber,
            size: 24,
          ),
        ),
      ),
    );
  }
}

class MakananCard extends StatefulWidget {
  final Makanan makanan;

  const MakananCard({super.key, required this.makanan});

  @override
  State<MakananCard> createState() => _MakananCardState();
}

class _MakananCardState extends State<MakananCard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.black, width: 3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Image(
              image: AssetImage(widget.makanan.foto),
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.makanan.nama,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Harga: ${widget.makanan.harga}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Lokasi: ${widget.makanan.lokasi}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Rating(rating: widget.makanan.rating),
                  const SizedBox(height: 5),
                  Text(
                    'Rating: ${widget.makanan.rating} / 5',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman utama
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Makanan'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: AppContent.data.length,
        itemBuilder: (context, index) {
          return MakananCard(makanan: AppContent.data[index]);
        },
      ),
    );
  }
}

void main() {
  runApp(DevicePreview(enabled: true, builder: (context) => const Praktikum()));
}

class Praktikum extends StatelessWidget {
  const Praktikum({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Makanan',
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const Home(),
    );
  }
}
