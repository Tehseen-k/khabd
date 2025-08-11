import 'package:flutter/material.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({Key? key}) : super(key: key);

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  int _tab = 0;
  int _page = 1;
  final int _rowsPerPage = 10;
  bool _showDetails = false;
  Map<String, String>? _selectedUser;
  
  // Fixed column widths
  static const double colId = 130;
  static const double colName = 220;
  static const double colEmail = 260;
  static const double colLastActive = 180;
  static const double colPhone = 180;
  static const double colAction = 50;

  final List<Map<String, String>> _activeUsers = List.generate(15, (i) => {
    'id': '456',
    'name': [
      'Mohsin Zulfiqar',
      'Ahmad Ali',
      'Sara Ahmed',
      'Hassan Khan',
      'Fatima Sheikh',
      'Ali Raza',
      'Zara Malik',
      'Omar Farooq',
      'Ayesha Tariq',
      'Bilal Ahmed',
      'Mariam Hussain',
      'Faisal Iqbal',
      'Nadia Saleem',
      'Usman Ghani',
      'Rabia Nawaz',
    ][i],
    'email': 'Itsmohsinar@gmail.com',
    'lastActive': [
      '5m','5s','36s','3w','1y','59m','1h','12m','3h','21h','18h','2w','5d','12y','1d',
    ][i],
    'phone': '0300-1234567',
    'status': 'Active',
  });

  final List<Map<String, String>> _inactiveUsers = List.generate(8, (i) => {
    'id': '789',
    'name': [
      'Inactive User 1',
      'Inactive User 2', 
      'Inactive User 3',
      'Inactive User 4',
      'Inactive User 5',
      'Inactive User 6',
      'Inactive User 7',
      'Inactive User 8',
    ][i],
    'email': 'inactive@gmail.com',
    'lastActive': [
      '30d','45d','60d','90d','120d','180d','1y','2y',
    ][i],
    'phone': '0300-9876543',
    'status': 'Inactive',
  });

  @override
  Widget build(BuildContext context) {
    final users = _tab == 0 ? _activeUsers : _inactiveUsers;
    final start = (_page - 1) * _rowsPerPage;
    final end = (_page * _rowsPerPage).clamp(0, users.length);
    final pageUsers = users.sublist(start, end);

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
                  'Users',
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
                      label: 'Active',
                      selected: _tab == 0,
                      onTap: () => setState(() {
                        _tab = 0;
                        _page = 1;
                      }),
                      isRight: false,
                    ),
                    _TabButton(
                      label: 'Inactive',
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
                            children: _tab == 0
                                ? [
                                    _HeaderCell('User ID', width: colId),
                                    _HeaderCell('Name', width: colName),
                                    _HeaderCell('Email', width: colEmail),
                                    _HeaderCell('Last Active', width: colLastActive),
                                    _HeaderCell('', width: colAction),
                                  ]
                                : [
                                    _HeaderCell('User ID', width: colId),
                                    _HeaderCell('Name', width: colName),
                                    _HeaderCell('Email', width: colEmail),
                                    _HeaderCell('Phone', width: colPhone),
                                    _HeaderCell('', width: colAction),
                                  ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        // Table rows
                        ...pageUsers.map((user) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _DataCell(user['id']!, width: colId),
                              _DataCell(user['name']!, width: colName),
                              _DataCell(user['email']!, width: colEmail),
                              _DataCell(
                                  _tab == 0 ? user['lastActive']! : user['phone']!,
                                  width: _tab == 0 ? colLastActive : colPhone),
                              SizedBox(
                                width: colAction,
                                child: IconButton(
                                  icon: const Icon(Icons.open_in_new, color: Color(0xFFc89849), size: 20),
                                  onPressed: () {
                                    setState(() {
                                      _showDetails = true;
                                      _selectedUser = user;
                                    });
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
                      'Showing ${pageUsers.length} of ${users.length} Users',
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios_new_rounded, 
                          color: _page == 1 ? Colors.grey[400] : const Color(0xFFc89849)),
                      onPressed: _page > 1 ? () => setState(() => _page--) : null,
                    ),
                    ...List.generate((users.length / _rowsPerPage).ceil(), (i) => Padding(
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
                      icon: Icon(Icons.arrow_forward_ios_rounded, 
                          color: _page == (users.length / _rowsPerPage).ceil() ? Colors.grey[400] : const Color(0xFFc89849)),
                      onPressed: _page < (users.length / _rowsPerPage).ceil() ? () => setState(() => _page++) : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_showDetails && _selectedUser != null)
          _UserDetailsModal(
            data: _selectedUser!,
            onClose: () => setState(() => _showDetails = false),
            isActive: _tab == 0,
          ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool isRight;

  const _TabButton({
    Key? key,
    required this.label,
    required this.selected,
    required this.isRight,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFc89849) : Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: isRight ? Radius.circular(0) : Radius.circular(22),
              bottomLeft: isRight ? Radius.circular(0) : Radius.circular(22),
              topRight: isRight ? Radius.circular(22) : Radius.circular(0),
              bottomRight: isRight ? Radius.circular(22) : Radius.circular(0),
            ),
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

class _UserDetailsModal extends StatelessWidget {
  final Map<String, String> data;
  final VoidCallback onClose;
  final bool isActive;

  const _UserDetailsModal({
    Key? key,
    required this.data,
    required this.onClose,
    required this.isActive,
  }) : super(key: key);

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
                        'User Details',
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
                  _DetailRow('User Name', data['name'] ?? ''),
                  _DetailRow('Email Address', data['email'] ?? ''),
                  _DetailRow('Phone Number', data['phone'] ?? '0300-1234567'),
                  _DetailRow('Status', data['status'] ?? 'Active'),
                  _DetailRow('Last Active', data['lastActive'] ?? '5m'),
                  _DetailRow('Join Date', '15 Mar 2023'),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isActive ? Colors.red : const Color(0xFFc89849),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      isActive ? 'Block User' : 'Activate User',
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