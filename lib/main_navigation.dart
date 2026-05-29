import 'package:flutter/material.dart';
import 'doctor_pages.dart'; // Import halaman profil dokter
import 'global_state.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeTab(),
    JadwalTab(),
    ProfileTab(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Jadwal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        backgroundColor: const Color(0xFF1C2B4B), 
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    
    final categories = [
      {'title': 'Dokter Umum', 'icon': Icons.medical_services},
      {'title': 'Dokter Gigi', 'icon': Icons.health_and_safety},
      {'title': 'Dokter Anak', 'icon': Icons.child_care},
      {'title': 'Dokter Hewan', 'icon': Icons.pets},
      {'title': 'Dokter Mata', 'icon': Icons.visibility},
      {'title': 'Dokter THT', 'icon': Icons.hearing},
      {'title': 'Dokter Spesialis Mata', 'icon': Icons.remove_red_eye},
      {'title': 'Dokter Bedah Syaraf', 'icon': Icons.psychology},
      {'title': 'Dokter Penyakit Dalam', 'icon': Icons.favorite},
      {'title': 'Dokter Otak', 'icon': Icons.psychology_outlined},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6), 
      appBar: AppBar(
        title: const Text('PRAKTIKUM PAB', style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, 
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // Navigasi ke profil dokter yang sudah dibuat sebelumnya
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DoctorProfilePage(category: categories[index]['title'] as String),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300], 
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(categories[index]['icon'] as IconData, size: 50, color: Colors.grey[600]),
                    const SizedBox(height: 10),
                    Text(
                      categories[index]['title'] as String,
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800]),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class JadwalTab extends StatelessWidget {
  const JadwalTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6),
      appBar: AppBar(
        title: const Text('Jadwal Janji Temu', style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ValueListenableBuilder<List<Map<String, dynamic>>>(
        valueListenable: GlobalState.appointments,
        builder: (context, appointmentsList, child) {
          if (appointmentsList.isEmpty) {
            return const Center(child: Text('Belum ada janji temu'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: appointmentsList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 15),
            itemBuilder: (context, index) {
              final appointment = appointmentsList[index];
              return _buildJadwalCard(
                appointment['doctor'] as String, 
                appointment['spesialis'] as String, 
                appointment['waktu'] as String, 
                isDone: appointment['isDone'] as bool,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildJadwalCard(String doctor, String spesialis, String waktu, {bool isDone = false}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDone ? Colors.grey[200] : Colors.blue[50],
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.calendar_month, color: isDone ? Colors.grey : Colors.blue[600]),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doctor, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(spesialis, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                const SizedBox(height: 5),
                Text(waktu, style: TextStyle(fontWeight: FontWeight.bold, color: isDone ? Colors.grey : Colors.blue[800], fontSize: 13)),
              ],
            ),
          ),
          if (isDone)
            const Icon(Icons.check_circle, color: Colors.green)
          else
            const Icon(Icons.access_time, color: Colors.orange)
        ],
      ),
    );
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), 
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Image
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: AssetImage('assets/tugas kania.jpg'), // Profile photo
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Rafi Haidar Sastra Wijaya',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              'Pasien / 1462300093',
              style: TextStyle(fontSize: 13, color: Colors.grey[500]),
            ),
            const SizedBox(height: 5),
            Text(
              'rhdrafi@gmail.com',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 2),
            Text(
              'Surabaya',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 2),
            Text(
              'IG: @rafh523',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 25),
            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStatBox('3', 'Kunjungan'),
                const SizedBox(width: 15),
                _buildStatBox('1', 'Janji Aktif'),
              ],
            ),
            const SizedBox(height: 30),
            // Menu Items
            _buildMenuItem(Icons.bar_chart, 'Riwayat Kesehatan'),
            _buildMenuItem(Icons.folder_open, 'Berkas Medis'),
            _buildMenuItem(Icons.assignment, 'Hasil Pemeriksaan'),
            _buildMenuItem(Icons.person_add_alt_1, 'Ajak Teman'),
            _buildMenuItem(Icons.image_outlined, 'Pengaturan Akun'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String value, String label) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        onTap: () {},
      ),
    );
  }
}
