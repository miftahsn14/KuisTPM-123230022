import 'package:flutter/material.dart';
import '../models/game_data.dart';
import 'game_detail_page.dart';
import 'login_page.dart';

class GameListPage extends StatefulWidget {
  final String username;
  const GameListPage({super.key, required this.username});

  @override
  State<GameListPage> createState() => _GameListPageState();
}

class _GameListPageState extends State<GameListPage> {
  int _selectedIndex = 0;
  final Set<GameStore> _bookmarkedGames = {};

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // List halaman untuk navigasi
    final List<Widget> _pages = [
      _buildHomeContent(),
      _buildProfileContent(),
    ];

    return Scaffold(
      appBar: AppBar(
        //  Welcome + Username
        title: Text(_selectedIndex == 0 
            ? "Welcome, ${widget.username}" 
            : _selectedIndex == 1 ? "Saved Games" : "Profile"),
        backgroundColor: Colors.blue,
        actions: [
        
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: _buildProfileContent,
            
          ),
          IconButton(
            
            icon: const Icon(Icons.logout),
            onPressed: _logout, // Tombol logout di pojok kanan atas
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blue,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return ListView.builder(
      itemCount: gameList.length,
      itemBuilder: (context, index) {
        final game = gameList[index];
        final isSaved = _bookmarkedGames.contains(game);
        return _buildGameCard(game, isSaved);
      },
    );
  }


  Widget _buildProfileContent() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, size: 80, color: Colors.white),
          ),
          const SizedBox(height: 20),
          Text(
            widget.username,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.pink),
            
          ),
          Text(
            "Miftah Sari Nurjanah",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            
          ),
          Text(
            "123230022",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            
          ),
          Text(
            "Jogging",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            
          ),

        ],
      ),
    );
  }

  Widget _buildGameCard(GameStore game, bool isSaved) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: Image.network(game.imageUrls, width: 60, fit: BoxFit.cover),
        title: Text("${game.name}"),
        subtitle: Text(game.price),
        trailing: IconButton(
          icon: Icon(isSaved ? Icons.favorite : Icons.favorite, color: isSaved ? const Color.fromARGB(255, 243, 33, 33) : null),
          onPressed: () {
            setState(() {
              if (isSaved) {
                _bookmarkedGames.remove(game);
              } else {
                _bookmarkedGames.add(game);
              }
            });
          },
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => gameDetailPage(game: game)),
          );
        },
      ),
    );
  }
}