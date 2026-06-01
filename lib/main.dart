import 'package:flutter/material.dart';

void main() {
  runApp(const VibeBSBApp());
}

class VibeBSBApp extends StatelessWidget {
  const VibeBSBApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vibe BSB',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        primaryColor: const Color(0xFFE02041),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE02041)),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// === TELA DE LOGIN COM VALIDAÇÃO ===
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _fazerLogin() {
    String email = _emailController.text.trim();
    String senha = _passwordController.text;

    if (email.toLowerCase() == 'pedro1@gmail.com' && senha == '123456') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('E-mail ou senha incorretos!'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 120,
                errorBuilder: (context, error, stackTrace) => const Text(
                    'VibeBSB',
                    style: TextStyle(
                        color: Colors.red,
                        fontSize: 32,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 50),
              _buildCustomTextField(
                hint: 'e-mail:',
                isPassword: false,
                controller: _emailController,
              ),
              const SizedBox(height: 16),
              _buildCustomTextField(
                hint: 'senha:',
                isPassword: true,
                controller: _passwordController,
              ),
              const SizedBox(height: 40),
              _buildCustomButton(
                text: 'Login',
                onPressed: _fazerLogin,
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupPage()),
                  );
                },
                child: const Text('Não tem conta? Cadastre-se',
                    style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// === TELA DE CADASTRO ===
class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 120,
                errorBuilder: (context, error, stackTrace) => const Text(
                    'VibeBSB',
                    style: TextStyle(
                        color: Colors.red,
                        fontSize: 32,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 50),
              _buildCustomTextField(hint: 'nome:', isPassword: false),
              const SizedBox(height: 16),
              _buildCustomTextField(hint: 'e-mail:', isPassword: false),
              const SizedBox(height: 16),
              _buildCustomTextField(hint: 'senha:', isPassword: true),
              const SizedBox(height: 40),
              _buildCustomButton(
                text: 'Cadastro',
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const MainScreen()),
                    (Route<dynamic> route) => false,
                  );
                },
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Já tem conta? Faça Login',
                    style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// === WIDGETS REUTILIZÁVEIS PARA O LOGIN/CADASTRO ===
Widget _buildCustomTextField(
    {required String hint,
    required bool isPassword,
    TextEditingController? controller}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 40.0),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade700, fontSize: 16),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
    ),
  );
}

Widget _buildCustomButton(
    {required String text, required VoidCallback onPressed}) {
  return SizedBox(
    width: 200,
    height: 50,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey.shade200,
        foregroundColor: Colors.black87,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onPressed,
      child: Text(text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    ),
  );
}

// === TELA PRINCIPAL E NAVEGAÇÃO ===
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1;

  final List<Widget> _pages = [
    const MapSearchPage(),
    const HomePage(),
    const TrendingPage(),
    const ProfilePage(),
  ];

  Widget _buildIcon(IconData icon, bool isActive) {
    return isActive
        ? Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
                color: Color(0xFFE02041), shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 24),
          )
        : Icon(icon, color: Colors.grey.shade400, size: 28);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -5)),
          ],
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30), topRight: Radius.circular(30)),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            showSelectedLabels: false,
            showUnselectedLabels: false,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                  icon: _buildIcon(Icons.search, _currentIndex == 0),
                  label: 'Busca'),
              BottomNavigationBarItem(
                  icon: _buildIcon(Icons.grid_view_rounded, _currentIndex == 1),
                  label: 'Feed'),
              BottomNavigationBarItem(
                  icon: _buildIcon(
                      Icons.rocket_launch_rounded, _currentIndex == 2),
                  label: 'Em Alta'),
              BottomNavigationBarItem(
                  icon: _buildIcon(
                      Icons.person_outline_rounded, _currentIndex == 3),
                  label: 'Perfil'),
            ],
          ),
        ),
      ),
    );
  }
}

// === TELA 1: BUSCA COM MAPA SIMULADO ===
class MapSearchPage extends StatefulWidget {
  const MapSearchPage({super.key});

  @override
  State<MapSearchPage> createState() => _MapSearchPageState();
}

class _MapSearchPageState extends State<MapSearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: InteractiveViewer(
              minScale: 1.0,
              maxScale: 4.0,
              child: Image.asset(
                'assets/images/mapa.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Text(
                      'Salve um print do mapa como\n"mapa.png" na pasta assets/images/',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10)
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey.shade500),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Buscar eventos...',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

