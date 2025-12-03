import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared/model/TemaProvider.dart';
import 'package:shared/model/UserProvider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final temaProvider = Provider.of<Temaprovider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    _controller.text = userProvider.username;

    return Scaffold(
      appBar: AppBar(title: const Text("Ganti Mode")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Input Username
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Nama Pengguna",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // Tombol Simpan & Hapus
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    style: ElevatedButton.styleFrom(
                      foregroundColor:
                          Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                    ),
                    label: const Text("Simpan Username"),
                    onPressed: () {
                      if (_controller.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Nama pengguna belum diisi"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      userProvider.saveUsername(_controller.text.trim());

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Username berhasil disimpan!"),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.delete),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor:
                          Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                    ),
                    label: const Text("Hapus"),
                    onPressed: () {
                      if (userProvider.username.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Tidak ada username untuk dihapus"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      userProvider.deleteUsername();
                      _controller.clear();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Username berhasil dihapus!"),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Mode Gelap dengan Switch + Ikon Bulan/Matahari
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Mode Gelap"),

                Stack(
                  alignment: Alignment.center,
                  children: [
                    Switch(
                      value: temaProvider.ModeGelap,
                      onChanged: (value) => temaProvider.gantitema(value),
                    ),
                    IgnorePointer(
                      child: temaProvider.ModeGelap
                          ? const Icon(Icons.nights_stay, size: 18)
                          : const Icon(Icons.wb_sunny, size: 18),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Username Tersimpan
            Text("Username Tersimpan: ${userProvider.username}"),
          ],
        ),
      ),
    );
  }
}
