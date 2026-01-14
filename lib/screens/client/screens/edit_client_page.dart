import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

const Gradient sendmePrimaryGradient = LinearGradient(
  colors: [Color(0xFF1E88E5), Color(0xFF43A047)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

class EditClientProfilePage extends StatefulWidget {
  const EditClientProfilePage({super.key});

  @override
  State<EditClientProfilePage> createState() => _EditClientProfilePageState();
}

class _EditClientProfilePageState extends State<EditClientProfilePage> {
  final TextEditingController nameController = TextEditingController(
    text: 'clemson ade',
  );
  final TextEditingController phoneController = TextEditingController(
    text: '+234 801 234 5678',
  );
  final TextEditingController emailController = TextEditingController(
    text: 'clemson@email.com',
  );
  final TextEditingController locationController = TextEditingController(
    text: 'ikeja, lagos',
  );

  bool allowNegotiation = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SendmeColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'edit profile',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // profile image
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 46,
                    backgroundImage: AssetImage('lib/assets/tjayy.png'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'change photo',
                      style: TextStyle(color: SendmeColors.accent),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            _label('full name'),
            _input(controller: nameController, icon: Icons.person),

            const SizedBox(height: 18),

            _label('phone number'),
            _input(
              controller: phoneController,
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 18),

            _label('email'),
            _input(
              controller: emailController,
              icon: Icons.email,
              enabled: false,
            ),

            const SizedBox(height: 18),

            _label('default location'),
            _input(
              controller: locationController,
              icon: Icons.location_on_outlined,
            ),

            const SizedBox(height: 24),

            // negotiation toggle
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: SendmeColors.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: SwitchListTile(
                value: allowNegotiation,
                onChanged: (value) {
                  setState(() {
                    allowNegotiation = value;
                  });
                },
                activeThumbColor: SendmeColors.primary,
                title: const Text(
                  'allow price negotiation',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('taskers can negotiate your budget'),
              ),
            ),

            const SizedBox(height: 40),

            // save button
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 56,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: sendmePrimaryGradient,
                ),
                child: const Text(
                  'save changes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // helpers
  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          color: SendmeColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      enabled: enabled,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: SendmeColors.primary),
        filled: true,
        fillColor: SendmeColors.card,
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
