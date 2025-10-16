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
      home: const LayoutExamplesScreen(),
    );
  }
}

class LayoutExamplesScreen extends StatelessWidget {
  const LayoutExamplesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Layout Examples',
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
            // ROW LAYOUTS SECTION
            const SectionHeader(
              title: 'Row Layouts (Horizontal)',
              icon: Icons.horizontal_distribute,
            ),
            const SizedBox(height: 16),

            // 1. Basic Row
            const ExampleTitle(title: '1. Basic Row'),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    color: Colors.red,
                    child: const Center(
                      child: Text(
                        '1',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 60,
                    height: 60,
                    color: Colors.green,
                    child: const Center(
                      child: Text(
                        '2',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 60,
                    height: 60,
                    color: Colors.blue,
                    child: const Center(
                      child: Text(
                        '3',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2. Row with MainAxisAlignment - Start
            const ExampleTitle(title: '2. Row - MainAxisAlignment.start'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  const SizedBox(width: 10),
                  _buildColorBox(Colors.green, '2'),
                  const SizedBox(width: 10),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3. Row with MainAxisAlignment - Center
            const ExampleTitle(title: '3. Row - MainAxisAlignment.center'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  const SizedBox(width: 10),
                  _buildColorBox(Colors.green, '2'),
                  const SizedBox(width: 10),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 4. Row with MainAxisAlignment - End
            const ExampleTitle(title: '4. Row - MainAxisAlignment.end'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  const SizedBox(width: 10),
                  _buildColorBox(Colors.green, '2'),
                  const SizedBox(width: 10),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 5. Row with MainAxisAlignment - SpaceBetween
            const ExampleTitle(
                title: '5. Row - MainAxisAlignment.spaceBetween'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  _buildColorBox(Colors.green, '2'),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 6. Row with MainAxisAlignment - SpaceAround
            const ExampleTitle(
                title: '6. Row - MainAxisAlignment.spaceAround'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  _buildColorBox(Colors.green, '2'),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 7. Row with MainAxisAlignment - SpaceEvenly
            const ExampleTitle(
                title: '7. Row - MainAxisAlignment.spaceEvenly'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  _buildColorBox(Colors.green, '2'),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 8. Row with CrossAxisAlignment
            const ExampleTitle(title: '8. Row - CrossAxisAlignment Variations'),
            Container(
              width: double.infinity,
              height: 120,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    color: Colors.red,
                    child: const Center(
                      child: Text('Top', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 50,
                    height: 80,
                    color: Colors.green,
                    child: const Center(
                      child:
                          Text('Mid', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 50,
                    height: 60,
                    color: Colors.blue,
                    child: const Center(
                      child: Text('Var', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 9. Row with Expanded Widget
            const ExampleTitle(title: '9. Row with Expanded Widgets'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 60,
                      color: Colors.red,
                      child: const Center(
                        child: Text('Flex 1',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 60,
                      color: Colors.green,
                      child: const Center(
                        child: Text('Flex 2',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 60,
                      color: Colors.blue,
                      child: const Center(
                        child: Text('Flex 1',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 10. Row with Icons
            const ExampleTitle(title: '10. Row with Icons'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.home, color: Colors.blue),
                      ),
                      const SizedBox(height: 8),
                      const Text('Home'),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.favorite, color: Colors.green),
                      ),
                      const SizedBox(height: 8),
                      const Text('Favorite'),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.settings, color: Colors.orange),
                      ),
                      const SizedBox(height: 8),
                      const Text('Settings'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // COLUMN LAYOUTS SECTION
            const SectionHeader(
              title: 'Column Layouts (Vertical)',
              icon: Icons.vertical_distribute,
            ),
            const SizedBox(height: 16),

            // 11. Basic Column
            const ExampleTitle(title: '11. Basic Column'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 50,
                    color: Colors.red,
                    child: const Center(
                      child: Text('1',
                          style: TextStyle(color: Colors.white, fontSize: 20)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    height: 50,
                    color: Colors.green,
                    child: const Center(
                      child: Text('2',
                          style: TextStyle(color: Colors.white, fontSize: 20)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    height: 50,
                    color: Colors.blue,
                    child: const Center(
                      child: Text('3',
                          style: TextStyle(color: Colors.white, fontSize: 20)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 12. Column with MainAxisAlignment - Start
            const ExampleTitle(title: '12. Column - MainAxisAlignment.start'),
            Container(
              width: double.infinity,
              height: 250,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  const SizedBox(height: 10),
                  _buildColorBox(Colors.green, '2'),
                  const SizedBox(height: 10),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 13. Column with MainAxisAlignment - Center
            const ExampleTitle(title: '13. Column - MainAxisAlignment.center'),
            Container(
              width: double.infinity,
              height: 250,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  const SizedBox(height: 10),
                  _buildColorBox(Colors.green, '2'),
                  const SizedBox(height: 10),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 14. Column with MainAxisAlignment - SpaceBetween
            const ExampleTitle(
                title: '14. Column - MainAxisAlignment.spaceBetween'),
            Container(
              width: double.infinity,
              height: 250,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  _buildColorBox(Colors.green, '2'),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 15. Column with CrossAxisAlignment
            const ExampleTitle(
                title: '15. Column - CrossAxisAlignment.start'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 100,
                    height: 50,
                    color: Colors.red,
                    child: const Center(
                      child: Text('Small',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 200,
                    height: 50,
                    color: Colors.green,
                    child: const Center(
                      child: Text('Medium',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 150,
                    height: 50,
                    color: Colors.blue,
                    child: const Center(
                      child: Text('Large',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 16. Column with Expanded
            const ExampleTitle(title: '16. Column with Expanded Widgets'),
            Container(
              width: double.infinity,
              height: 300,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      color: Colors.red,
                      child: const Center(
                        child: Text('Flex 1',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: double.infinity,
                      color: Colors.green,
                      child: const Center(
                        child: Text('Flex 2',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      color: Colors.blue,
                      child: const Center(
                        child: Text('Flex 1',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // STACK LAYOUTS SECTION
            const SectionHeader(
              title: 'Stack Layouts (Overlapping)',
              icon: Icons.layers,
            ),
            const SizedBox(height: 16),

            // 17. Basic Stack
            const ExampleTitle(title: '17. Basic Stack'),
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Stack(
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    color: Colors.red,
                    child: const Center(
                      child: Text('Bottom',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  Positioned(
                    left: 30,
                    top: 30,
                    child: Container(
                      width: 120,
                      height: 120,
                      color: Colors.green,
                      child: const Center(
                        child: Text('Middle',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 60,
                    top: 60,
                    child: Container(
                      width: 90,
                      height: 90,
                      color: Colors.blue,
                      child: const Center(
                        child:
                            Text('Top', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 18. Stack with Positioned
            const ExampleTitle(title: '18. Stack with Positioned Widgets'),
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: Colors.grey[300],
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      width: 80,
                      height: 60,
                      color: Colors.red,
                      child: const Center(
                        child: Text('Top Left',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 80,
                      height: 60,
                      color: Colors.green,
                      child: const Center(
                        child: Text('Top Right',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Container(
                      width: 80,
                      height: 60,
                      color: Colors.blue,
                      child: const Center(
                        child: Text('Bottom L',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      width: 80,
                      height: 60,
                      color: Colors.orange,
                      child: const Center(
                        child: Text('Bottom R',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: Colors.purple,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text('Center',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 19. Stack with Alignment
            const ExampleTitle(title: '19. Stack with Alignment'),
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 180,
                    height: 180,
                    color: Colors.red.withOpacity(0.5),
                  ),
                  Container(
                    width: 120,
                    height: 120,
                    color: Colors.green.withOpacity(0.5),
                  ),
                  Container(
                    width: 60,
                    height: 60,
                    color: Colors.blue.withOpacity(0.8),
                    child: const Center(
                      child: Text('Center',
                          style: TextStyle(color: Colors.white, fontSize: 10)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 20. Stack with Card Effect
            const ExampleTitle(title: '20. Stack - Profile Card Example'),
            Container(
              width: double.infinity,
              height: 250,
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue[700]!, Colors.blue[400]!],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  Positioned(
                    top: 120,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(color: Colors.white, width: 4),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 20,
                    left: 20,
                    child: Text(
                      'Profile Card',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 21. Stack with Badge
            const ExampleTitle(title: '21. Stack - Badge Example'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.notifications,
                            size: 30, color: Colors.blue),
                      ),
                      Positioned(
                        right: -5,
                        top: -5,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '5',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.shopping_cart,
                            size: 30, color: Colors.green),
                      ),
                      Positioned(
                        right: -5,
                        top: -5,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.orange,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '12',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.purple.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.message,
                            size: 30, color: Colors.purple),
                      ),
                      Positioned(
                        right: -5,
                        top: -5,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '3',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // COMBINED LAYOUTS SECTION
            const SectionHeader(
              title: 'Combined Layouts',
              icon: Icons.dashboard_customize,
            ),
            const SizedBox(height: 16),

            // 22. Row inside Column
            const ExampleTitle(title: '22. Row inside Column'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 50,
                    color: Colors.blue,
                    child: const Center(
                      child: Text('Header',
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildColorBox(Colors.red, '1'),
                      _buildColorBox(Colors.green, '2'),
                      _buildColorBox(Colors.orange, '3'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    height: 50,
                    color: Colors.purple,
                    child: const Center(
                      child: Text('Footer',
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 23. Column inside Row
            const ExampleTitle(title: '23. Column inside Row'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.red,
                        child: const Center(
                          child: Text('1',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.red[300],
                        child: const Center(
                          child: Text('2',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.red[200],
                        child: const Center(
                          child: Text('3',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.green,
                        child: const Center(
                          child: Text('A',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.green[300],
                        child: const Center(
                          child: Text('B',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.green[200],
                        child: const Center(
                          child: Text('C',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.blue,
                        child: const Center(
                          child: Text('X',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.blue[300],
                        child: const Center(
                          child: Text('Y',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 60,
                        height: 40,
                        color: Colors.blue[200],
                        child: const Center(
                          child: Text('Z',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 24. Stack with Row and Column
            const ExampleTitle(title: '24. Stack with Row and Column'),
            Container(
              width: double.infinity,
              height: 250,
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple[300]!, Colors.blue[300]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Dashboard',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.settings,
                              color: Colors.purple),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Welcome Back!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Column(
                                  children: [
                                    Icon(Icons.star, color: Colors.white),
                                    SizedBox(height: 4),
                                    Text(
                                      '125',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Column(
                                  children: [
                                    Icon(Icons.favorite, color: Colors.white),
                                    SizedBox(height: 4),
                                    Text(
                                      '89',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Column(
                                  children: [
                                    Icon(Icons.analytics, color: Colors.white),
                                    SizedBox(height: 4),
                                    Text(
                                      '234',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildColorBox(Color color, String text) {
    return Container(
      width: 60,
      height: 60,
      color: color,
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// Section Header Widget
class SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const SectionHeader({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[700]!, Colors.blue[500]!],
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

// Example Title Widget
class ExampleTitle extends StatelessWidget {
  final String title;

  const ExampleTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
        ),
      ),
    );
  }
}