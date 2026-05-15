import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WalletScreen extends StatefulWidget {
  final String name;
  const WalletScreen({super.key, this.name = ''});
  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  String _displayName = '';

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    // Use passed name first if available
    if (widget.name.isNotEmpty && widget.name != 'User') {
      setState(() => _displayName = widget.name);
      return;
    }
    // Otherwise fetch from Firestore
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return;
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (doc.exists && mounted) {
        setState(() => _displayName = doc.data()?['firstName'] ?? doc.data()?['fullName'] ?? '');
      }
    } catch (e) {
      // fail silently
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final surface = Theme.of(context).colorScheme.surface;
    final borderColor = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF);
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final name = _displayName;
    final initials = name.isNotEmpty
        ? name.trim().split(' ').map((e) => e.isNotEmpty ? e[0].toUpperCase() : '').take(2).join()
        : 'U';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Good morning,', style: TextStyle(fontSize: 14, color: muted)),
                  name.isEmpty
                      ? Container(width: 120, height: 22, decoration: BoxDecoration(color: isDark ? const Color(0xFF1F2937) : const Color(0xFFE5E7EB), borderRadius: BorderRadius.circular(4)))
                      : Text(name.split(' ').first, style: Theme.of(context).textTheme.titleLarge),
                ]),
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDark ? const Color(0xFF14532D) : const Color(0xFFDCFCE7),
                    border: Border.all(color: isDark ? const Color(0xFF166534) : const Color(0xFFBBF7D0)),
                  ),
                  child: Center(child: Text(initials, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: primary))),
                ),
              ]),
              const SizedBox(height: 22),
              Container(
                width: double.infinity, padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: borderColor)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Available balance', style: TextStyle(fontSize: 13, color: muted)),
                  const SizedBox(height: 6),
                  Text('₦248,500.00', style: Theme.of(context).textTheme.displayMedium),
                  const SizedBox(height: 8),
                  Row(children: [Icon(Icons.shield_outlined, size: 13, color: primary), const SizedBox(width: 4), Text('Voice-secured account', style: TextStyle(fontSize: 12, color: primary))]),
                ]),
              ),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(child: _QuickAction(icon: Icons.arrow_downward_rounded, label: 'Receive', isDark: isDark, primary: primary, surface: surface, border: borderColor)),
                const SizedBox(width: 12),
                Expanded(child: _QuickAction(icon: Icons.history_rounded, label: 'History', isDark: isDark, primary: primary, surface: surface, border: borderColor)),
              ]),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/transfer'),
                child: Container(
                  width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(14)),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.arrow_forward_rounded, size: 18, color: Theme.of(context).colorScheme.onPrimary),
                    const SizedBox(width: 8),
                    Text('Send money', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Theme.of(context).colorScheme.onPrimary)),
                  ]),
                ),
              ),
              const SizedBox(height: 22),
              Text('Recent transactions', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: muted)),
              const SizedBox(height: 10),
              _TxItem(name: 'Amaka Obi',     date: 'Today, 9:14am',     amount: '+₦15,000',  isCredit: true,  isDark: isDark, onSurface: onSurface, muted: muted),
              _TxItem(name: 'Chidi Nwosu',   date: 'Yesterday, 3:02pm', amount: '-₦50,000',  isCredit: false, isDark: isDark, onSurface: onSurface, muted: muted),
              _TxItem(name: 'Salary — GTCo', date: 'May 9, 8:00am',     amount: '+₦180,000', isCredit: true,  isDark: isDark, onSurface: onSurface, muted: muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon; final String label; final bool isDark;
  final Color primary, surface, border;
  const _QuickAction({required this.icon, required this.label, required this.isDark, required this.primary, required this.surface, required this.border});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: border)),
    child: Row(children: [
      Container(width: 32, height: 32, decoration: BoxDecoration(color: isDark ? const Color(0x1A4ADE80) : const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(8)), child: Icon(icon, size: 16, color: primary)),
      const SizedBox(width: 10),
      Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.onSurface)),
    ]),
  );
}

class _TxItem extends StatelessWidget {
  final String name, date, amount; final bool isCredit, isDark;
  final Color onSurface, muted;
  const _TxItem({required this.name, required this.date, required this.amount, required this.isCredit, required this.isDark, required this.onSurface, required this.muted});

  @override
  Widget build(BuildContext context) {
    final credit = isDark ? const Color(0xFF4ADE80) : const Color(0xFF16A34A);
    final debit  = isDark ? const Color(0xFFF87171) : const Color(0xFFEF4444);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: isDark ? const Color(0xFF111111) : const Color(0xFFF3F4F6), width: 0.5))),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Row(children: [
          Container(width: 8, height: 8, margin: const EdgeInsets.only(right: 12), decoration: BoxDecoration(shape: BoxShape.circle, color: isCredit ? credit : debit)),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: onSurface)),
            const SizedBox(height: 2),
            Text(date, style: TextStyle(fontSize: 12, color: muted)),
          ]),
        ]),
        Text(amount, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isCredit ? credit : debit)),
      ]),
    );
  }
}