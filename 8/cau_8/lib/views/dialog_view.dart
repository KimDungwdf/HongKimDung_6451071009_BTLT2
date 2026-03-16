import 'package:flutter/material.dart';

class DialogView extends StatelessWidget {
  const DialogView({super.key});

  // Hàm hiển thị Dialog
  void _showSimpleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text(
            'Choose an option',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () {
                // Đóng dialog và trả về kết quả
                Navigator.pop(context, 'Option 1: Proceed');
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Option 1: Proceed', style: TextStyle(fontSize: 16)),
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, 'Option 2: Settings');
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Option 2: Settings', style: TextStyle(fontSize: 16)),
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, 'Option 3: Cancel');
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Option 3: Cancel', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        );
      },
    ).then((selectedValue) {
      // Bắt kết quả trả về từ Dialog và hiển thị SnackBar
      if (selectedValue != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Selected: $selectedValue'),
            backgroundColor: Colors.deepPurple, // Màu tím xịn xò như đề bài
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating, // Hiển thị nổi lên
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Simple Dialog Demo',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'ElevatedButton',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => _showSimpleDialog(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[50], // Nền xanh nhạt
                      foregroundColor: Colors.blue, // Chữ xanh đậm
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('SHOW DIALOG'),
                  ),
                ],
              ),
            ),
          ),
          // Giữ vững bản sắc cá nhân
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: const Text(
              'MSSV: 6451071009',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}