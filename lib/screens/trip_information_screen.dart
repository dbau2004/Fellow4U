// lib/screens/trip_information_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

// ============================================================================
// MÀN HÌNH 1: TRIP INFORMATION (ĐẶT LỊCH)
// ============================================================================
class TripInformationScreen extends StatefulWidget {
  const TripInformationScreen({super.key});

  @override
  State<TripInformationScreen> createState() => _TripInformationScreenState();
}

class _TripInformationScreenState extends State<TripInformationScreen> {
  int _travelerCount = 1;

  // Thêm 'final' để tối ưu bộ nhớ theo gợi ý của Flutter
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

  // Controller cho các ô text
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeFromController = TextEditingController();
  final TextEditingController _timeToController = TextEditingController();

  // Hàm mở DatePicker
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
      setState(() {
        _dateController.text = "${picked.month}/${picked.day}/${picked.year}";
      });
    }
  }

  // Hàm mở TimePicker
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
      setState(() {
        controller.text = picked.format(context);
      });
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
          onPressed:
              () => Navigator.pop(context), // ĐÃ FIX TỪ onTap -> onPressed
        ),
        title: const Text(
          'Trip Information',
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
            // 1. Date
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

            // 2. Time (From - To)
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

            // 3. City
            const Text(
              'City',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            _buildInputField(
              hint: 'Danang',
              icon: Icons.location_on_outlined,
              isReadOnly: false,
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

            // 5. Attractions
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
            onPressed: () {
              // TODO: Xử lý Submit lưu thông tin chuyến đi
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Đặt lịch thành công!')),
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  AppColors.primaryTeal, // ĐÃ FIX TỪ primary -> backgroundColor
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'DONE',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  // Widget ô nhập liệu có icon
  Widget _buildInputField({
    TextEditingController? controller,
    required String hint,
    required IconData icon,
    VoidCallback? onTap,
    bool isReadOnly = true,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: isReadOnly,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textGray, fontSize: 14),
        prefixIcon: Icon(icon, color: AppColors.textGray, size: 20),
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        // ĐÃ FIX withOpacity -> withValues(alpha: x)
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

  // Widget Bộ đếm số người
  Widget _buildCounter() {
    return Container(
      width: 120,
      decoration: BoxDecoration(
        // ĐÃ FIX withOpacity -> withValues(alpha: x)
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

  // Lưới danh sách các địa điểm
  Widget _buildAttractionsGrid() {
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      children: [
        // Nút Add New
        GestureDetector(
          onTap: () async {
            // Mở màn hình Add New Places và nhận dữ liệu trả về
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddNewPlacesScreen(),
              ),
            );
            if (result != null && result is Map<String, String>) {
              setState(() {
                _selectedAttractions.add(result);
              });
            }
          },
          child: Container(
            width: 100,
            height: 75,
            decoration: BoxDecoration(
              color: Colors.white,
              // ĐÃ FIX withOpacity -> withValues(alpha: x)
              border: Border.all(
                color: AppColors.primaryTeal.withValues(alpha: 0.5),
                width: 1,
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add, color: AppColors.primaryTeal),
                const SizedBox(height: 4),
                // ĐÃ FIX withOpacity -> withValues(alpha: x)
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

        // ĐÃ FIX: Xóa .toList() thừa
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
          // Gradient tối dưới chân chữ
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                // ĐÃ FIX withOpacity -> withValues(alpha: x)
                colors: [
                  Colors.black.withValues(alpha: 0.7),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Text tên địa điểm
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
          // Dấu tick xanh lá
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

// ============================================================================
// MÀN HÌNH 2: ADD NEW PLACES (TÌM & THÊM ĐỊA ĐIỂM)
// ============================================================================
class AddNewPlacesScreen extends StatefulWidget {
  const AddNewPlacesScreen({super.key});

  @override
  State<AddNewPlacesScreen> createState() => _AddNewPlacesScreenState();
}

class _AddNewPlacesScreenState extends State<AddNewPlacesScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _showResults = false;
  Map<String, String>? _selectedPlace; // Địa điểm đang được chọn

  // Dữ liệu giả lập tìm kiếm
  final List<String> _suggestions = [
    'Cong Coffee',
    'Cong Hoa Market',
    'Cong Cho',
    'Cong Church',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textBlack),
          onPressed:
              () => Navigator.pop(context), // ĐÃ FIX TỪ onTap -> onPressed
        ),
        title: const Text(
          'New Attractions',
          style: TextStyle(
            color: AppColors.textBlack,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              // Trả dữ liệu về màn hình trước
              if (_selectedPlace != null) {
                Navigator.pop(context, _selectedPlace);
              } else {
                Navigator.pop(context);
              }
            },
            child: const Text(
              'DONE',
              style: TextStyle(
                color: AppColors.primaryTeal,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thanh tìm kiếm
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                // ĐÃ FIX withOpacity -> withValues(alpha: x)
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _showResults =
                        value.toLowerCase() ==
                        'cong'; // Giả lập gõ chữ 'cong' thì hiện kết quả
                    if (value.isEmpty) _selectedPlace = null;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Type a Place',
                  hintStyle: const TextStyle(color: AppColors.textGray),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  suffixIcon: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      // ĐÃ FIX withOpacity -> withValues(alpha: x)
                      color:
                          _searchController.text.isNotEmpty
                              ? AppColors.primaryTeal
                              : AppColors.borderGray.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Dropdown kết quả (Nếu gõ chữ)
            if (_showResults && _selectedPlace == null)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  // ĐÃ FIX withOpacity -> withValues(alpha: x)
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children:
                      _suggestions
                          .map(
                            (place) => ListTile(
                              title: Text(
                                place,
                                style: const TextStyle(fontSize: 14),
                              ),
                              onTap: () {
                                setState(() {
                                  _searchController.clear();
                                  _showResults = false;
                                  // Chọn Cong Coffee
                                  _selectedPlace = {
                                    'name': place,
                                    'image':
                                        'https://picsum.photos/seed/cong/200/150',
                                  };
                                });
                              },
                            ),
                          )
                          .toList(),
                ),
              ),

            const SizedBox(height: 20),

            // Hiển thị Card địa điểm đã chọn (Giống màn hình cuối cùng trong Figma)
            if (_selectedPlace != null)
              SizedBox(
                width: 120,
                height: 90,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        _selectedPlace!['image']!,
                        width: 120,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        // ĐÃ FIX withOpacity -> withValues(alpha: x)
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
                      bottom: 8,
                      left: 8,
                      right: 8,
                      child: Text(
                        _selectedPlace!['name']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryTeal,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
