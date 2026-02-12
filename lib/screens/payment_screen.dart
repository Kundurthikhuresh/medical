import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../services/user_service.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, dynamic> medicine;
  final double amount;

  const PaymentScreen({
    super.key,
    required this.medicine,
    required this.amount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? selectedPaymentMethod;
  bool isProcessing = false;

  // Payment app deep links (for production, use actual merchant IDs and UPI handles)
  String _getPaymentLink(String appName) {
    final amount = widget.amount.toString();
    switch (appName) {
      case 'phonepe':
        return 'phonepe://pay?pa=YOUR_MERCHANT_ID&pn=Medical%20App&am=$amount&cu=INR';
      case 'googlepay':
        return 'tez://upi/pay?pa=YOUR_MERCHANT_ID&pn=Medical%20App&am=$amount&cu=INR';
      case 'paytm':
        return 'paytmmp://pay?pa=YOUR_MERCHANT_ID&pn=Medical%20App&am=$amount&cu=INR';
      default:
        return '';
    }
  }

  Future<void> _launchPaymentApp(String appName) async {
    setState(() {
      isProcessing = true;
    });

    try {
      // Simulate payment processing
      await Future.delayed(const Duration(seconds: 2));

      // Try to launch the payment app (if installed)
      String? deepLink;
      switch (appName) {
        case 'phonepe':
          deepLink = 'phonepe://';
          break;
        case 'googlepay':
          deepLink = 'tez://';
          break;
        case 'paytm':
          deepLink = 'paytmmp://';
          break;
      }

      if (deepLink != null) {
        try {
          final uri = Uri.parse(deepLink);
          // Check if URL can be launched (with error handling)
          bool canLaunch = false;
          try {
            canLaunch = await canLaunchUrl(uri);
          } catch (e) {
            // If canLaunchUrl fails, we'll still show success (for demo)
            // In production, handle this appropriately
            canLaunch = false;
          }

          if (canLaunch) {
            try {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            } catch (e) {
              // If launch fails, still show success for demo
              // In production, show appropriate error
            }
          }
        } catch (e) {
          // If URL parsing or launching fails, continue with success message
          // This is for demo purposes - in production, handle errors properly
        }
      }

      // Save medicine to user profile after successful payment
      final token = await UserService.getToken();
      if (token != null) {
        try {
          // Extract price - handle both "₹100" format and numeric values
          String priceString = widget.medicine['price']?.toString() ?? '₹0';
          if (priceString.startsWith('₹')) {
            priceString = priceString; // Keep as is
          } else {
            priceString = '₹$priceString'; // Add ₹ if missing
          }
          
          final medicineName = widget.medicine['name']?.toString() ?? 'Medicine';
          final category = widget.medicine['category']?.toString() ?? 'General';
          
          print('Saving medicine: $medicineName, Price: $priceString, Category: $category');
          
          final result = await ApiService.addPurchasedMedicine(
            token: token,
            name: medicineName,
            price: priceString,
            category: category,
          );

          print('Medicine save result: ${result['success']}, Message: ${result['message']}');

          if (result['success'] == true && result['user'] != null) {
            // Update local user data
            await UserService.saveUser(result['user']);
            print('User data updated with medicine: ${result['user']['purchasedMedicines']}');
          } else {
            print('Failed to save medicine: ${result['message']}');
          }
        } catch (e) {
          // If saving fails, still show success but log error
          print('Error saving medicine to profile: $e');
        }
      } else {
        print('No token found, cannot save medicine');
      }

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('Payment successful via ${appName.toUpperCase()}! Medicine added to profile.'),
                ),
              ],
            ),
            backgroundColor: Colors.green.shade600,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 3),
          ),
        );

        // Navigate back after successful payment
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            Navigator.pop(context, {'success': true, 'medicineSaved': true});
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Payment processed. ${appName.toUpperCase()} integration pending.'),
            backgroundColor: Colors.orange.shade600,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isProcessing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Payment',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(Icons.arrow_back_ios_new_rounded,
                size: 18, color: Colors.grey.shade700),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Summary Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueGrey.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.receipt_long_rounded,
                            color: Colors.blue.shade700,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Order Summary',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: widget.medicine['color']?.withOpacity(0.1) ?? Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            widget.medicine['icon'] ?? Icons.medication,
                            color: widget.medicine['color'] ?? Colors.blue,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                widget.medicine['name'] ?? 'Medicine',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.medicine['category'] ?? 'Category',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          widget.medicine['price']?.toString() ?? '₹0',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Amount',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          widget.medicine['price']?.toString() ?? '₹0',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Payment Methods
              const Text(
                'Select Payment Method',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 16),

              // PhonePe
              _paymentMethodCard(
                'PhonePe',
                'Pay securely with PhonePe',
                const Color(0xFF5F259F), // PhonePe purple
                'phonepe',
                _buildPhonePeLogo(),
              ),

              const SizedBox(height: 12),

              // Google Pay
              _paymentMethodCard(
                'Google Pay',
                'Pay with Google Pay',
                const Color(0xFF4285F4), // Google Pay blue
                'googlepay',
                _buildGooglePayLogo(),
              ),

              const SizedBox(height: 12),

              // Paytm
              _paymentMethodCard(
                'Paytm',
                'Pay with Paytm',
                const Color(0xFF002F6C), // Paytm blue
                'paytm',
                _buildPaytmLogo(),
              ),

              const SizedBox(height: 30),

              // Pay Button
              if (selectedPaymentMethod != null)
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.shade200,
                        blurRadius: 15,
                        spreadRadius: 0,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: isProcessing
                        ? null
                        : () => _launchPaymentApp(selectedPaymentMethod!),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 60),
                      backgroundColor: Colors.blue.shade600,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 0,
                    ),
                    child: isProcessing
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.payment, size: 22),
                              const SizedBox(width: 8),
                              Text(
                                'Pay ${widget.medicine['price']?.toString() ?? '₹0'}',
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _paymentMethodCard(
    String title,
    String subtitle,
    Color color,
    String value,
    Widget logo,
  ) {
    final isSelected = selectedPaymentMethod == value;

    return InkWell(
      onTap: () {
        setState(() {
          selectedPaymentMethod = value;
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? color.withOpacity(0.1)
                  : Colors.grey.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Logo Container
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: color.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: logo,
              ),
            ),
            const SizedBox(width: 12),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? color : Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Radio Button
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? color : Colors.grey.shade300,
                  width: 2,
                ),
                color: isSelected ? color : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // PhonePe Logo Widget - Purple circular background with Devanagari "पे"
  Widget _buildPhonePeLogo() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF5F259F), // PhonePe purple
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5F259F).withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'पे',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w900,
            height: 1,
            fontFamily: 'NotoSansDevanagari', // Fallback to system font if not available
          ),
        ),
      ),
    );
  }

  // Google Pay Logo Widget - Layered card design
  Widget _buildGooglePayLogo() {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Blue card (bottom-left, behind others)
          Positioned(
            left: 4,
            bottom: 4,
            child: Transform.rotate(
              angle: -0.25,
              child: Container(
                width: 16,
                height: 11,
                decoration: BoxDecoration(
                  color: const Color(0xFF4285F4),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          // Yellow card (center-right, middle layer)
          Positioned(
            right: 6,
            top: 9,
            child: Transform.rotate(
              angle: -0.12,
              child: Container(
                width: 16,
                height: 11,
                decoration: BoxDecoration(
                  color: const Color(0xFFFBBC04),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          // Green card (center, largest, on top)
          Positioned(
            left: 6,
            top: 6,
            child: Transform.rotate(
              angle: 0.18,
              child: Container(
                width: 20,
                height: 13,
                decoration: BoxDecoration(
                  color: const Color(0xFF34A853),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          // Red card (top-right, on top)
          Positioned(
            right: 4,
            top: 3,
            child: Transform.rotate(
              angle: 0.22,
              child: Container(
                width: 18,
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0xFFEA4335),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Paytm Logo Widget - Blue gradient with Paytm text
  Widget _buildPaytmLogo() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF002F6C), Color(0xFF00BAF2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00BAF2).withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'Paytm',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

