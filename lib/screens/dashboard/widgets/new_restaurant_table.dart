import 'package:flutter/material.dart';

class NewRestaurantTable extends StatelessWidget {
  const NewRestaurantTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final rows = [
      {
        'name': 'The Golden Plate Eatery',
        'cuisine': 'L878891200',
        'gmail': 'Example@gmail.com',
        'status': 'Pending',
        'time': '21h',
      },
      {
        'name': 'Crescent Moon Family Diner',
        'cuisine': 'L823491200',
        'gmail': 'Example@gmail.com',
        'status': 'Approved',
        'time': '5d',
      },
    ];
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      margin: const EdgeInsets.only(left: 32, right: 32, top: 32, bottom: 32),
      padding: const EdgeInsets.only(top: 24, left: 0, right: 0, bottom: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 0),
            child: Text(
              'New Restaurant',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(width: MediaQuery.of(context).size.width * 0.9,child:    SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: MediaQuery.of(context).size.width * 0.1,
              headingRowColor: MaterialStateProperty.all(const Color(0xFFc89849)),
            
              headingTextStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
              dataTextStyle: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
              columns: const [
                DataColumn(label: Text('Restaurant Name')),
                DataColumn(label: Text('Cuisine Type')),
                DataColumn(label: Text('Gmail')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Time')),
              ],
              rows: rows.map((row) {
                return DataRow(
                  cells: [
                    DataCell(Text(row['name']!)),
                    DataCell(Text(row['cuisine']!)),
                    DataCell(Text(row['gmail']!)),
                    DataCell(Text(row['status']!)),
                    DataCell(Text(row['time']!)),
                  ],
                );
              }).toList(),
            ),
          ),
       ),
       
        ],
      ),
    );
  }
} 