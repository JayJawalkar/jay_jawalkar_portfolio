import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:jay_jawalkar/constants/constants.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';
import 'dart:html' as html;

class FilesScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;
  const FilesScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<FilesScreen> createState() => _FilesScreenState();
}

class _FilesScreenState extends State<FilesScreen> {
  final List<dynamic> folders = [
    {'name': 'My Photos', 'index': 0, 'type': 'photos'},
    {'name': 'Documents', 'index': 1, 'type': 'documents'},
    {'name': 'CV', 'index': 2, 'type': 'cv'},
  ];

  final List<Map<String, dynamic>> myFiles = [
    {
      'name': 'My Photo',
      'path': Constants.myPhoto,
      'type': 'image',
      'icon': Icons.image,
    },
    {
      'name': 'Resume',
      'path': Constants.myResume,
      'type': 'pdf',
      'icon': Icons.picture_as_pdf,
    },
  ];

  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: 'Files',
      onBack: _handleBackPress,
      child: Column(
        children: [
          SizedBox(
            height: 35,
            child: SearchBar(
              leading: Icon(Icons.search, size: 20, color: Colors.grey),
              trailing: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.mic, color: Colors.grey, size: 20),
                ),
              ],
              textStyle: WidgetStatePropertyAll(TextStyle(fontSize: 12)),
              shadowColor: WidgetStateProperty.all(Colors.white),
              backgroundColor: WidgetStateProperty.all(Colors.grey.shade300),
              elevation: WidgetStatePropertyAll(0),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          SizedBox(height: 15),
          if (selectedIndex == 0)
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                padding: EdgeInsets.symmetric(horizontal: 2),
                itemCount: folders.length,
                itemBuilder: (context, index) {
                  return _fileImage(
                    onTap: () {
                      setState(() {
                        selectedIndex = index + 1;
                      });
                    },
                    name: folders[index]['name'],
                    items: ' ${index + 1}',
                  );
                },
              ),
            ),

          // My Photos folder (selectedIndex == 1)
          if (selectedIndex == 1)
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                padding: EdgeInsets.all(10),
                itemCount:
                    myFiles.where((file) => file['type'] == 'image').length,
                itemBuilder: (context, index) {
                  final imageFiles =
                      myFiles.where((file) => file['type'] == 'image').toList();
                  return _buildFileItem(imageFiles[index]);
                },
              ),
            ),

          // Documents folder (selectedIndex == 2)
          if (selectedIndex == 2)
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount:
                    myFiles.where((file) => file['type'] == 'pdf').length,
                itemBuilder: (context, index) {
                  final pdfFiles =
                      myFiles.where((file) => file['type'] == 'pdf').toList();
                  return _buildFileListItem(pdfFiles[index]);
                },
              ),
            ),

          // CV folder (selectedIndex == 3)
          if (selectedIndex == 3)
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount:
                    myFiles.where((file) => file['type'] == 'pdf').length,
                itemBuilder: (context, index) {
                  final pdfFiles =
                      myFiles.where((file) => file['type'] == 'pdf').toList();
                  return _buildFileListItem(pdfFiles[index]);
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFileItem(Map<String, dynamic> file) {
    return GestureDetector(
      onTap: () => _viewImage(file['path']),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  file['path'],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade200,
                      child: Icon(Icons.broken_image, color: Colors.grey),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                file['name'],
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFileListItem(Map<String, dynamic> file) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(file['icon'], color: Colors.red, size: 40),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file['name'],
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Text(
                  'PDF Document',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          // Only show download/share for Resume
          if (file['name'] == 'Resume')
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => _downloadFile(file),
                  icon: Icon(Icons.download, color: Colors.blue),
                  tooltip: 'Download',
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _viewImage(String imagePath) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            iconTheme: IconThemeData(color: Colors.white),
          ),
          body: Center(
            child: InteractiveViewer(
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Text(
                    'Could not load image',
                    style: TextStyle(color: Colors.white),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _downloadFile(Map<String, dynamic> file) async {
    try {
      // Only allow downloading resume
      if (file['name'] != 'Resume') return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text('Preparing Resume download...'),
            ],
          ),
        ),
      );

      
      // For web, we need to use a different approach
      // Load asset as bytes
      final ByteData data = await rootBundle.load(file['path']);
      final Uint8List bytes = data.buffer.asUint8List();
      
      // Create a blob URL for the PDF
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      
      // Create an anchor element with download attribute
      final anchor = html.AnchorElement(href: url)
        ..target = 'blank'
        ..download = 'Jay_Jawalkar_Resume.pdf'
        ..click(); // This triggers the download
    
      // Clean up by revoking the object URL
      html.Url.revokeObjectUrl(url);
    

      // Close the loading dialog
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }

      
    } catch (e, stackTrace) {
      
      // Close the loading dialog if it's open
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error downloading resume: $e'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

 
  // Add this method in the _FilesScreenState class
void _handleBackPress() {
  if (selectedIndex > 0) {
    setState(() {
      selectedIndex = 0;
    });
  } else {
    widget.onBack();
  }
}
}

Widget _fileImage({
  required VoidCallback onTap,
  required String name,
  required String items,
}) {
  return InkWell(
    onTap: onTap,
    child: Column(
      children: [
        Image.asset(Constants.folder, height: 50),
        Text(name, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
        Text('$items items', style: TextStyle(fontSize: 10)),
      ],
    ),
  );
}