// === TELA 2: FEED (HomePage) ===
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openNewPostMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          height: 250,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Criar Nova Publicação',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ListTile(
                leading: Icon(Icons.photo_camera,
                    color: Theme.of(context).primaryColor),
                title: const Text('Tirar Foto do Evento'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading:
                    Icon(Icons.image, color: Theme.of(context).primaryColor),
                title: const Text('Escolher da Galeria'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Pedro',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              Image.asset('assets/images/logo.png',
                  height: 30,
                  errorBuilder: (context, error, stackTrace) => const Text(
                      'VibeBSB',
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              InkWell(
                onTap: () => _openNewPostMenu(context),
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300, width: 2),
                  ),
                  child: const Icon(Icons.add, color: Colors.grey, size: 30),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const InteractivePostCard(
            userName: 'Comunidade Otaku BSB',
            location: 'Parque da Cidade',
            eventTitle: '14º Festival do Japão Brasília',
            imageAssetPath: 'assets/images/festival.jpg',
            initialLikes: 15,
            comments: '3',
          ),
          const SizedBox(height: 16),
          const InteractivePostCard(
            userName: 'Tech Geeks DF',
            location: 'Estádio Mané Garrincha',
            eventTitle: 'Campus Party Brasil (CPBR18)',
            imageAssetPath: 'assets/images/cpbr.jpg',
            initialLikes: 12,
            comments: '3',
          ),
          const SizedBox(height: 16),
          const InteractivePostCard(
            userName: 'Roda de Samba Oficial',
            location: 'Águas Claras',
            eventTitle: 'Samba no Parque - Edição Águas Claras',
            imageAssetPath: 'assets/images/samba.png',
            initialLikes: 10,
            comments: '2',
          ),
        ],
      ),
    );
  }
}

// === WIDGET: CARD INTERATIVO ===
class InteractivePostCard extends StatefulWidget {
  final String userName;
  final String location;
  final String eventTitle;
  final String imageAssetPath;
  final int initialLikes;
  final String comments;

  const InteractivePostCard({
    super.key,
    required this.userName,
    required this.location,
    required this.eventTitle,
    required this.imageAssetPath,
    required this.initialLikes,
    required this.comments,
  });

  @override
  State<InteractivePostCard> createState() => _InteractivePostCardState();
}

class _InteractivePostCardState extends State<InteractivePostCard> {
  bool isLiked = false;
  bool isSaved = false;
  late int likesCount;

  @override
  void initState() {
    super.initState();
    likesCount = widget.initialLikes;
  }

  void _toggleLike() {
    setState(() {
      isLiked = !isLiked;
      isLiked ? likesCount++ : likesCount--;
    });
  }

  void _toggleSave() {
    setState(() {
      isSaved = !isSaved;
    });
  }

  void _openDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EventDetailsPage(
          eventTitle: widget.eventTitle,
          imageAssetPath: widget.imageAssetPath,
          location: widget.location,
          initialCommentsCount: widget.comments,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 5))
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: _openDetails,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.transparent,
                      backgroundImage: AssetImage('assets/images/icon.png'),
                      radius: 20,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.userName,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 14)),
                        Text(widget.location,
                            style: TextStyle(
                                color: Colors.grey.shade500, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(widget.imageAssetPath,
                      height: 180, width: double.infinity, fit: BoxFit.cover),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 16.0, right: 16.0, top: 12.0),
                child: Text(widget.eventTitle,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 4.0, right: 16.0, top: 4.0, bottom: 8.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(isLiked
                          ? Icons.thumb_up
                          : Icons.thumb_up_alt_outlined),
                      color: isLiked
                          ? Theme.of(context).primaryColor
                          : Colors.grey.shade600,
                      onPressed: _toggleLike,
                    ),
                    Text('$likesCount Likes',
                        style: TextStyle(
                            color: Colors.grey.shade700, fontSize: 13)),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.chat_bubble_outline),
                      color: Colors.grey.shade600,
                      onPressed: _openDetails,
                    ),
                    Text('${widget.comments} Comentários',
                        style: TextStyle(
                            color: Colors.grey.shade700, fontSize: 13)),
                    const Spacer(),
                    IconButton(
                      icon: Icon(isSaved ? Icons.star : Icons.star_border),
                      color: isSaved
                          ? Theme.of(context).primaryColor
                          : Colors.grey.shade600,
                      onPressed: _toggleSave,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// === TELA 3: EM ALTA (TrendingPage) ===
class TrendingPage extends StatelessWidget {
  const TrendingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Center(
            child: Image.asset('assets/images/logo.png',
                height: 30,
                errorBuilder: (context, error, stackTrace) => const Text(
                    'VibeBSB',
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold))),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
                  width: 1.5),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Hashtags em alta',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Icon(Icons.more_horiz,
                        color: Theme.of(context).primaryColor),
                  ],
                ),
                const SizedBox(height: 20),
                _buildHashtagItem('#InovaçãoDF', '15 publicações'),
                const SizedBox(height: 16),
                _buildHashtagItem('#CampusPartyBrasil', '20 publicações'),
                const SizedBox(height: 16),
                _buildHashtagItem('#SambaBSB', '10 publicações'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const InteractivePostCard(
            userName: 'Tech Geeks DF',
            location: 'Estádio Mané Garrincha',
            eventTitle: 'Campus Party Brasil (CPBR18)',
            imageAssetPath: 'assets/images/cpbr.jpg',
            initialLikes: 12,
            comments: '4',
          ),
        ],
      ),
    );
  }

  Widget _buildHashtagItem(String hashtag, String count) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(hashtag,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        const SizedBox(height: 2),
        Text(count,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
      ],
    );
  }
}

