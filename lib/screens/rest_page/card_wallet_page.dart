import 'package:flutter/material.dart';

class CardWalletPage extends StatefulWidget {
  const CardWalletPage({super.key});

  @override
  State<CardWalletPage> createState() => _CardWalletPageState();
}

class _CardWalletPageState extends State<CardWalletPage> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;

  final List<Map<String, String>> _cards = [
    {'number': '9338', 'balance': '\$ 8,637', 'date': '07/25'},
    {'number': '4210', 'balance': '\$ 3,120', 'date': '11/26'},
    {'number': '7805', 'balance': '\$ 1,450', 'date': '03/24'},
  ];

  final Map<int, List<Map<String, dynamic>>> _transactionsPerCard = {
    0: [
      {
        'title': 'Part-time Income',
        'date': '2022/12/21',
        'amount': '+ \$50.00',
        'isIncome': true,
      },
      {
        'title': 'Membership Top-Up',
        'date': '2022/12/20',
        'amount': '- \$70.00',
        'isIncome': false,
      },
      {
        'title': 'Everyday Purchases',
        'date': '2022/12/20',
        'amount': '- \$66.00',
        'isIncome': false,
      },
      {
        'title': 'Grocery Store',
        'date': '2022/12/19',
        'amount': '- \$34.20',
        'isIncome': false,
      },
      {
        'title': 'Freelance Payment',
        'date': '2022/12/18',
        'amount': '+ \$120.00',
        'isIncome': true,
      },
    ],
    1: [
      {
        'title': 'Online Shopping',
        'date': '2022/12/22',
        'amount': '- \$150.00',
        'isIncome': false,
      },
      {
        'title': 'Salary Transfer',
        'date': '2022/12/15',
        'amount': '+ \$2,500.00',
        'isIncome': true,
      },
      {
        'title': 'Coffee Shop',
        'date': '2022/12/14',
        'amount': '- \$5.50',
        'isIncome': false,
      },
      {
        'title': 'Streaming Subscription',
        'date': '2022/12/10',
        'amount': '- \$14.99',
        'isIncome': false,
      },
      {
        'title': 'Refund',
        'date': '2022/12/08',
        'amount': '+ \$25.00',
        'isIncome': true,
      },
    ],
    2: [
      {
        'title': 'Restaurant Bill',
        'date': '2022/12/21',
        'amount': '- \$85.00',
        'isIncome': false,
      },
      {
        'title': 'Gas Station',
        'date': '2022/12/18',
        'amount': '- \$45.00',
        'isIncome': false,
      },
      {
        'title': 'Cashback Bonus',
        'date': '2022/12/15',
        'amount': '+ \$10.00',
        'isIncome': true,
      },
      {
        'title': 'Bookstore',
        'date': '2022/12/12',
        'amount': '- \$22.00',
        'isIncome': false,
      },
      {
        'title': 'Mobile Recharge',
        'date': '2022/12/05',
        'amount': '- \$15.00',
        'isIncome': false,
      },
    ],
  };

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showCardOptionsBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 32.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildOptionButton(
                icon: Icons.delete_outline,
                label: 'Delete',
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              _buildOptionButton(
                icon: Icons.edit_outlined,
                label: 'Edit',
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOptionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.black87, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentTransactions = _transactionsPerCard[_currentPage] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF333333)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Your Cards',
          style: TextStyle(
            color: Color(0xFF333333),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Card Carousel
            SizedBox(
              height: 220,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _cards.length,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildCardItem(index);
                },
              ),
            ),
            const SizedBox(height: 16),
            // Carousel Indicator Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _cards.length,
                (index) => _buildIndicator(index),
              ),
            ),
            const SizedBox(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Card Activity',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                itemCount: currentTransactions.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final tx = currentTransactions[index];
                  return _buildActivityItem(
                    title: tx['title'],
                    date: tx['date'],
                    amount: tx['amount'],
                    isIncome: tx['isIncome'],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardItem(int index) {
    final cardData = _cards[index];

    return GestureDetector(
      onTap: _showCardOptionsBottomSheet,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: const DecorationImage(
            image: AssetImage('assets/images/card.png'),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/logo-visa.png',
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                  Text(
                    cardData['number']!,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    cardData['balance']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    cardData['date']!,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator(int index) {
    bool isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      height: 6,
      width: isActive ? 24 : 6,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF755CFF) : Colors.grey[300],
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  Widget _buildActivityItem({
    required String title,
    required String date,
    required String amount,
    required bool isIncome,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.01),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isIncome
                  ? const Color(0xFFF3F0FF)
                  : const Color(0xFFFFF2F2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isIncome ? Icons.arrow_downward : Icons.arrow_upward,
              color: isIncome
                  ? const Color(0xFF755CFF)
                  : const Color(0xFFFF5C5C),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isIncome
                  ? const Color(0xFF00C579)
                  : const Color(0xFFFF4D4D),
            ),
          ),
        ],
      ),
    );
  }
}
