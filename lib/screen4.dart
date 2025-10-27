import 'package:flutter/material.dart';

class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imagePaths = List.generate(
      20,
      (index) => 'lib/assets/image_$index.jpg',
    );

    return Scaffold(
      appBar: AppBar(title: const Text(' Complex Layout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Row 1: One large image
            _buildImageCard(imagePaths[0], 1, height: 250),
            const SizedBox(height: 8),

            // Row 2: Two medium images
            Row(
              children: [
                Expanded(child: _buildImageCard(imagePaths[1], 2, height: 180)),
                const SizedBox(width: 8),
                Expanded(child: _buildImageCard(imagePaths[2], 3, height: 180)),
              ],
            ),
            const SizedBox(height: 8),

            // Row 3: Three small images
            Row(
              children: [
                Expanded(child: _buildImageCard(imagePaths[3], 4, height: 120)),
                const SizedBox(width: 8),
                Expanded(child: _buildImageCard(imagePaths[4], 5, height: 120)),
                const SizedBox(width: 8),
                Expanded(child: _buildImageCard(imagePaths[5], 6, height: 120)),
              ],
            ),
            const SizedBox(height: 8),

            // Row 4: One large + two small stacked
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: _buildImageCard(imagePaths[6], 7, height: 250),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    children: [
                      _buildImageCard(imagePaths[7], 8, height: 121),
                      const SizedBox(height: 8),
                      _buildImageCard(imagePaths[8], 9, height: 121),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 5: Two medium images
            Row(
              children: [
                Expanded(
                  child: _buildImageCard(imagePaths[9], 10, height: 180),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildImageCard(imagePaths[10], 11, height: 180),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 6: Two small stacked + one large
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _buildImageCard(imagePaths[11], 12, height: 121),
                      const SizedBox(height: 8),
                      _buildImageCard(imagePaths[12], 13, height: 121),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: _buildImageCard(imagePaths[13], 14, height: 250),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 7: Three small images
            Row(
              children: [
                Expanded(
                  child: _buildImageCard(imagePaths[14], 15, height: 120),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildImageCard(imagePaths[15], 16, height: 120),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildImageCard(imagePaths[16], 17, height: 120),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 8: One large image
            _buildImageCard(imagePaths[17], 18, height: 200),
            const SizedBox(height: 8),

            // Row 9: Two medium images
            Row(
              children: [
                Expanded(
                  child: _buildImageCard(imagePaths[18], 19, height: 180),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildImageCard(imagePaths[19], 20, height: 180),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(
    String imagePath,
    int number, {
    required double height,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(imagePath, fit: BoxFit.cover),
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '$number',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
