// lib/screens/tour_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_colors.dart';
import '../models/tour.dart';
import '../services/trip_service.dart';
import '../widgets/safe_network_image.dart';
import 'my_trips_screen.dart';

class TourDetailScreen extends StatefulWidget {
  final Tour? tour;

  const TourDetailScreen({super.key, this.tour});

  @override
  State<TourDetailScreen> createState() => _TourDetailScreenState();
}

class _TourDetailScreenState extends State<TourDetailScreen> {
  int _selectedDay = 1; // Quản lý trạng thái tab Day 1 hay Day 2
  bool _isBooking = false;

  late TripService _tripService;

  @override
  void initState() {
    super.initState();
    _tripService = TripService();
  }

  /// Booking functionality
  Future<void> _bookTour() async {
    if (widget.tour == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Tour data not available')));
      return;
    }

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please login first')));
      return;
    }

    setState(() => _isBooking = true);

    try {
      // Calculate start and end dates (start tomorrow, duration based on tour)
      final now = DateTime.now();
      final startDate = now.add(const Duration(days: 1));
      final endDate = startDate.add(Duration(days: widget.tour!.duration - 1));

      // Create a trip from the tour
      final success = await _tripService.createTrip(
        userId: currentUser.uid,
        title: widget.tour!.title,
        description: widget.tour!.description,
        startDate: startDate,
        endDate: endDate,
        guideId: widget.tour!.guideId,
        destinationId: widget.tour!.destinationId,
        budget: widget.tour!.price,
        maxParticipants: widget.tour!.groupSize,
        itinerary: widget.tour!.itinerary,
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Tour booked successfully!'),
            duration: Duration(seconds: 2),
          ),
        );
        // Navigate to My Trips after a short delay
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const MyTripsScreen()),
            );
          }
        });
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('❌ Failed to book tour')));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) {
        setState(() => _isBooking = false);
      }
    }
  }

  // Hàm hiển thị Popup Share
  void _showShareBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Share on',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildShareIcon(
                    Icons.facebook,
                    'Facebook',
                    const Color(0xFF1877F2),
                  ),
                  _buildShareIcon(
                    Icons.g_mobiledata,
                    'Google',
                    const Color(0xFFDB4437),
                  ),
                  _buildShareIcon(
                    Icons.chat_bubble,
                    'Kakao Talk',
                    const Color(0xFFFFE812),
                    iconColor: Colors.brown,
                  ),
                  _buildShareIcon(
                    Icons.phone,
                    'Whatsapp',
                    const Color(0xFF25D366),
                  ),
                  _buildShareIcon(
                    Icons.flutter_dash,
                    'Twitter',
                    const Color(0xFF1DA1F2),
                  ), // Dùng tạm icon chim cánh cụt cho Twitter
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: const BorderSide(color: AppColors.borderGray),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: AppColors.primaryTeal,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShareIcon(
    IconData icon,
    String label,
    Color bgColor, {
    Color iconColor = Colors.white,
  }) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 30),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: AppColors.textGray),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderImage(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleAndPrice(),
                  const SizedBox(height: 20),
                  _buildSummaryCard(),
                  const SizedBox(height: 30),
                  _buildScheduleSection(),
                  const SizedBox(height: 30),
                  _buildPriceTable(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ElevatedButton(
            onPressed: _isBooking ? null : _bookTour,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryTeal,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child:
                _isBooking
                    ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 2,
                      ),
                    )
                    : const Text(
                      'BOOK THIS TOUR',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
          ),
        ),
      ),
    );
  }

  // 1. Header Image & Icons
  Widget _buildHeaderImage() {
    final imageUrl =
        widget.tour?.imageUrls.isNotEmpty == true
            ? widget.tour!.imageUrls[0]
            : 'https://banahillstickets.com/wp-content/uploads/2025/02/Is-Bana-Hills-Worth-visiting-it.jpg';

    return SizedBox(
      height: 250,
      child: Stack(
        children: [
          // Image with error handling
          SafeNetworkImageHero(imageUrl: imageUrl, height: 250),
          // Gradient để icon dễ nhìn
          Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Icons Top
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 10.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Row(
                    children: [
                      _buildHeaderIconButton(
                        Icons.share_outlined,
                        onTap: _showShareBottomSheet,
                      ),
                      const SizedBox(width: 10),
                      _buildHeaderIconButton(Icons.favorite_border),
                      const SizedBox(width: 10),
                      _buildHeaderIconButton(Icons.bookmark_border),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Dots Indicator (Giả lập)
          Positioned(
            bottom: 15,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryTeal,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIconButton(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  // 2. Title & Price
  Widget _buildTitleAndPrice() {
    final tour = widget.tour;
    final title = tour?.title ?? 'Da Nang - Ba Na - Hoi An';
    final price = tour?.price ?? 400.0;
    final rating = tour?.rating ?? 5.0;
    final reviews = tour?.reviews ?? 145;
    final guideName = tour?.guideName ?? 'dulichviet';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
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
              const SizedBox(height: 8),
              Row(
                children: [
                  ...List.generate(
                    5,
                    (index) => const Icon(
                      Icons.star,
                      color: AppColors.accentYellow,
                      size: 14,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '$reviews Reviews',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textGray,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text(
                    'Provider  ',
                    style: TextStyle(fontSize: 12, color: AppColors.textGray),
                  ),
                  Text(
                    guideName,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.primaryTeal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryTeal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '\$${(price * 1.1).toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textGray,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 3. Summary Card
  Widget _buildSummaryCard() {
    final tour = widget.tour;
    final itinerary = tour?.location ?? 'Da Nang - Ba Na - Hoi An';
    final duration = tour?.duration ?? 2;
    final groupSize = tour?.groupSize ?? 15;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderGray.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Summary',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          _buildSummaryItem('Itinerary', itinerary),
          _buildSummaryItem(
            'Duration',
            '$duration days${duration > 1 ? ', ${duration - 1} nights' : ', 0 nights'}',
          ),
          _buildSummaryItem('Group Size', 'Max $groupSize persons'),
          _buildSummaryItem(
            'Difficulty',
            tour?.difficulty ?? 'Easy',
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String title, String value, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: AppColors.textGray),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
            ),
          ),
        ],
      ),
    );
  }

  // 4. Schedule & Timeline
  Widget _buildScheduleSection() {
    final tour = widget.tour;
    final itinerary = tour?.itinerary ?? [];
    final duration = tour?.duration ?? 2;

    // Generate day tabs based on tour duration
    final dayTabs = List.generate(
      duration,
      (index) => _buildTab(index + 1, 'Day ${index + 1}'),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.map_outlined, color: AppColors.textBlack),
            SizedBox(width: 8),
            Text(
              'Schedule',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 15),
        // Tabs for days
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: dayTabs),
        ),
        const SizedBox(height: 20),
        Text(
          tour?.location ?? 'Ho Chi Minh - Da Nang',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 15),

        // Timeline content based on selected day
        if (itinerary.isEmpty) ...[
          _buildTimelineItem('8:00AM', 'Tour activities and experiences'),
          _buildTimelineItem('12:00PM', 'Lunch break'),
          _buildTimelineItem('3:00PM', 'Afternoon activities', isLast: true),
        ] else if (_selectedDay <= itinerary.length) ...[
          _buildTimelineItem(
            '8:00AM',
            itinerary[_selectedDay - 1],
            isLast: true,
          ),
        ],
      ],
    );
  }

  Widget _buildTab(int dayIndex, String title) {
    bool isActive = _selectedDay == dayIndex;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDay = dayIndex;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryTeal : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : AppColors.textGray,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem(
    String time,
    String description, {
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cột timeline bên trái
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.only(top: 3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryTeal, width: 3),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.borderGray.withValues(alpha: 0.5),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 15),
          // Nội dung bên phải
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    time,
                    style: const TextStyle(
                      color: AppColors.primaryTeal,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(
                      color: AppColors.textGray,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 5. Price Table
  Widget _buildPriceTable() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.monetization_on_outlined, color: AppColors.textBlack),
            SizedBox(width: 8),
            Text(
              'Price',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.borderGray.withValues(alpha: 0.5),
            ),
          ),
          child: Column(
            children: [
              _buildPriceRow('Adult (>10 years old)', '\$400.00'),
              Divider(
                height: 1,
                color: AppColors.borderGray.withValues(alpha: 0.5),
              ),
              _buildPriceRow('Child (5 - 10 years old)', '\$320.00'),
              Divider(
                height: 1,
                color: AppColors.borderGray.withValues(alpha: 0.5),
              ),
              _buildPriceRow('Child (<5 years old)', 'Free'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(String label, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.textGray),
          ),
          Text(
            price,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textBlack,
            ),
          ),
        ],
      ),
    );
  }
}
