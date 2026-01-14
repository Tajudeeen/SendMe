// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/map_placeholder.dart';
import 'package:send_me/screens/tasker/widget/bottom_action.dart';

class CreateTaskPage extends StatefulWidget {
  const CreateTaskPage({super.key});

  @override
  State<CreateTaskPage> createState() => _CreateTaskPageState();
}

class _CreateTaskPageState extends State<CreateTaskPage> {
  String taskType = 'onsite';
  String category = 'House Cleaning';
  String urgency = 'Normal';
  bool allowNegotiation = true;

  GoogleMapController? _mapController;

  static const LatLng _defaultLatLng = LatLng(6.5244, 3.3792);
  LatLng _selectedLatLng = _defaultLatLng;

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: SendmeColors.bg,
      ),

      // sticky CTA
      bottomNavigationBar: bottomAction(context),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 120),
        child: Column(
          children: [
            _section(
              title: 'basic details',
              child: Column(
                children: [
                  _input(
                    hint: 'errand title (e.g. clean my apartment)',
                    icon: Icons.title,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: category,
                    items: const [
                      DropdownMenuItem(
                        value: 'House Cleaning',
                        child: Text('House Cleaning'),
                      ),
                      DropdownMenuItem(
                        value: 'Plumbing',
                        child: Text('Plumbing'),
                      ),
                      DropdownMenuItem(value: 'Typing', child: Text('Typing')),
                      DropdownMenuItem(
                        value: 'Electrician',
                        child: Text('Electrician'),
                      ),
                      DropdownMenuItem(
                        value: 'Delivery',
                        child: Text('Delivery'),
                      ),
                      DropdownMenuItem(value: 'Other', child: Text('Other')),
                    ],
                    onChanged: (value) => setState(() => category = value!),
                    decoration: _inputDecoration(
                      hint: 'select category',
                      icon: Icons.category,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _section(
              title: 'task settings',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _subLabel('task type'),
                  Row(
                    children: [
                      _typeChip(
                        label: 'onsite',
                        selected: taskType == 'onsite',
                        onTap: () => setState(() => taskType = 'onsite'),
                      ),
                      const SizedBox(width: 12),
                      _typeChip(
                        label: 'remote',
                        selected: taskType == 'remote',
                        onTap: () => setState(() => taskType = 'remote'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    value: urgency,
                    items: const [
                      DropdownMenuItem(value: 'Normal', child: Text('Normal')),
                      DropdownMenuItem(value: 'Urgent', child: Text('Urgent')),
                    ],
                    onChanged: (value) => setState(() => urgency = value!),
                    decoration: _inputDecoration(
                      hint: 'urgency',
                      icon: Icons.timer,
                    ),
                  ),

                  const SizedBox(height: 20),

                  _input(
                    hint: 'estimated duration (e.g. 2 hours)',
                    icon: Icons.schedule,
                  ),
                ],
              ),
            ),

            if (taskType == 'onsite') ...[
              const SizedBox(height: 24),
              _section(title: 'location', child: _mapPicker()),
            ],

            const SizedBox(height: 24),

            _section(
              title: 'budget',
              child: Column(
                children: [
                  _input(
                    hint: '₦ amount',
                    icon: Icons.payments_outlined,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  _subLabel('allow negotiation?'),
                  Row(
                    children: [
                      _typeChip(
                        label: 'yes',
                        selected: allowNegotiation,
                        onTap: () => setState(() => allowNegotiation = true),
                      ),
                      const SizedBox(width: 12),
                      _typeChip(
                        label: 'no',
                        selected: !allowNegotiation,
                        onTap: () => setState(() => allowNegotiation = false),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _section(
              title: 'description',
              child: TextField(
                maxLines: 5,
                decoration: _inputDecoration(
                  hint: 'describe the errand clearly...',
                  icon: Icons.notes,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────── helpers ─────────────────

  Widget _section({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: SendmeColors.primary,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _subLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: SendmeColors.textMuted,
        ),
      ),
    );
  }

  Widget _input({
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      keyboardType: keyboardType,
      decoration: _inputDecoration(hint: hint, icon: icon),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: SendmeColors.primary.withOpacity(0.7)),
      filled: true,
      fillColor: SendmeColors.bg,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: SendmeColors.accent.withOpacity(0.6)),
      ),
    );
  }

  Widget _typeChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: selected ? SendmeColors.sendmeGradient : null,
          color: selected ? null : SendmeColors.bg,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _mapPicker() {
    return MapPlaceholder(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: SendmeColors.primary.withOpacity(0.15)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: GoogleMap(
          initialCameraPosition: const CameraPosition(
            target: _defaultLatLng,
            zoom: 14,
          ),
          onMapCreated: (controller) => _mapController = controller,
          onTap: (latLng) => setState(() => _selectedLatLng = latLng),
          markers: {
            Marker(
              markerId: const MarkerId('selected-location'),
              position: _selectedLatLng,
            ),
          },
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
        ),
      ),
    );
  }
}
