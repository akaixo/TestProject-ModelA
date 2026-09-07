import 'package:flutter/material.dart';
import 'payment_page.dart';

class TransferPage extends StatefulWidget {
  const TransferPage({super.key});

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  final List<Map<String, String>> _quickAccessUsers = [
    {
      'name': 'Simon',
      'image': 'assets/images/portrait1.png',
      'phone': '+1 234-567-8901',
    },
    {
      'name': 'Dion',
      'image': 'assets/images/portrait2.png',
      'phone': '+1 234-567-8902',
    },
    {
      'name': 'Sam',
      'image': 'assets/images/portrait3.png',
      'phone': '+1 234-567-8903',
    },
    {
      'name': 'Chris',
      'image': 'assets/images/portrait4.png',
      'phone': '+1 234-567-8904',
    },
    {
      'name': 'Julia',
      'image': 'assets/images/portrait5.png',
      'phone': '+1 234-567-8905',
    },
  ];

  final List<Map<String, String>> _allUsers = [
    {
      'name': 'Julia',
      'phone': '+1 555-019-2831',
      'image': 'assets/images/portrait5.png',
    },
    {
      'name': 'Robert Chan',
      'phone': '+1 555-014-3212',
      'image': 'assets/images/portrait6.png',
    },
    {
      'name': 'Mike',
      'phone': '+1 555-018-4532',
      'image': 'assets/images/portrait7.png',
    },
    {
      'name': 'Sarah Connor',
      'phone': '+1 555-011-9988',
      'image': 'assets/images/portrait1.png',
    },
    {
      'name': 'David Miller',
      'phone': '+1 555-012-7744',
      'image': 'assets/images/portrait2.png',
    },
    {
      'name': 'Emma Watson',
      'phone': '+1 555-013-3322',
      'image': 'assets/images/portrait3.png',
    },
    {
      'name': 'James Wilson',
      'phone': '+1 555-016-5511',
      'image': 'assets/images/portrait4.png',
    },
    {
      'name': 'Linda Taylor',
      'phone': '+1 555-017-6699',
      'image': 'assets/images/portrait5.png',
    },
    {
      'name': 'Thomas Anderson',
      'phone': '+1 555-015-8833',
      'image': 'assets/images/portrait6.png',
    },
    {
      'name': 'Patricia Moore',
      'phone': '+1 555-020-1122',
      'image': 'assets/images/portrait7.png',
    },
  ];

  List<Map<String, String>> _filteredUsers = [];
  Map<String, String>? _selectedUser;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredUsers = List.from(_allUsers);
  }

  void _filterUsers(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredUsers = List.from(_allUsers);
      } else {
        _filteredUsers = _allUsers
            .where(
              (user) =>
                  user['name']!.toLowerCase().contains(query.toLowerCase()) ||
                  user['phone']!.contains(query),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF333333)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24.0, 0.0, 24.0, 110.0),
              children: [
                const Text(
                  'Transfer',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFEFEF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _filterUsers,
                    decoration: const InputDecoration(
                      hintText: 'Search recipient',
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Quick Access',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 95,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _quickAccessUsers.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 16),
                    itemBuilder: (context, index) =>
                        _buildQuickAccessItem(_quickAccessUsers[index]),
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'All Users',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 16),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _filteredUsers.length,
                  itemBuilder: (context, index) =>
                      _buildUserRow(_filteredUsers[index]),
                ),
              ],
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 30,
            child: SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _selectedUser == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PaymentPage(user: _selectedUser!),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF755CFF),
                  disabledBackgroundColor: Colors.grey[300],
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessItem(Map<String, String> user) {
    final bool isSelected = _selectedUser?['name'] == user['name'];
    return GestureDetector(
      onTap: () => setState(() => _selectedUser = user),
      child: Column(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: isSelected
                  ? Border.all(color: const Color(0xFF755CFF), width: 3)
                  : null,
              image: DecorationImage(
                image: AssetImage(user['image']!),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            user['name']!,
            style: TextStyle(
              fontSize: 14,
              color: isSelected ? const Color(0xFF755CFF) : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserRow(Map<String, String> user) {
    final bool isSelected = _selectedUser?['name'] == user['name'];
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: () => setState(() => _selectedUser = user),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFF0ECFF) : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  image: DecorationImage(
                    image: AssetImage(user['image']!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user['name']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user['phone']!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
