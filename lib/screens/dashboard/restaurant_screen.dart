import 'package:flutter/material.dart';

class RestaurantScreen extends StatefulWidget {
  final void Function(Map<String, dynamic>)? onShowDetail;
  const RestaurantScreen({Key? key, this.onShowDetail}) : super(key: key);

  @override
  State<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  int _tab = 0;
  int _page = 1;
  final int _rowsPerPage = 10;
  bool _showDetails = false;
  Map<String, String>? _selectedRestaurant;

  // Fixed column widths
  static const double colId = 130;
  static const double colName = 220;
  static const double colEmail = 260;
  static const double colLicense = 180;
  static const double colCuisine = 180;
  static const double colRequest = 100;
  static const double colAction = 50;

  final List<Map<String, String>> _pending = List.generate(
      13,
      (i) => {
            'id': '456',
            'name': [
              'The Vintage Table Restaurant',
              'Emerald Garden Thai Cuisine',
              'Garden Grove Café & Bistro',
              'Golden Harvest Farmhouse',
              'Sunset Cantina & Tequila Bar',
              'The Green Leaf Vegan Café',
              'Driftwood Diner & Coffee House',
              'The Golden Plate Eatery',
              'Rustic Roots Tavern & Brewery',
              'Urban Spice Kitchen',
              'The Rolling Pin Bakery',
              'Seaside Shack Seafood Grill',
              'Bella Vista Pizzeria & Pasta',
            ][i],
            'email': 'Itsmohsinar@gmail.com',
            'license': 'L878891200',
            'request': [
              '5m',
              '5s',
              '36s',
              '3w',
              '1y',
              '59m',
              '1h',
              '12m',
              '3h',
              '21h',
              '18h',
              '2w',
              '5d'
            ][i],
            'cuisine': 'L878891200',
          });
  final List<Map<String, String>> _approved = List.generate(
      13,
      (i) => {
            'id': '456',
            'name': [
              'The Vintage Table Restaurant',
              'Emerald Garden Thai Cuisine',
              'Garden Grove Café & Bistro',
              'Golden Harvest Farmhouse',
              'Sunset Cantina & Tequila Bar',
              'The Green Leaf Vegan Café',
              'Driftwood Diner & Coffee House',
              'The Golden Plate Eatery',
              'Rustic Roots Tavern & Brewery',
              'Urban Spice Kitchen',
              'The Rolling Pin Bakery',
              'Seaside Shack Seafood Grill',
              'Bella Vista Pizzeria & Pasta',
            ][i],
            'email': 'Itsmohsinar@gmail.com',
            'cuisine': 'L878891200',
          });

