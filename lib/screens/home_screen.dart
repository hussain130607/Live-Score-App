import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/football_match.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: _onTapLogoutButton,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('football')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong!'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No matches found.'));
          }

          final List<FootballMatch> matchList = snapshot.data!.docs
              .map((doc) => FootballMatch.fromJson(
                    doc.id,
                    doc.data() as Map<String, dynamic>,
                  ))
              .toList();

          return ListView.separated(
            itemCount: matchList.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final FootballMatch match = matchList[index];
              return ListTile(
                leading: CircleAvatar(
                  radius: 8,
                  backgroundColor:
                      match.isRunning ? Colors.green : Colors.grey,
                ),
                title: Text('${match.team1Name} vs ${match.team2Name}'),
                subtitle: Text('Winner Team: ${match.winnerTeam}'),
                trailing: Text(
                  '${match.team1Score}-${match.team2Score}',
                  style: const TextStyle(fontSize: 18),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _onTapLogoutButton() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/sign-in', (_) => false);
    }
  }
}
