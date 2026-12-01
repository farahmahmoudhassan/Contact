
import 'dart:io';

import 'package:flutter/material.dart';

import 'contact_model.dart';
import 'add_contact_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel> contacts = [];

  final Color backgroundColor = const Color(0xFF29384D);
  final Color creamColor = const Color(0xFFFFF1D4);

  Future<void> openAddContact() async {
    final newContact = await showModalBottomSheet<ContactModel>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: const AddContactScreen(),
        );
      },
    );

    if (newContact != null) {
      setState(() {
        contacts.add(newContact);
      });
    }
  }

  void deleteContact(int index) {
    setState(() {
      contacts.removeAt(index);
    });
  }

  void deleteAllContacts() {
    setState(() {
      contacts.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: false,

        title: Image.asset(
          'assets/image/Group 6.png',
          height: 55,
          alignment: Alignment.centerLeft,
        ),

        actions: [
          if (contacts.isNotEmpty)
            IconButton(
              onPressed: deleteAllContacts,
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.white,
              ),
            ),
        ],
      ),

      body: contacts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/image/list-purple-Xetxuqguwn.png',
              height: 220,
            ),
            const SizedBox(height: 20),
            const Text(
              'There is No Contacts Added Here',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ],
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: contacts.length,
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final contact = contacts[index];

          return Container(
            decoration: BoxDecoration(
              color: creamColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: contact.imagePath != null
                        ? Image.file(
                      File(contact.imagePath!),
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.person,
                            size: 85,
                            color: Color(0xFF29384D),
                          ),
                        );
                      },
                    )
                        : const Center(
                      child: Icon(
                        Icons.person,
                        size: 85,
                        color: Color(0xFF29384D),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(
                        contact.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF29384D),
                        ),
                      ),
                      Text(
                        contact.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF29384D),
                        ),
                      ),
                      Text(
                        contact.phone,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF29384D),
                        ),
                      ),
                      IconButton(
                        onPressed: () => deleteContact(index),
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openAddContact,
        backgroundColor: creamColor,
        child: const Icon(
          Icons.add,
          color: Color(0xFF29384D),
          size: 30,
        ),
      ),
    );
  }
}
