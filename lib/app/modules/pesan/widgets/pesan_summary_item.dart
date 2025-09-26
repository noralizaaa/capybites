import 'package:flutter/material.dart';

class PesanSummaryItem extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onCancel;

  const PesanSummaryItem({
    super.key,
    required this.item,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: SizedBox(
          width: 50, // Constrain width
          height: 50, // Constrain height
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8), // Optional: rounded corners
            child: Image.asset(
              item['image'],
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: Text(
          item['name'],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Price: Rp ${item['price']}"),
            Text("Quantity: ${item['quantity']}"),
            Text(item['time']),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onCancel,
        ),
      ),
    );
  }
}