  @override
  Widget build(BuildContext context) {
    final rows = _tab == 0 ? _pending : _approved;
    final start = (_page - 1) * _rowsPerPage;
    final end = (_page * _rowsPerPage).clamp(0, rows.length);
    final pageRows = rows.sublist(start, end);
    return Stack(
      children: [
        Container(
          color: const Color(0xFF323b40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Restaurant',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Container(
                  height: 3,
                  color: Colors.white.withOpacity(0.4),
                  margin: const EdgeInsets.only(right: 0),
                ),
              ),
              const SizedBox(height: 16),
              // Tabs
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.13),
                child: Row(
                  children: [
                    _TabButton(
                      label: 'Pending',
                      selected: _tab == 0,
                      onTap: () => setState(() {
                        _tab = 0;
                        _page = 1;
                      }),
                      isRight: false,
                    ),
                    _TabButton(
                      label: 'Approved',
                      selected: _tab == 1,
                      onTap: () => setState(() {
                        _tab = 1;
                        _page = 1;
                      }),
                      isRight: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Table with fixed column widths and horizontal scroll
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.65,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    padding: const EdgeInsets.only(top: 0, left: 0, right: 0, bottom: 0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        // Table header
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 12,horizontal: 12),
                           decoration: BoxDecoration(
                       color: Color(0xFFc89849),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12)),
                           ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: _tab == 0
                                ? [
                                    _HeaderCell('Restaurant ID', width: colId),
                                    _HeaderCell('Name', width: colName),
                                    _HeaderCell('Email', width: colEmail),
                                    _HeaderCell('License Number',
                                        width: colLicense),
                                    _HeaderCell('Request', width: colRequest),
                                    _HeaderCell('', width: colAction),
                                  ]
                                : [
                                    _HeaderCell('Restaurant ID', width: colId),
                                    _HeaderCell('Name', width: colName),
                                    _HeaderCell('Email', width: colEmail),
                                    _HeaderCell('Cuisine Type',
                                        width: colCuisine),
                                    _HeaderCell('', width: colAction),
                                  ],
                          ),
                        ),

                        const SizedBox(height: 4),
                        // Table rows
                        ...pageRows.map((row) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: GestureDetector(
                            onTap: () {
                              if (widget.onShowDetail != null) {
                                // Convert Map<String, String> to Map<String, dynamic>
                                final restaurantData = Map<String, dynamic>.from(row);
                                widget.onShowDetail!(restaurantData);
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _DataCell(row['id']!, width: colId),
                                  _DataCell(row['name']!, width: colName),
                                  _DataCell(row['email']!, width: colEmail),
                                  _DataCell(
                                      _tab == 0 ? row['license']! : row['cuisine']!,
                                      width: _tab == 0 ? colLicense : colCuisine),
                                  if (_tab == 0)
                                    _DataCell(row['request']!, width: colRequest),
                                  SizedBox(
                                    width: colAction,
                                    child: IconButton(
                                      icon: const Icon(Icons.open_in_new, color: Color(0xFFc89849), size: 20),
                                      onPressed: () {
                                        setState(() {
                                          _showDetails = true;
                                          _selectedRestaurant = row;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ),
              // Pagination and info
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                child: Row(
                  children: [
                    Text(
                      'Showing ${pageRows.length} of ${rows.length} Users',
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios_new_rounded,
                          color: _page == 1
                              ? Colors.grey[400]
                              : const Color(0xFFc89849)),
                      onPressed:
                          _page > 1 ? () => setState(() => _page--) : null,
                    ),
                    ...List.generate(
                        (rows.length / _rowsPerPage).ceil(),
                        (i) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2),
                              child: Material(
                                color: _page == i + 1
                                    ? const Color(0xFFc89849)
                                    : Colors.white,
                                shape: const CircleBorder(),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: () => setState(() => _page = i + 1),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      '${i + 1}',
                                      style: TextStyle(
                                        color: _page == i + 1
                                            ? Colors.white
                                            : const Color(0xFFc89849),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            )),
                    IconButton(
                      icon: Icon(Icons.arrow_forward_ios_rounded,
                          color: _page == (rows.length / _rowsPerPage).ceil()
                              ? Colors.grey[400]
                              : const Color(0xFFc89849)),
                      onPressed: _page < (rows.length / _rowsPerPage).ceil()
                          ? () => setState(() => _page++)
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_showDetails && _selectedRestaurant != null)
          _RestaurantDetailsModal(
            data: _selectedRestaurant!,
            onClose: () => setState(() => _showDetails = false),
            approved: _tab == 1,
          ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  bool isRight = false;
  _TabButton(
      {Key? key,
      required this.label,
      required this.selected,
      required this.isRight,
      required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 44,
          //  margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFc89849) : Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: isRight ? Radius.circular(0) : Radius.circular(22),
                bottomLeft: isRight ? Radius.circular(0) : Radius.circular(22),
                topRight: isRight ? Radius.circular(22) : Radius.circular(0),
                bottomRight:
                    isRight ? Radius.circular(22) : Radius.circular(0)),
            border: Border.all(color: const Color(0xFFc89849), width: 2),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFFc89849),
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String label;
  final double width;
  const _HeaderCell(this.label, {Key? key, required this.width})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Row(
        children: [
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          const SizedBox(width: 4),
      label.isEmpty? SizedBox.shrink():   Icon(Icons.arrow_drop_down, color: Colors.white, size: 20),
        ],
      ),
    );
  }
}

class _DataCell extends StatelessWidget {
  final String value;
  final double width;
  const _DataCell(this.value, {Key? key, required this.width})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

class _RestaurantDetailsModal extends StatelessWidget {
  final Map<String, String> data;
  final VoidCallback onClose;
  final bool approved;
  const _RestaurantDetailsModal(
      {Key? key,
      required this.data,
      required this.onClose,
      required this.approved})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
        ),
        Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 420,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Restaurant Details',
                        style: TextStyle(
                          color: const Color(0xFFc89849),
                          fontWeight: FontWeight.w700,
                          fontSize: 26,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close,
                            color: Colors.red, size: 28),
                        onPressed: onClose,
                        splashRadius: 24,
                        tooltip: 'Close',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _DetailRow('Restaurant Name', data['name'] ?? ''),
                  _DetailRow('Cuisine Type', data['cuisine'] ?? ''),
                  _DetailRow('Contact Number', '090078601'),
                  _DetailRow('Restaurant Address', 'johar town Lahore'),
                  _DetailRow('City', 'Lahore'),
                  _DetailRow('Restaurant Email', data['email'] ?? ''),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFc89849),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      approved ? 'Approved' : 'Approve',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow(this.label, this.value, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFFc89849),
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
