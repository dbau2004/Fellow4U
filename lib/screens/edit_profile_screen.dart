import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/user.dart';
import '../services/user_service.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

class EditProfileScreen extends StatefulWidget {
  final User? currentUser;

  const EditProfileScreen({super.key, this.currentUser});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _bioController;
  late TextEditingController _countryController;
  late TextEditingController _avatarUrlController;

  final UserService _userService = UserService();
  bool _isSaving = false;

  // For Guide-specific fields
  late TextEditingController _pricePerDayController;
  late TextEditingController _yearsExperienceController;
  List<String> _selectedLanguages = [];
  List<String> _selectedSpecialties = [];

  final List<String> _availableLanguages = [
    'English',
    'Vietnamese',
    'French',
    'Spanish',
    'German',
    'Italian',
    'Chinese',
    'Japanese',
  ];

  final List<String> _availableSpecialties = [
    'Adventure',
    'Beach',
    'Culture',
    'Food',
    'Hiking',
    'History',
    'Nature',
    'Photography',
    'Water Sports',
  ];

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _firstNameController = TextEditingController(
      text: widget.currentUser?.firstName ?? '',
    );
    _lastNameController = TextEditingController(
      text: widget.currentUser?.lastName ?? '',
    );
    _bioController = TextEditingController(text: widget.currentUser?.bio ?? '');
    _countryController = TextEditingController(
      text: widget.currentUser?.country ?? '',
    );
    _avatarUrlController = TextEditingController(
      text: widget.currentUser?.avatar ?? '',
    );
    _pricePerDayController = TextEditingController(
      text: widget.currentUser?.pricePerDay?.toString() ?? '',
    );
    _yearsExperienceController = TextEditingController(
      text: widget.currentUser?.yearsExperience?.toString() ?? '',
    );

    _selectedLanguages = List.from(widget.currentUser?.languages ?? []);
    _selectedSpecialties = List.from(widget.currentUser?.specialties ?? []);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _bioController.dispose();
    _countryController.dispose();
    _avatarUrlController.dispose();
    _pricePerDayController.dispose();
    _yearsExperienceController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (_firstNameController.text.isEmpty) {
      _showError('First name cannot be empty');
      return;
    }

    setState(() => _isSaving = true);

    try {
      final currentUser = firebase_auth.FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final Map<String, dynamic> updates = {
        'firstName': _firstNameController.text.trim(),
        'lastName': _lastNameController.text.trim(),
        'bio': _bioController.text.trim(),
        'country': _countryController.text.trim(),
        'avatar': _avatarUrlController.text.trim(),
      };

      // Add guide-specific fields if user is a guide
      if (widget.currentUser?.userType == 'Guide') {
        if (_pricePerDayController.text.isNotEmpty) {
          updates['pricePerDay'] = double.parse(
            _pricePerDayController.text.trim(),
          );
        }
        if (_yearsExperienceController.text.isNotEmpty) {
          updates['yearsExperience'] = int.parse(
            _yearsExperienceController.text.trim(),
          );
        }
        updates['languages'] = _selectedLanguages;
        updates['specialties'] = _selectedSpecialties;
      }

      final success = await _userService.updateUserProfile(
        currentUser.uid,
        updates,
      );

      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✅ Profile updated successfully!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
          Navigator.pop(context, true);
        }
      } else {
        _showError('Failed to update profile');
      }
    } catch (e) {
      _showError('Error: $e');
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isGuide = widget.currentUser?.userType == 'Guide';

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
          'Edit Profile',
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
            // Avatar Section
            _buildAvatarSection(),
            const SizedBox(height: 30),

            // Basic Info
            _buildSectionTitle('Basic Information'),
            const SizedBox(height: 15),
            _buildTextField(
              'First Name',
              _firstNameController,
              Icons.person_outline,
            ),
            const SizedBox(height: 15),
            _buildTextField(
              'Last Name',
              _lastNameController,
              Icons.person_outline,
            ),
            const SizedBox(height: 15),
            _buildTextField('Country', _countryController, Icons.public),
            const SizedBox(height: 15),
            _buildTextField(
              'Bio',
              _bioController,
              Icons.description_outlined,
              minLines: 3,
              maxLines: 5,
            ),

            // Guide-specific fields
            if (isGuide) ...[
              const SizedBox(height: 30),
              _buildSectionTitle('Guide Information'),
              const SizedBox(height: 15),
              _buildTextField(
                'Price per Day (\$)',
                _pricePerDayController,
                Icons.attach_money,
              ),
              const SizedBox(height: 15),
              _buildTextField(
                'Years of Experience',
                _yearsExperienceController,
                Icons.school_outlined,
              ),
              const SizedBox(height: 15),
              _buildLanguagesSection(),
              const SizedBox(height: 15),
              _buildSpecialtiesSection(),
            ],

            const SizedBox(height: 30),

            // Avatar URL Input (optional)
            _buildSectionTitle('Avatar URL (Optional)'),
            const SizedBox(height: 15),
            _buildTextField(
              'Avatar URL',
              _avatarUrlController,
              Icons.image_outlined,
            ),

            const SizedBox(height: 30),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryTeal,
                  disabledBackgroundColor: Colors.grey[300],
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child:
                    _isSaving
                        ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                        : const Text(
                          'SAVE CHANGES',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    String avatarUrl = _avatarUrlController.text.trim();
    if (avatarUrl.isEmpty) {
      avatarUrl = widget.currentUser?.avatar ?? '';
    }

    return Column(
      children: [
        Center(
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryTeal.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child:
                avatarUrl.isNotEmpty
                    ? ClipOval(
                      child: Image.network(
                        avatarUrl,
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 120,
                            height: 120,
                            color: Colors.grey[300],
                            child: const Icon(Icons.person_outline),
                          );
                        },
                      ),
                    )
                    : Container(
                      width: 120,
                      height: 120,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryTeal,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
          ),
        ),
        const SizedBox(height: 15),
        Text(
          widget.currentUser?.fullName ?? 'User',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textBlack,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          widget.currentUser?.email ?? '',
          style: const TextStyle(fontSize: 12, color: AppColors.textGray),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.textBlack,
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    int minLines = 1,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.textGray.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primaryTeal, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildLanguagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Languages',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.textBlack,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              _availableLanguages.map((language) {
                final isSelected = _selectedLanguages.contains(language);
                return FilterChip(
                  label: Text(language),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedLanguages.add(language);
                      } else {
                        _selectedLanguages.remove(language);
                      }
                    });
                  },
                  selectedColor: AppColors.primaryTeal,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textBlack,
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }

  Widget _buildSpecialtiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Specialties',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.textBlack,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              _availableSpecialties.map((specialty) {
                final isSelected = _selectedSpecialties.contains(specialty);
                return FilterChip(
                  label: Text(specialty),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedSpecialties.add(specialty);
                      } else {
                        _selectedSpecialties.remove(specialty);
                      }
                    });
                  },
                  selectedColor: AppColors.primaryTeal,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textBlack,
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }
}
