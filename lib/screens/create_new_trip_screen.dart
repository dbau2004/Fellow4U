// lib/screens/create_new_trip_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_colors.dart';
import '../services/trip_service.dart';
import 'trip_information_screen.dart'; // Import để xài lại AddNewPlacesScreen

class CreateNewTripScreen extends StatefulWidget {
  const CreateNewTripScreen({super.key});

  @override
  State<CreateNewTripScreen> createState() => _CreateNewTripScreenState();
}

class _CreateNewTripScreenState extends State<CreateNewTripScreen> {
  int _travelerCount = 1;

  // Danh sách địa điểm chọn (Khởi tạo sẵn 2 cái mẫu theo Figma)
  final List<Map<String, String>> _selectedAttractions = [
    {
      'name': 'Dragon Bridge',
      'image': 'https://picsum.photos/seed/dragon/200/150',
    },
    {'name': 'Cham Museum', 'image': 'https://picsum.photos/seed/cham/200/150'},
    {
      'name': 'My Khe Beach',
      'image': 'https://picsum.photos/seed/mykhe/200/150',
    },
  ];

  final TextEditingController _locationController = TextEditingController(
    text: 'Danang, Vietnam',
  );
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeFromController = TextEditingController();
  final TextEditingController _timeToController = TextEditingController();
  final TextEditingController _feeController = TextEditingController();
  final TextEditingController _langController = TextEditingController(
    text: 'Korean, English',
  );

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryTeal,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(
        () =>
            _dateController.text =
                "${picked.month}/${picked.day}/${picked.year}",
      );
    }
  }

  Future<void> _selectTime(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryTeal,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => controller.text = picked.format(context));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Create New Trip',
          style: TextStyle(
            color: AppColors.textBlack,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Where you want to explore
            const Text(
              'Where you want to explore',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            _buildInputField(
              controller: _locationController,
              hint: 'Location',
              icon: Icons.location_on_outlined,
              isReadOnly: false,
            ),
            const SizedBox(height: 20),

            // 2. Date
            const Text(
              'Date',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            _buildInputField(
              controller: _dateController,
              hint: 'mm/dd/yy',
              icon: Icons.calendar_today_outlined,
              onTap: () => _selectDate(context),
            ),
            const SizedBox(height: 20),

            // 3. Time
            const Text(
              'Time',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    controller: _timeFromController,
                    hint: 'From',
                    icon: Icons.access_time,
                    onTap: () => _selectTime(context, _timeFromController),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildInputField(
                    controller: _timeToController,
                    hint: 'To',
                    icon: Icons.access_time,
                    onTap: () => _selectTime(context, _timeToController),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 4. Number of travelers
            const Text(
              'Number of travelers',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            _buildCounter(),
            const SizedBox(height: 20),

            // 5. Fee
            const Text(
              'Fee',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            _buildInputField(
              controller: _feeController,
              hint: 'Fee',
              icon: Icons.monetization_on_outlined,
              isReadOnly: false,
              suffixText: '(\$/hour)',
            ),
            const SizedBox(height: 20),

            // 6. Guide's Language
            const Text(
              'Guide\'s Language',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            _buildInputField(
              controller: _langController,
              hint: 'Languages',
              icon: Icons.language,
              isReadOnly: false,
            ),
            const SizedBox(height: 20),

            // 7. Attractions
            const Text(
              'Attractions',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 10),
            _buildAttractionsGrid(),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ElevatedButton(
            onPressed: () async {
              // Validate required fields
              if (_dateController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('❌ Vui lòng chọn ngày!')),
                );
                return;
              }

              if (_locationController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('❌ Vui lòng nhập địa điểm!')),
                );
                return;
              }

              try {
                // Get current user ID
                final currentUser = FirebaseAuth.instance.currentUser;
                if (currentUser == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('❌ Người dùng chưa đăng nhập!'),
                    ),
                  );
                  return;
                }

                // Parse date - format is "m/d/yyyy"
                final dateParts = _dateController.text.split('/');
                final startDate = DateTime(
                  int.parse(dateParts[2]),
                  int.parse(dateParts[0]),
                  int.parse(dateParts[1]),
                );

                // End date is same day for now (or could be +1 day)
                final endDate = startDate.add(const Duration(days: 1));

                // Get trip service and create trip
                final tripService = TripService();
                final success = await tripService.createTrip(
                  userId: currentUser.uid,
                  title: _locationController.text,
                  startDate: startDate,
                  endDate: endDate,
                  description: 'Trip to ${_locationController.text}',
                  budget: double.tryParse(_feeController.text) ?? 0.0,
                  maxParticipants: _travelerCount,
                  itinerary: [
                    'Day 1: Arrive at ${_locationController.text}',
                    'Day 2: Explore attractions',
                  ],
                );

                if (success) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Tạo chuyến đi thành công!'),
                      ),
                    );
                    Navigator.pop(context);
                  }
                } else {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('❌ Lỗi tạo chuyến đi!')),
                    );
                  }
                }
              } catch (e) {
                debugPrint('❌ Error creating trip: $e');
                if (mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('❌ Lỗi: $e')));
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryTeal,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'DONE',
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

  // CÁC WIDGET PHỤ TRỢ (Tương tự Trip Information)
  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    VoidCallback? onTap,
    bool isReadOnly = true,
    String? suffixText,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: isReadOnly,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textGray, fontSize: 14),
        prefixIcon: Icon(icon, color: AppColors.textGray, size: 20),
        suffixText: suffixText,
        suffixStyle: const TextStyle(color: AppColors.textGray, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.borderGray.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryTeal),
        ),
      ),
    );
  }

  Widget _buildCounter() {
    return Container(
      width: 120,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderGray.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(
              Icons.arrow_drop_down,
              color: AppColors.primaryTeal,
            ),
            onPressed: () {
              if (_travelerCount > 1) setState(() => _travelerCount--);
            },
          ),
          Text(
            '$_travelerCount',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_drop_up, color: AppColors.primaryTeal),
            onPressed: () => setState(() => _travelerCount++),
          ),
        ],
      ),
    );
  }

  Widget _buildAttractionsGrid() {
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      children: [
        GestureDetector(
          onTap: () async {
            // Gọi màn hình AddNewPlacesScreen đã code ở luồng trước
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddNewPlacesScreen(),
              ),
            );
            if (result != null && result is Map<String, String>) {
              setState(() => _selectedAttractions.add(result));
            }
          },
          child: Container(
            width: 100,
            height: 75,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: AppColors.primaryTeal.withValues(alpha: 0.5),
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add, color: AppColors.primaryTeal),
                const SizedBox(height: 4),
                Text(
                  'Add New',
                  style: TextStyle(
                    color: AppColors.primaryTeal.withValues(alpha: 0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        ..._selectedAttractions.map(
          (place) => _buildAttractionCard(place['name']!, place['image']!),
        ),
      ],
    );
  }

  Widget _buildAttractionCard(String name, String imageUrl) {
    return SizedBox(
      width: 100,
      height: 75,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imageUrl,
              width: 100,
              height: 75,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.7),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 6,
            left: 6,
            right: 6,
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: AppColors.primaryTeal,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 10),
            ),
          ),
        ],
      ),
    );
  }
}
