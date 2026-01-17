import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'changePassword.dart';
import 'welcome.dart';

class AccountSettingsPage extends StatelessWidget {
  const AccountSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lime[900],
        title: Text(
          'Account Settings',
          style: GoogleFonts.alegreya(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: user == null
          ? const Center(child: Text('No user logged in'))
          : StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          final data = snapshot.data?.data() ?? {};

          final phone = (data['phone'] ?? '').toString();
          final birthdate = (data['birthdate'] ?? '').toString();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _sectionCard(
                  title: 'Profile',
                  children: [
                    ListTile(
                      leading: const Icon(Icons.email),
                      title: const Text('Email'),
                      subtitle: Text(user.email ?? '-'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.phone),
                      title: const Text('Phone'),
                      subtitle: Text(phone.isEmpty ? 'Not set' : phone),
                      trailing: Icon(Icons.edit, color: Colors.lime[900]),
                      onTap: () async {
                        await _editPhone(context, user.uid, phone);
                      },
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.cake),
                      title: const Text('Birthdate'),
                      subtitle:
                      Text(birthdate.isEmpty ? 'Not set' : birthdate),
                      trailing: Icon(Icons.edit, color: Colors.lime[900]),
                      onTap: () async {
                        await _pickBirthdate(context, user.uid, birthdate);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                _sectionCard(
                  title: 'Security',
                  children: [
                    ListTile(
                      leading: const Icon(Icons.lock),
                      title: const Text('Change Password'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ChangePasswordPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                _sectionCard(
                  title: 'Session',
                  children: [
                    ListTile(
                      leading:
                      const Icon(Icons.logout, color: Colors.red),
                      title: const Text(
                        'Log out',
                        style: TextStyle(color: Colors.red),
                      ),
                      onTap: () async {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const WelcomePage()),
                              (route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _editPhone(BuildContext context, String uid, String current) async {
    final controller = TextEditingController(text: current);

    await showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Edit Phone'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              hintText: 'Enter phone number',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newPhone = controller.text.trim();

                // حفظ على Firestore
                await FirebaseFirestore.instance.collection('users').doc(uid).set(
                  {'phone': newPhone},
                  SetOptions(merge: true),
                );

                if (ctx.mounted) Navigator.pop(ctx);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Phone updated')),
                );
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickBirthdate(
      BuildContext context,
      String uid,
      String current,
      ) async {
    DateTime initial = DateTime(2000, 1, 1);

    // إذا كان مخزن بصيغة yyyy-mm-dd نحاول نقرأه
    if (current.isNotEmpty) {
      try {
        final parts = current.split('-');
        if (parts.length == 3) {
          final y = int.parse(parts[0]);
          final m = int.parse(parts[1]);
          final d = int.parse(parts[2]);
          initial = DateTime(y, m, d);
        }
      } catch (_) {}
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime.now(),
    );

    if (picked == null) return;

    final yyyy = picked.year.toString().padLeft(4, '0');
    final mm = picked.month.toString().padLeft(2, '0');
    final dd = picked.day.toString().padLeft(2, '0');
    final formatted = '$yyyy-$mm-$dd';

    await FirebaseFirestore.instance.collection('users').doc(uid).set(
      {'birthdate': formatted},
      SetOptions(merge: true),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Birthdate updated')),
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: GoogleFonts.alegreya(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.lime[900],
                  ),
                ),
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
