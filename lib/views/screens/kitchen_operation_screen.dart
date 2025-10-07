import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/theme_provider.dart';
import '../../viewmodels/kitchen_operation_viewmodel.dart';
import '../screens/dashboard_screen.dart';
import '../screens/take_order_screen.dart';
import '../screens/prepare_order_screen.dart';
import 'package:kitchen_operation/core/routes/app_routes.dart';

class KitchenOperationScreen extends StatefulWidget {
  const KitchenOperationScreen({super.key});

  @override
  State<KitchenOperationScreen> createState() => _KitchenOperationScreenState();
}

class _KitchenOperationScreenState extends State<KitchenOperationScreen> {
  int _selectedIndex = 3;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = const [
      DashboardScreen(),
      TakeOrderScreen(),
      PrepareOrderScreen(),
      SizedBox.shrink(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildKitchenOperationTab() {
    final buttons = [
      'Schedule',
      'Live Orders',
      'Shelf Life Items',
      'Preprepared Items',
      'Leftover',
      'Purchase Confirmation',
      'Current Stock',
    ];

    return Consumer<KitchenOperationViewModel>(
      builder: (context, viewModel, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: buttons.length,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemBuilder: (context, index) {
                  final isSelected = index == viewModel.selectedIndex;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        backgroundColor: isSelected
                            ? Colors.black
                            : Colors.grey[300],
                        foregroundColor: isSelected
                            ? Colors.white
                            : Colors.black,
                      ),
                      onPressed: () {
                        viewModel.setSelectedIndex(index);
                      },
                      child: Text(buttons[index]),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 15),
            Expanded(child: _buildTabContent(viewModel.selectedIndex)),
          ],
        );
      },
    );
  }

  Widget _buildTabContent(int index) {
    switch (index) {
      case 0:
        return _buildScheduleContent();
      case 1:
        return _buildLiveOrdersContent();
      case 2:
        return _buildShelfLifeContent();
      case 3:
        return _buildPrepreparedItemsContent();
      case 4:
        return _buildLeftoverContent();
      case 5:
        return _buildPurchaseConfirmationContent();
      case 6:
        return _buildCurrentStockContent();
      default:
        return const Center(
          child: Text(
            'Select a Kitchen Operation tab',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        );
    }
  }

  // ================== SCHEDULE TAB CONTENT ==================
  Widget _buildScheduleContent() {
    final List<String> timeSlots = [
      '6am',
      '7am',
      '8am',
      '9am',
      '10am',
      '11am',
      '12pm',
      '1pm',
      '2pm',
      '3pm',
      '4pm',
      '5pm',
      '6pm',
      '7pm',
      '8pm',
      '9pm',
      '10pm',
      '11pm',
    ];

    int selectedTimeIndex = 0;

    Widget _buildInfoColumn(String label, String value) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      );
    }

    Widget _buildStaffRows() {
      final staffList = List.generate(6, (index) => "Rajeev Singh");

      return Column(
        children: staffList.map((name) {
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "₹3.45/hour",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(name),
                const Text("Head Chef", style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        }).toList(),
      );
    }

    Widget _buildMealSection({
      required String title,
      required String prepTime,
      required String serveTime,
      required String eventName,
    }) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn("Preparation Time", prepTime),
                    _buildInfoColumn("Serve Time", serveTime),
                  ],
                ),
                const SizedBox(height: 8),
                _buildInfoColumn("Event Name", eventName),
                const SizedBox(height: 8),
                const Divider(),
                const SizedBox(height: 8),
                _buildStaffRows(),
              ],
            ),
          ),
        ),
      );
    }

    return StatefulBuilder(
      builder: (context, setState) {
        return Column(
          children: [
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(timeSlots.length, (index) {
                  final isSelected = index == selectedTimeIndex;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: ChoiceChip(
                      label: Text(timeSlots[index]),
                      selected: isSelected,
                      selectedColor: Colors.black,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedTimeIndex = index;
                        });
                      },
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildMealSection(
                      title: "Breakfast",
                      prepTime: "6:00 AM - 8:30 AM",
                      serveTime: "8:30 AM - 10:00 AM",
                      eventName: "N/A",
                    ),
                    _buildMealSection(
                      title: "Lunch",
                      prepTime: "10:00 AM - 12:30 PM",
                      serveTime: "12:30 PM - 2:30 PM",
                      eventName: "Event Name 1",
                    ),
                    _buildMealSection(
                      title: "Dinner",
                      prepTime: "5:00 PM - 7:30 PM",
                      serveTime: "7:30 PM - 10:00 PM",
                      eventName: "Event Name 2",
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ---------- PREPREPARED ITEMS TAB ----------
  Widget _buildPrepreparedItemsContent() {
    final availableItems = [
      {'name': 'Beef Steak', 'qty': '100kg', 'updatedBy': 'Rahul K.'},
      {'name': 'Paneer Tikka', 'qty': '50kg', 'updatedBy': 'Salman'},
    ];

    final requiredItems = [
      {'name': 'Beef Steak', 'qty': '50kg', 'updatedBy': 'Rahul K.'},
      {'name': 'Paneer Tikka', 'qty': '50pcs', 'updatedBy': 'Salman'},
    ];

    String selectedTab = 'Available';

    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          color: Colors.grey[100],
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  for (var tab in ['Prepare', 'Available', 'Required'])
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(tab),
                        selected: selectedTab == tab,
                        onSelected: (_) => setState(() => selectedTab = tab),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Row(
                        children: const [
                          Expanded(
                            child: Text(
                              'Item Name',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Quantity',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Updated by',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      ...((selectedTab == 'Available'
                              ? availableItems
                              : requiredItems))
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 6.0,
                              ),
                              child: Row(
                                children: [
                                  Expanded(child: Text(item['name']!)),
                                  Expanded(child: Text(item['qty']!)),
                                  Expanded(child: Text(item['updatedBy']!)),
                                ],
                              ),
                            ),
                          ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text(
                            selectedTab == 'Required' ? 'Save' : 'Edit',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------- LEFTOVER TAB ----------
  Widget _buildLeftoverContent() {
    final leftoverItems = [
      {
        'item': 'Paneer Butter Masala',
        'qty': '3kg',
        'preparedDate': '2025-10-05',
        'status': 'Fresh',
      },
      {
        'item': 'Veg Pulao',
        'qty': '5kg',
        'preparedDate': '2025-10-06',
        'status': 'Consume Soon',
      },
      {
        'item': 'Chicken Curry',
        'qty': '2kg',
        'preparedDate': '2025-10-05',
        'status': 'Fresh',
      },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateColor.resolveWith(
          (_) => Colors.green.shade50,
        ),
        border: TableBorder.all(color: Colors.grey.shade300),
        columns: const [
          DataColumn(label: Text('Item Name')),
          DataColumn(label: Text('Quantity Left')),
          DataColumn(label: Text('Prepared Date')),
          DataColumn(label: Text('Status')),
          DataColumn(label: Text('Action')),
        ],
        rows: leftoverItems.map((item) {
          final isConsumeSoon = item['status'] == 'Consume Soon';
          return DataRow(
            cells: [
              DataCell(Text(item['item']!)),
              DataCell(Text(item['qty']!)),
              DataCell(Text(item['preparedDate']!)),
              DataCell(
                Text(
                  item['status']!,
                  style: TextStyle(
                    color: isConsumeSoon ? Colors.red : Colors.black,
                  ),
                ),
              ),
              DataCell(
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Use/Dispose'),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // ---------- PURCHASE CONFIRMATION TAB ----------
  Widget _buildPurchaseConfirmationContent() {
    final purchaseItems = [
      {
        'item': 'Tomato',
        'supplier': 'Fresh Farms',
        'qty': '50kg',
        'expectedDate': '2025-10-10',
        'status': 'Pending',
      },
      {
        'item': 'Milk',
        'supplier': 'Dairy Best',
        'qty': '200L',
        'expectedDate': '2025-10-08',
        'status': 'Pending',
      },
      {
        'item': 'Chicken',
        'supplier': 'Meat World',
        'qty': '100kg',
        'expectedDate': '2025-10-09',
        'status': 'Approved',
      },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateColor.resolveWith(
          (_) => Colors.orange.shade50,
        ),
        border: TableBorder.all(color: Colors.grey.shade300),
        columns: const [
          DataColumn(label: Text('Item Name')),
          DataColumn(label: Text('Supplier')),
          DataColumn(label: Text('Quantity Requested')),
          DataColumn(label: Text('Expected Delivery')),
          DataColumn(label: Text('Status')),
          DataColumn(label: Text('Action')),
        ],
        rows: purchaseItems.map((item) {
          final isPending = item['status'] == 'Pending';
          return DataRow(
            cells: [
              DataCell(Text(item['item']!)),
              DataCell(Text(item['supplier']!)),
              DataCell(Text(item['qty']!)),
              DataCell(Text(item['expectedDate']!)),
              DataCell(
                Text(
                  item['status']!,
                  style: TextStyle(
                    color: isPending ? Colors.red : Colors.green,
                  ),
                ),
              ),
              DataCell(
                ElevatedButton(
                  onPressed: () {},
                  child: Text(isPending ? 'Approve' : 'View'),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // ---------- CURRENT STOCK TAB ----------
  Widget _buildCurrentStockContent() {
    final items = [
      {
        'id': 'IN01',
        'name': 'Tomato',
        'type': 'Vegetable',
        'method': 'Refrigerator',
        'location': 'Loc 1',
        'total': '8kg',
        'days': '2 Days',
        'available': '2kg',
      },
      {
        'id': 'IN02',
        'name': 'Cheese',
        'type': 'Dairy',
        'method': 'Deep Freeze',
        'location': 'Loc 2',
        'total': '5kg',
        'days': '3 Days',
        'available': '5kg',
      },
      {
        'id': 'IN03',
        'name': 'Cheese',
        'type': 'Dairy',
        'method': 'Deep Freeze',
        'location': 'Loc 2',
        'total': '5kg',
        'days': '3 Days',
        'available': '5kg',
      },
      {
        'id': 'IN04',
        'name': 'Cheese',
        'type': 'Dairy',
        'method': 'Deep Freeze',
        'location': 'Loc 2',
        'total': '5kg',
        'days': '3 Days',
        'available': '5kg',
      },
      {
        'id': 'IN05',
        'name': 'Cheese',
        'type': 'Dairy',
        'method': 'Deep Freeze',
        'location': 'Loc 2',
        'total': '5kg',
        'days': '3 Days',
        'available': '5kg',
      },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateColor.resolveWith(
          (_) => Colors.blue.shade50,
        ),
        border: TableBorder.all(color: Colors.grey.shade300),
        columns: const [
          DataColumn(label: Text('Item ID')),
          DataColumn(label: Text('Item Name')),
          DataColumn(label: Text('Item Type')),
          DataColumn(label: Text('Preservation Method')),
          DataColumn(label: Text('Storage Location')),
          DataColumn(label: Text('Total Available Quantity')),
          DataColumn(label: Text('Days Left to Expire')),
          DataColumn(label: Text('Available')),
          DataColumn(label: Text('Action')),
        ],
        rows: items.map((item) {
          final isExpiringSoon = item['days']!.contains('2');
          return DataRow(
            cells: [
              DataCell(Text(item['id']!)),
              DataCell(Text(item['name']!)),
              DataCell(Text(item['type']!)),
              DataCell(Text(item['method']!)),
              DataCell(Text(item['location']!)),
              DataCell(Text(item['total']!)),
              DataCell(
                Text(
                  item['days']!,
                  style: TextStyle(
                    color: isExpiringSoon ? Colors.red : Colors.black,
                  ),
                ),
              ),
              DataCell(Text(item['available']!)),
              DataCell(
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                      ),
                      child: const Text('Restock'),
                    ),
                    const SizedBox(width: 6),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Remove'),
                    ),
                  ],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // ---------- LIVE ORDERS TAB ----------
  Widget _buildLiveOrdersContent() {
    final orders = List.generate(8, (i) => i);

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: orders.length,
      itemBuilder: (context, index) => _buildOrderCard(index + 1),
    );
  }

  Widget _buildOrderCard(int id) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Order Id: 1009$id",
                    style: const TextStyle(fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Expanded(
                  child: Text("Room: A-101", overflow: TextOverflow.ellipsis),
                ),
                Expanded(
                  child: Text(
                    "Order Status: Preparing",
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Expanded(
                  child: Text(
                    "Timer: 29:38",
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 4),
            const Text(
              "Item Name: Butter Chicken",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Quantity: 2 × 500g"),
                Text("Assigned: Rahul K."),
                Text("Status: Prepared"),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Butter Chicken"),
                Text("Assign", style: TextStyle(color: Colors.green)),
                Text("Prepared"),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 140,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Colors.black),
                  backgroundColor: Colors.white,
                ),
                onPressed: () {},
                child: const Text("Cancel Order"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- SHELF LIFE ITEMS TAB ----------
  Widget _buildShelfLifeContent() {
    final items = [
      ["IN01", "Tomato", "Vegetables", "Refrigerated"],
      ["IN02", "Cheese", "Dairy", "Deep Freeze"],
      ["IN03", "Rice", "Grocery", "Dry"],
      ["IN04", "Onion", "Vegetables", "Dry"],
      ["IN05", "Milk", "Dairy", "Refrigerated"],
      ["IN06", "Curd", "Dairy", "Refrigerated"],
      ["IN07", "Paneer", "Dairy", "Deep Freeze"],
      ["IN08", "Butter", "Dairy", "Refrigerated"],
    ];

    return Container(
      color: const Color(0xFFF9F9F9),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              color: Colors.grey[200],
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      "Item ID",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      "Item Name",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      "Item Type",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      "Preservation",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Colors.black12),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final isEven = index % 2 == 0;
                  return Container(
                    color: isEven ? Colors.white : Colors.grey[100],
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 4,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(flex: 2, child: Text(item[0])),
                        Expanded(flex: 3, child: Text(item[1])),
                        Expanded(flex: 3, child: Text(item[2])),
                        Expanded(flex: 3, child: Text(item[3])),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        title: const Text('Kitchen Operations'),
        backgroundColor: isDark ? Colors.black : Colors.blue,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.wb_sunny : Icons.dark_mode),
            onPressed: () => themeProvider.toggleTheme(),
          ),
        ],
      ),
      body: _selectedIndex == 3
          ? _buildKitchenOperationTab()
          : _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue, // selected icon color
        unselectedItemColor: isDark
            ? Colors.white
            : Colors.black, // unselected icon color
        backgroundColor: isDark ? Colors.grey[900] : Colors.white,
        type: BottomNavigationBarType.fixed, // ensures colors work properly
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Take Order'),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Prepare',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.kitchen), label: 'Kitchen'),
        ],
      ),
    );
  }
}
