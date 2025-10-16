import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ButtonExamplesScreen(),
    );
  }
}

class ButtonExamplesScreen extends StatefulWidget {
  const ButtonExamplesScreen({super.key});

  @override
  State<ButtonExamplesScreen> createState() => _ButtonExamplesScreenState();
}

class _ButtonExamplesScreenState extends State<ButtonExamplesScreen> {
  bool isLoading = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Button Examples',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ELEVATED BUTTONS SECTION
            const SectionHeader(title: 'Elevated Buttons'),
            const SizedBox(height: 12),

            // 1. Basic Elevated Button
            const Text(
              '1. Basic Elevated Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                showMessage('Basic Elevated Button Pressed');
              },
              child: const Text('Click Me'),
            ),
            const SizedBox(height: 16),

            // 2. Elevated Button with Icon
            const Text(
              '2. Elevated Button with Icon',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                showMessage('Icon Button Pressed');
              },
              icon: const Icon(Icons.send),
              label: const Text('Send Message'),
            ),
            const SizedBox(height: 16),

            // 3. Disabled Elevated Button
            const Text(
              '3. Disabled Elevated Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: null,
              child: const Text('Disabled Button'),
            ),
            const SizedBox(height: 16),

            // 4. Custom Styled Elevated Button
            const Text(
              '4. Custom Styled Elevated Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                showMessage('Custom Button Pressed');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Custom Style'),
            ),
            const SizedBox(height: 16),

            // 5. Elevated Button with Shadow
            const Text(
              '5. Elevated Button with Shadow',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                showMessage('Shadow Button Pressed');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: Colors.orange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('With Shadow'),
            ),
            const SizedBox(height: 16),

            // 6. Full Width Elevated Button
            const Text(
              '6. Full Width Elevated Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showMessage('Full Width Button Pressed');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Full Width Button'),
              ),
            ),
            const SizedBox(height: 16),

            // 7. Rounded Elevated Button
            const Text(
              '7. Rounded Elevated Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                showMessage('Rounded Button Pressed');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
              child: const Text('Rounded Button'),
            ),
            const SizedBox(height: 16),

            // 8. Loading Button
            const Text(
              '8. Loading Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () {
                      setState(() {
                        isLoading = true;
                      });
                      Future.delayed(const Duration(seconds: 2), () {
                        setState(() {
                          isLoading = false;
                        });
                        showMessage('Loading Complete');
                      });
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Load Data'),
            ),
            const SizedBox(height: 24),

            // TEXT BUTTONS SECTION
            const SectionHeader(title: 'Text Buttons'),
            const SizedBox(height: 12),

            // 9. Basic Text Button
            const Text(
              '9. Basic Text Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                showMessage('Basic Text Button Pressed');
              },
              child: const Text('Click Me'),
            ),
            const SizedBox(height: 16),

            // 10. Text Button with Icon
            const Text(
              '10. Text Button with Icon',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () {
                showMessage('Text Icon Button Pressed');
              },
              icon: const Icon(Icons.download),
              label: const Text('Download'),
            ),
            const SizedBox(height: 16),

            // 11. Disabled Text Button
            const Text(
              '11. Disabled Text Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: null,
              child: const Text('Disabled Button'),
            ),
            const SizedBox(height: 16),

            // 12. Custom Styled Text Button
            const Text(
              '12. Custom Styled Text Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                showMessage('Custom Text Button Pressed');
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Custom Style'),
            ),
            const SizedBox(height: 16),

            // 13. Text Button with Background
            const Text(
              '13. Text Button with Background',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                showMessage('Background Text Button Pressed');
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.indigo,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('With Background'),
            ),
            const SizedBox(height: 16),

            // 14. Full Width Text Button
            const Text(
              '14. Full Width Text Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  showMessage('Full Width Text Button Pressed');
                },
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Full Width Text Button'),
              ),
            ),
            const SizedBox(height: 24),

            // OUTLINED BUTTONS SECTION
            const SectionHeader(title: 'Outlined Buttons'),
            const SizedBox(height: 12),

            // 15. Basic Outlined Button
            const Text(
              '15. Basic Outlined Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                showMessage('Basic Outlined Button Pressed');
              },
              child: const Text('Click Me'),
            ),
            const SizedBox(height: 16),

            // 16. Outlined Button with Icon
            const Text(
              '16. Outlined Button with Icon',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                showMessage('Outlined Icon Button Pressed');
              },
              icon: const Icon(Icons.favorite),
              label: const Text('Like'),
            ),
            const SizedBox(height: 16),

            // 17. Disabled Outlined Button
            const Text(
              '17. Disabled Outlined Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: null,
              child: const Text('Disabled Button'),
            ),
            const SizedBox(height: 16),

            // 18. Custom Styled Outlined Button
            const Text(
              '18. Custom Styled Outlined Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                showMessage('Custom Outlined Button Pressed');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.green,
                side: const BorderSide(
                  color: Colors.green,
                  width: 2,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Custom Style'),
            ),
            const SizedBox(height: 16),

            // 19. Outlined Button with Thick Border
            const Text(
              '19. Outlined Button with Thick Border',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                showMessage('Thick Border Button Pressed');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.orange,
                side: const BorderSide(
                  color: Colors.orange,
                  width: 3,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Thick Border'),
            ),
            const SizedBox(height: 16),

            // 20. Full Width Outlined Button
            const Text(
              '20. Full Width Outlined Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  showMessage('Full Width Outlined Button Pressed');
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.purple,
                  side: const BorderSide(
                    color: Colors.purple,
                    width: 2,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Full Width Outlined Button'),
              ),
            ),
            const SizedBox(height: 16),

            // 21. Rounded Outlined Button
            const Text(
              '21. Rounded Outlined Button',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                showMessage('Rounded Outlined Button Pressed');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.pink,
                side: const BorderSide(
                  color: Colors.pink,
                  width: 2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
              child: const Text('Rounded Outlined'),
            ),
            const SizedBox(height: 16),

            // 22. Outlined Button with Background on Hover
            const Text(
              '22. Outlined Button with Custom Colors',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                showMessage('Custom Color Button Pressed');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.teal,
                side: const BorderSide(
                  color: Colors.teal,
                  width: 2,
                ),
                backgroundColor: Colors.teal.withOpacity(0.1),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Custom Colors'),
            ),
            const SizedBox(height: 24),

            // BUTTON COMBINATIONS
            const SectionHeader(title: 'Button Combinations'),
            const SizedBox(height: 12),

            // 23. Button Row
            const Text(
              '23. Button Row',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    showMessage('Save Pressed');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Save'),
                ),
                OutlinedButton(
                  onPressed: () {
                    showMessage('Cancel Pressed');
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  child: const Text('Cancel'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 24. Icon Only Buttons
            const Text(
              '24. Icon Only Buttons',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    showMessage('Edit Pressed');
                  },
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Icon(Icons.edit),
                ),
                OutlinedButton(
                  onPressed: () {
                    showMessage('Delete Pressed');
                  },
                  style: OutlinedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  child: const Icon(Icons.delete),
                ),
                TextButton(
                  onPressed: () {
                    showMessage('Share Pressed');
                  },
                  style: TextButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                    foregroundColor: Colors.green,
                  ),
                  child: const Icon(Icons.share),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Section Header Widget
class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}