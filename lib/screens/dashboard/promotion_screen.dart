import 'package:flutter/material.dart';

class PromotionScreen extends StatefulWidget {
  final int selectedSubTab;
  final void Function(Map<String, String>)? onShowDetail;
  final void Function(Map<String, dynamic>)? onShowSponsorDetail;
  const PromotionScreen({Key? key, required this.selectedSubTab, this.onShowDetail, this.onShowSponsorDetail}) : super(key: key);

  @override
  State<PromotionScreen> createState() => _PromotionScreenState();
}

class _PromotionScreenState extends State<PromotionScreen> {
  int _tab = 0;
  int _page = 1;
  final int _rowsPerPage = 10;
  bool _showDetails = false;
  Map<String, String>? _selectedRow;

  final List<String> _tabs = ['Pending', 'Rejected', 'Approved', 'Live'];
  final List<Map<String, String>> _rows = List.generate(15, (i) => {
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
      'Twilight Tavern & Lounge',
      'Another Restaurant',
    ][i],
    'email': 'Itsmohsinar@gmail.com',
    'cuisine': 'L878891200',
    'request': [
      '5m','5s','36s','3w','1y','59m','1h','12m','3h','21h','18h','2w','5d','12y','1d',
    ][i],
  });

  // Sponsor data for the sponsor tab
  final List<Map<String, dynamic>> _sponsorRows = List.generate(15, (i) => {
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
      'Twilight Tavern & Lounge',
      'Cheezious',
    ][i],
    'email': 'Itsmohsinar@gmail.com',
    'cuisine': 'L878891200',
    'request': [
      '5m','5s','36s','3w','1y','59m','1h','12m','3h','21h','18h','2w','5d','12y','1d',
    ][i],
    'address': 'johar town Lahore',
    'city': 'Lahore',
    'phone': '090078601',
    'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
  });

  // Fixed column widths
  static const double colId = 130;
  static const double colName = 220;
  static const double colEmail = 260;
  static const double colCuisine = 180;
  static const double colRequest = 100;
  static const double colAction = 50;

  @override
  Widget build(BuildContext context) {
    // Show sponsor content if selectedSubTab is 2
    if (widget.selectedSubTab == 2) {
      return _buildSponsorContent();
    }

    // Original promotion content for other sub-tabs
    final start = (_page - 1) * _rowsPerPage;
    final end = (_page * _rowsPerPage).clamp(0, _rows.length);
    final pageRows = _rows.sublist(start, end);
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
                        'Promotion',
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
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Row(
                        children: List.generate(_tabs.length, (i) => Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() { _tab = i; _page = 1; }),
                            child: Container(
                              height: 44,
                              margin: EdgeInsets.only(right: i < _tabs.length - 1 ? 8 : 0),
                              decoration: BoxDecoration(
                                color: _tab == i ? const Color(0xFFc89849) : Colors.white,
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(color: const Color(0xFFc89849), width: 2),
                              ),
                              child: Center(
                                child: Text(
                                  _tabs[i],
                                  style: TextStyle(
                                    color: _tab == i ? Colors.white : const Color(0xFFc89849),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )),
                      ),
                    ),
                    const SizedBox(height: 16),
              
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
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                            decoration: const BoxDecoration(
                              color: Color(0xFFc89849),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                            ),
                            child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _HeaderCell('Restaurant ID', width: colId),
                              _HeaderCell('Name', width: colName),
                              _HeaderCell('Email', width: colEmail),
                              _HeaderCell('Cuisine Type', width: colCuisine),
                              _HeaderCell('Request', width: colRequest),
                              _HeaderCell('', width: colAction),
                              ],
                            ),
                          ),
                        const SizedBox(height: 4),
                          // Table rows
                          ...pageRows.map((row) => Container(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                              _DataCell(row['id']!, width: colId),
                              _DataCell(row['name']!, width: colName),
                              _DataCell(row['email']!, width: colEmail),
                              _DataCell(row['cuisine']!, width: colCuisine),
                              _DataCell(row['request']!, width: colRequest),
                                SizedBox(
                                width: colAction,
                                  child: IconButton(
                                    icon: const Icon(Icons.open_in_new, color: Color(0xFFc89849), size: 20),
                                onPressed: () {
                                  if (widget.onShowDetail != null) {
                                    widget.onShowDetail!(row);
                                  } else {
                                    setState(() {
                                      _showDetails = true;
                                      _selectedRow = row;
                                    });
                                  }
                                },
                                  ),
                                ),
                              ],
                            ),
                          )),
                        ],
                    ),
                  ),
                      ),
                    ),
                    // Pagination and info
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      child: Row(
                        children: [
                          Text(
                            'Showing ${pageRows.length} of ${_rows.length} Users',
                            style: const TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: Icon(Icons.arrow_back_ios_new_rounded, color: _page == 1 ? Colors.grey[400] : const Color(0xFFc89849)),
                            onPressed: _page > 1 ? () => setState(() => _page--) : null,
                          ),
                          ...List.generate((_rows.length / _rowsPerPage).ceil(), (i) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Material(
                              color: _page == i + 1 ? const Color(0xFFc89849) : Colors.white,
                              shape: const CircleBorder(),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () => setState(() => _page = i + 1),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    '${i + 1}',
                                    style: TextStyle(
                                      color: _page == i + 1 ? Colors.white : const Color(0xFFc89849),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )),
                          IconButton(
                            icon: Icon(Icons.arrow_forward_ios_rounded, color: _page == (_rows.length / _rowsPerPage).ceil() ? Colors.grey[400] : const Color(0xFFc89849)),
                            onPressed: _page < (_rows.length / _rowsPerPage).ceil() ? () => setState(() => _page++) : null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
        if (_showDetails && _selectedRow != null && widget.onShowDetail == null)
          _PromotionDetailsModal(
            data: _selectedRow!,
            onClose: () => setState(() => _showDetails = false),
          ),
      ],
    );
  }

  Widget _buildSponsorContent() {
    final start = (_page - 1) * _rowsPerPage;
    final end = (_page * _rowsPerPage).clamp(0, _sponsorRows.length);
    final pageRows = _sponsorRows.sublist(start, end);
    
    return Container(
      color: const Color(0xFF323b40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Sponsor',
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
          const SizedBox(height: 24),
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3a434a),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search Restaurant...',
                        hintStyle: const TextStyle(color: Colors.white54),
                        prefixIcon: const Icon(Icons.search, color: Colors.white54),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFc89849),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Center(
                    child: Text(
                      'All Restaurants',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Center(
                    child: Text(
                      'Sponsor',
                      style: TextStyle(
                        color: Color(0xFF323b40),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.55,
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
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                      decoration: const BoxDecoration(
                        color: Color(0xFFc89849),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _HeaderCell('Restaurant ID', width: colId),
                          _HeaderCell('Name', width: colName),
                          _HeaderCell('Email', width: colEmail),
                          _HeaderCell('Cuisine Type', width: colCuisine),
                          _HeaderCell('Request', width: colRequest),
                          _HeaderCell('', width: colAction),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Table rows
                    ...pageRows.map((row) => Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _DataCell(row['id']!, width: colId),
                          _DataCell(row['name']!, width: colName),
                          _DataCell(row['email']!, width: colEmail),
                          _DataCell(row['cuisine']!, width: colCuisine),
                          _DataCell(row['request']!, width: colRequest),
                          SizedBox(
                            width: colAction,
                            child: IconButton(
                              icon: const Icon(Icons.open_in_new, color: Color(0xFFc89849), size: 20),
                              onPressed: () {
                                if (widget.onShowSponsorDetail != null) {
                                  widget.onShowSponsorDetail!(row);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ),
          // Pagination and info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            child: Row(
              children: [
                Text(
                  'Showing ${pageRows.length} of ${_sponsorRows.length} Users',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.arrow_back_ios_new_rounded, color: _page == 1 ? Colors.grey[400] : const Color(0xFFc89849)),
                  onPressed: _page > 1 ? () => setState(() => _page--) : null,
                ),
                ...List.generate((_sponsorRows.length / _rowsPerPage).ceil(), (i) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Material(
                    color: _page == i + 1 ? const Color(0xFFc89849) : Colors.white,
                    shape: const CircleBorder(),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => setState(() => _page = i + 1),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            color: _page == i + 1 ? Colors.white : const Color(0xFFc89849),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                )),
                IconButton(
                  icon: Icon(Icons.arrow_forward_ios_rounded, color: _page == (_sponsorRows.length / _rowsPerPage).ceil() ? Colors.grey[400] : const Color(0xFFc89849)),
                  onPressed: _page < (_sponsorRows.length / _rowsPerPage).ceil() ? () => setState(() => _page++) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String label;
  final double width;
  const _HeaderCell(this.label, {Key? key, required this.width}) : super(key: key);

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
          label.isEmpty ? const SizedBox.shrink() : const Icon(Icons.arrow_drop_down, color: Colors.white, size: 20),
        ],
      ),
    );
  }
}

class _DataCell extends StatelessWidget {
  final String value;
  final double width;
  const _DataCell(this.value, {Key? key, required this.width}) : super(key: key);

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

class _PromotionDetailsModal extends StatelessWidget {
  final Map<String, String> data;
  final VoidCallback onClose;
  const _PromotionDetailsModal({Key? key, required this.data, required this.onClose}) : super(key: key);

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
                        'Promotion Details',
                        style: TextStyle(
                          color: const Color(0xFFc89849),
                          fontWeight: FontWeight.w700,
                          fontSize: 26,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red, size: 28),
                        onPressed: onClose,
                        splashRadius: 24,
                        tooltip: 'Close',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _DetailRow('Restaurant Name', data['name'] ?? ''),
                  _DetailRow('Cuisine Type', data['cuisine'] ?? ''),
                  _DetailRow('Restaurant Email', data['email'] ?? ''),
                  _DetailRow('Request', data['request'] ?? ''),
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
                    child: const Text(
                      'Approve',
                      style: TextStyle(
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