// === TELA 4: PERFIL (ProfilePage) ===
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Perfil',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              IconButton(
                icon:
                    Icon(Icons.settings, color: Theme.of(context).primaryColor),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Sair da conta',
                            style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold)),
                        content: const Text(
                            'Tem certeza que deseja sair do aplicativo?',
                            style: TextStyle(fontFamily: 'Poppins')),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancelar',
                                style: TextStyle(color: Colors.grey)),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const LoginPage()),
                                (Route<dynamic> route) => false,
                              );
                            },
                            child: const Text('Sair',
                                style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage('assets/images/icon.png'),
                backgroundColor: Colors.transparent,
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pedro',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Estudante',
                      style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.w600)),
                ],
              ),
              const Spacer(),
              RichText(
                text: TextSpan(
                  children: [
                    const TextSpan(
                        text: '100',
                        style: TextStyle(
                            color: Colors.amber,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins')),
                    TextSpan(
                        text: 'M ',
                        style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins')),
                    TextSpan(
                        text: 'Points',
                        style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins')),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          const InteractivePostCard(
            userName: 'Pedro',
            location: 'Águas Claras',
            eventTitle: 'Samba no Parque - Edição Águas Claras',
            imageAssetPath: 'assets/images/samba.png',
            initialLikes: 21,
            comments: '3',
          ),
        ],
      ),
    );
  }
}

// === TELA DE DETALHES DO EVENTO COM COMENTÁRIOS ===
class EventDetailsPage extends StatefulWidget {
  final String eventTitle;
  final String imageAssetPath;
  final String location;
  final String initialCommentsCount;

  const EventDetailsPage({
    super.key,
    required this.eventTitle,
    required this.imageAssetPath,
    required this.location,
    required this.initialCommentsCount,
  });

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  final TextEditingController _commentController = TextEditingController();

  final List<String> _commentsList = [
    'Que evento incrível! Mal posso esperar.',
    'A organização está de parabéns 👏',
    'Alguém sabe se vai ter estacionamento no local?',
  ];

  void _addComment() {
    if (_commentController.text.trim().isNotEmpty) {
      setState(() {
        _commentsList.add(_commentController.text.trim());
        _commentController.clear();
      });
      FocusScope.of(context).unfocus();
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Comentários', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Image.asset(widget.imageAssetPath,
              width: double.infinity, height: 200, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.eventTitle,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.grey, size: 16),
                    const SizedBox(width: 4),
                    Text(widget.location,
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                const Divider(height: 30),
                Text('${_commentsList.length} Comentários',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: _commentsList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.grey,
                        child:
                            Icon(Icons.person, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(_commentsList[index]),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5))
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage('assets/images/icon.png'),
                    backgroundColor: Colors.transparent,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: 'Adicione um comentário...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                      ),
                      onSubmitted: (_) => _addComment(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon:
                        Icon(Icons.send, color: Theme.of(context).primaryColor),
                    onPressed: _addComment,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
