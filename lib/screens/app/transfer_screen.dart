import 'package:flutter/material.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});
  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _recipientController = TextEditingController();
  final _accountController   = TextEditingController();
  final _amountController    = TextEditingController();

  @override
  void dispose() { _recipientController.dispose(); _accountController.dispose(); _amountController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final surface = Theme.of(context).colorScheme.surface;
    final borderColor = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF);
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Row(children: [Icon(Icons.arrow_back_rounded, size: 20, color: muted), const SizedBox(width: 8), Text('Send money', style: TextStyle(fontSize: 14, color: muted))]),
            ),
            const SizedBox(height: 22),
            Text('New transfer', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 6),
            Text('Fill in the details below', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 28),
            _FieldLabel('Recipient', muted),
            _StyledField(controller: _recipientController, hint: 'Enter name or account', surface: surface, border: borderColor, onSurface: onSurface, muted: muted, suffix: Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: muted)),
            _FieldLabel('Account number', muted),
            _StyledField(controller: _accountController, hint: '10-digit account number', surface: surface, border: borderColor, onSurface: onSurface, muted: muted, keyboardType: TextInputType.number),
            _FieldLabel('Amount', muted),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              margin: const EdgeInsets.only(bottom: 22),
              decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: borderColor)),
              child: Row(children: [
                Text('₦', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: muted)),
                const SizedBox(width: 8),
                Expanded(child: TextField(
                  controller: _amountController, keyboardType: TextInputType.number,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: onSurface),
                  decoration: InputDecoration(hintText: '0', hintStyle: TextStyle(color: muted), border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none, filled: false, contentPadding: EdgeInsets.zero),
                )),
              ]),
            ),
            Container(
              padding: const EdgeInsets.all(14),
              margin: const EdgeInsets.only(bottom: 28),
              decoration: BoxDecoration(
                color: isDark ? const Color(0x0D4ADE80) : const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? const Color(0x264ADE80) : const Color(0xFFBBF7D0)),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.shield_outlined, size: 17, color: primary),
                const SizedBox(width: 10),
                Expanded(child: RichText(text: TextSpan(children: [
                  TextSpan(text: 'VoiceGate active. ', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: primary)),
                  TextSpan(text: 'Your voice will be verified by AI before Squad processes this transfer.', style: TextStyle(fontSize: 13, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF374151))),
                ]))),
              ]),
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/voice-auth'),
              child: Container(
                width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(14)),
                alignment: Alignment.center,
                child: Text('Authorize with voice →', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Theme.of(context).colorScheme.onPrimary)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text; final Color color;
  const _FieldLabel(this.text, this.color);
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 7), child: Text(text, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: color)));
}

class _StyledField extends StatelessWidget {
  final TextEditingController controller; final String hint;
  final Color surface, border, onSurface, muted; final Widget? suffix;
  final TextInputType keyboardType;
  const _StyledField({required this.controller, required this.hint, required this.surface, required this.border, required this.onSurface, required this.muted, this.suffix, this.keyboardType = TextInputType.text});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: border)),
    child: Row(children: [
      Expanded(child: TextField(
        controller: controller, keyboardType: keyboardType,
        style: TextStyle(fontSize: 15, color: onSurface),
        decoration: InputDecoration(hintText: hint, hintStyle: TextStyle(color: muted), border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none, filled: false, contentPadding: EdgeInsets.zero, isDense: true),
      )),
      if (suffix != null) suffix!,
    ]),
  );
}
