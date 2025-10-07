import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_printer/flutter_bluetooth_printer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ReceiptController? controller;
  final List<Map<String, dynamic>> _items = [
    {'no': '1', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '2', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '3', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '4', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '5', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '6', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '7', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '8', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '9', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '10', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '11', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '12', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '13', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '14', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '15', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '16', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '17', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '18', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '19', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '20', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '21', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '22', 'name': 'Orange', 'rate': 2000, 'qty': 1},
    {'no': '23', 'name': 'Apple', 'rate': 1100, 'qty': 1},
    {'no': '24', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
    {'no': '25', 'name': 'Cherry', 'rate': 1500, 'qty': 1},
  ];

  int get _totalAmount => _items.fold(0, (sum, item) =>
  sum + ((item['rate'] as int) * (item['qty'] as int))
  );

  List<Widget> get _itemRows {
    return _items.map((item) {
      final no = item['no'] as String;
      final total = '${(item['rate'] as int) * (item['qty'] as int)}';
      return _itemRow(no, item['name'] as String, '${item['rate']}', total);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bluetooth Printing'),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Receipt(
        builder: (context) => SingleChildScrollView(  // Add scrollable wrapper for full visibility
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: const [
                      Text('Address: Tashkent, Amir Temur Street',
                          style: TextStyle(fontSize: 16)),
                      Text('Phone: +998 90 123 45 67',
                          style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Divider(thickness: 1.2),
                Row(
                  children: const [
                    Expanded(child: Text('No', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                    Expanded(flex: 3, child: Text('Product', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Rate', textAlign: TextAlign.right, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Total', textAlign: TextAlign.right, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                  ],
                ),
                const Divider(),
                // Use Column for items instead of ListView to avoid nesting issues in Receipt
                ..._itemRows,
                const SizedBox(height: 10),
                const Divider(thickness: 1),
                Row(
                  children: [
                    const Expanded(flex: 7, child: Text('TOTAL', textAlign: TextAlign.right, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                    const Expanded(child: Text(':', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('$_totalAmount', textAlign: TextAlign.right, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                  ],
                ),
                const SizedBox(height: 15),
                const Divider(thickness: 1),
                Center(
                  child: Column(
                    children: const [
                      Text('Thank you for shopping!', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
                      SizedBox(height: 4),
                      Text('Have a nice day 😊', style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        onInitialized: (ctrl) {
          ctrl.paperSize = PaperSize.mm80;
          controller = ctrl;
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          icon: const Icon(Icons.print, color: Colors.white),
          label: const Text('Select Printer & Print', style: TextStyle(fontSize: 16, color: Colors.white)),
          onPressed: () async {
            if (controller == null) {
              debugPrint("⚠️ Controller not initialized");
              return;
            }
            final address = await FlutterBluetoothPrinter.selectDevice(context);
            if (address != null) {
              await controller!.print(
                address: address.address,
                keepConnected: true,
                addFeeds: 2,  // Reduced for faster print
              );
            } else {
              debugPrint("⚠️ No printer selected");
            }
          },
        ),
      ),
    );
  }

  Widget _itemRow(String no, String name, String rate, String total) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(no, style: const TextStyle(fontSize: 16))),
          Expanded(flex: 3, child: Text(name, style: const TextStyle(fontSize: 16))),
          Expanded(flex: 2, child: Text(rate, textAlign: TextAlign.right, style: const TextStyle(fontSize: 16))),
          Expanded(flex: 2, child: Text(total, textAlign: TextAlign.right, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}