import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../Model/userlog.dart';

class UserlogDetailScreen extends StatelessWidget {
  final Userlog log;

  const UserlogDetailScreen({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('dd MMM yyyy').format(log.date);
    String formattedTime = log.time.format(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon:Icon(Icons.arrow_back_sharp,color: Colors.white,)),
        centerTitle: true,
        title: const Text("Log Detail",style: TextStyle(color: Colors.white),),
        backgroundColor: const Color.fromARGB(255, 1, 31, 87),
      ),
      backgroundColor: const Color.fromARGB(255, 1, 31, 87),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Full-size image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                log.img_path,
                width: double.infinity,
                height: 400,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) =>
                    progress == null ? child : Center(child: CircularProgressIndicator()),
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Text("Image not available", style: TextStyle(color: Colors.red))),
              ),
            ),
            const SizedBox(height: 20),
            // Log Details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  detailRow("Date:", formattedDate),
                  detailRow("Time:", formattedTime),
                  detailRow("Object:", log.detected_object),
                  detailRow("Alert:", log.alert),
                  detailRow("Distance:", "${log.distance.toStringAsFixed(2)} m"),
                  detailRow("Camera Mode:","${log.camera_mode}"), // example mapping
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: RichText(
        text: TextSpan(
          text: label,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 16),
          children: [
            TextSpan(
              text: " $value",
              style: const TextStyle(fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}
