import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const PersonalProfileApp());
}

class PersonalProfileApp extends StatefulWidget {
  const PersonalProfileApp({super.key});

  @override
  State<PersonalProfileApp> createState() => _PersonalProfileAppState();
}

class _PersonalProfileAppState extends State<PersonalProfileApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Profile App',
      theme: ThemeData(
        brightness: isDarkMode ? Brightness.dark : Brightness.light,
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(
          isDarkMode ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
        ),
        // cardTheme: CardThemeData(
        //   color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        //   // color: isDarkMode ? const Color.fromARGB(255, 0, 0, 0) : Colors.white,
        //   elevation: 4,
        //   margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(16),
        //   ),
        // ),
        cardTheme: CardThemeData(
          color: isDarkMode ? const Color(0xFF2C2C2C) : Colors.white,
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        listTileTheme: ListTileThemeData(
          textColor: isDarkMode ? Colors.white : Colors.black87,
          iconColor: isDarkMode ? Colors.white : Colors.black54,
          subtitleTextStyle: TextStyle(
            color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
          ),
        ),
      ),

      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile'),
          actions: [
            IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () => setState(() => isDarkMode = !isDarkMode),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Avatar Section
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/profile.jpg'),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Nguyễn Thị Hoài Hà',
                    // style: Theme.of(context).textTheme.headlineSmall,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    'Software Engineering',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),

                  // About Me Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'About Me',
                            // style: Theme.of(context).textTheme.titleLarge,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isDarkMode ? Colors.white : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'I am a 4th year student majoring in Software Engineering, passionate about Flutter programming and building cross-platform applications. '
                            'Enjoy learning new technology and developing innovative products.',
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Skills Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Skills',
                            // style: Theme.of(context).textTheme.titleLarge,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isDarkMode ? Colors.white : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const ListTile(
                            leading: Icon(Icons.code),
                            title: Text('Flutter & Dart'),
                            subtitle: Text('UI Design, State Management'),
                          ),
                          const Divider(),
                          const ListTile(
                            leading: Icon(Icons.web),
                            title: Text('HTML, CSS, JavaScript'),
                            subtitle: Text('Web Frontend Development'),
                          ),
                          const Divider(),
                          const ListTile(
                            leading: Icon(Icons.storage),
                            title: Text('Firebase, PostgreSQL'),
                            subtitle: Text('Database & Authentication'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Social Links Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Social Links',
                            // style: Theme.of(context).textTheme.titleLarge,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isDarkMode ? Colors.white : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const ListTile(
                            leading: Icon(Icons.link),
                            title: Text('GitHub'),
                            subtitle: Text('https://github.com/hanth0509'),
                          ),
                          const Divider(),
                          const ListTile(
                            leading: Icon(Icons.email),
                            title: Text('Email'),
                            subtitle: Text('hoaiha@gmail.com'),
                          ),
                          const Divider(),
                          const ListTile(
                            leading: Icon(Icons.phone),
                            title: Text('Phone'),
                            subtitle: Text('+84 123 456 789'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
