import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const AccountGuardianApp());

const primary = Color(0xFF0B2C4A);
const accent = Color(0xFF0E7C7B);
const grey = Color(0xFF52606D);
const red = Color(0xFFB3261E);
const lightBlue = Color(0xFFE8EFF5);

ButtonStyle mainButtonStyle() => FilledButton.styleFrom(
  backgroundColor: primary,
  padding: const EdgeInsets.symmetric(vertical: 18),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
);

class AccountGuardianApp extends StatefulWidget {
  const AccountGuardianApp({super.key});
  @override
  State<AccountGuardianApp> createState() => _AccountGuardianAppState();
}

class _AccountGuardianAppState extends State<AccountGuardianApp> {
  late final Future<SharedPreferences> prefsFuture;

  @override
  void initState() {
    super.initState();
    prefsFuture = SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Account Guardian',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        scaffoldBackgroundColor: const Color(0xFFF2F5F8),
      ),
      home: FutureBuilder<SharedPreferences>(
        future: prefsFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          final prefs = snapshot.data!;
          final mode = prefs.getString('mode');
          final bank = prefs.getString('bank');
          final last4 = prefs.getString('last4');
          final bankPhone = prefs.getString('bankPhone');
          if (mode != null &&
              bank != null &&
              last4 != null &&
              bankPhone != null) {
            return DashboardScreen(
              mode: mode,
              bank: bank,
              last4: last4,
              bankPhone: bankPhone,
            );
          }
          return const WelcomeScreen();
        },
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Center(
                child: Container(
                  width: 104,
                  height: 104,
                  decoration: const BoxDecoration(
                    color: primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield,
                    size: 56,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Account Guardian',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Know instantly when money moves.\nYou stay in full control.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, height: 1.4, color: grey),
              ),
              const SizedBox(height: 32),
              const _FeatureRow(
                Icons.sms_outlined,
                'Bank SMS alerts',
                'Guardian watches for bank transaction messages.',
              ),
              const SizedBox(height: 16),
              const _FeatureRow(
                Icons.help_outline,
                'Was this you?',
                'Confirm every transaction, or raise the alarm fast.',
              ),
              const SizedBox(height: 16),
              const _FeatureRow(
                Icons.lock_outline,
                'Private by design',
                'Your alerts stay on your phone. No bank PIN needed.',
              ),
              const SizedBox(height: 36),
              FilledButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ModeScreen()),
                ),
                style: mainButtonStyle(),
                child: const Text(
                  'Get Started',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Guardian alerts you. Your bank controls your account.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: accent),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.35,
                    color: grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ModeScreen extends StatefulWidget {
  const ModeScreen({super.key});
  @override
  State<ModeScreen> createState() => _ModeScreenState();
}

class _ModeScreenState extends State<ModeScreen> {
  String? selectedMode;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Step 1 of 3'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Who are we protecting?',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Choose one. You can change this later in Settings.',
                style: TextStyle(fontSize: 16, height: 1.4, color: grey),
              ),
              const SizedBox(height: 28),
              _ModeCard(
                Icons.person,
                'Personal',
                'My own bank account',
                selectedMode,
                (v) => setState(() => selectedMode = v),
              ),
              const SizedBox(height: 16),
              _ModeCard(
                Icons.storefront,
                'Business',
                'Shop, company, or SACCO money',
                selectedMode,
                (v) => setState(() => selectedMode = v),
              ),
              const SizedBox(height: 16),
              _ModeCard(
                Icons.family_restroom,
                'Family',
                'Protect a parent or loved one',
                selectedMode,
                (v) => setState(() => selectedMode = v),
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: selectedMode == null
                    ? null
                    : () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BankScreen(mode: selectedMode!),
                        ),
                      ),
                style: mainButtonStyle(),
                child: const Text(
                  'Continue',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard(
    this.icon,
    this.title,
    this.subtitle,
    this.selectedMode,
    this.onSelect,
  );
  final IconData icon;
  final String title;
  final String subtitle;
  final String? selectedMode;
  final ValueChanged<String> onSelect;
  @override
  Widget build(BuildContext context) {
    final selected = selectedMode == title;
    return InkWell(
      onTap: () => onSelect(title),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: selected ? lightBlue : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 38, color: primary),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 15, color: grey),
                  ),
                ],
              ),
            ),
            Icon(
              selected ? Icons.check_circle : Icons.circle_outlined,
              color: accent,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}

class BankScreen extends StatefulWidget {
  const BankScreen({super.key, required this.mode});
  final String mode;
  @override
  State<BankScreen> createState() => _BankScreenState();
}

class _BankScreenState extends State<BankScreen> {
  final formKey = GlobalKey<FormState>();
  final customBankController = TextEditingController();
  final last4Controller = TextEditingController();
  final phoneController = TextEditingController(text: '0800 250 250');

  static const bankDirectory = <String, String>{
    'Stanbic Bank': '0800 250 250',
    'Centenary Bank': '0800 200555',
    'Equity Bank': '0800 232 700',
    'dfcu Bank': '0800 222 000',
    'Other Bank': '',
  };

  String selectedBank = 'Stanbic Bank';

  @override
  void dispose() {
    customBankController.dispose();
    last4Controller.dispose();
    phoneController.dispose();
    super.dispose();
  }

  String get finalBankName => selectedBank == 'Other Bank'
      ? customBankController.text.trim()
      : selectedBank;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Step 2 of 3'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.account_balance, size: 54, color: primary),
                const SizedBox(height: 20),
                const Text(
                  'Add your bank',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${widget.mode} mode. Select your bank, emergency number fills automatically.',
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.4,
                    color: grey,
                  ),
                ),
                const SizedBox(height: 28),
                DropdownButtonFormField<String>(
                  value: selectedBank,
                  decoration: InputDecoration(
                    labelText: 'Select your bank',
                    prefixIcon: const Icon(Icons.account_balance_outlined),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  items: bankDirectory.keys
                      .map(
                        (bank) =>
                            DropdownMenuItem(value: bank, child: Text(bank)),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      selectedBank = value;
                      phoneController.text = bankDirectory[value] ?? '';
                    });
                  },
                ),
                if (selectedBank == 'Other Bank') ...[
                  const SizedBox(height: 18),
                  TextFormField(
                    controller: customBankController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      labelText: 'Bank name',
                      hintText: 'Type your bank name',
                      prefixIcon: const Icon(Icons.edit_outlined),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    validator: (v) =>
                        selectedBank == 'Other Bank' &&
                            (v == null || v.trim().length < 2)
                        ? 'Enter your bank name'
                        : null,
                  ),
                ],
                const SizedBox(height: 18),
                TextFormField(
                  controller: last4Controller,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: InputDecoration(
                    labelText: 'Last 4 digits of account',
                    hintText: 'Example: 4821',
                    prefixIcon: const Icon(Icons.numbers),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.length != 4)
                      return 'Enter exactly 4 digits';
                    if (int.tryParse(v) == null) return 'Digits only';
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Bank emergency phone number',
                    helperText:
                        'Auto-filled. Check it matches your bank card or official website.',
                    prefixIcon: const Icon(Icons.phone_in_talk_outlined),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  validator: (v) => v == null || v.trim().length < 7
                      ? 'Enter the bank emergency number'
                      : null,
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: lightBlue,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.lock, color: primary),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Never enter your full account number, PIN, password, or OTP. Guardian will never ask for them.',
                          style: TextStyle(height: 1.35),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PermissionScreen(
                          mode: widget.mode,
                          bank: finalBankName,
                          last4: last4Controller.text,
                          bankPhone: phoneController.text.trim(),
                        ),
                      ),
                    );
                  },
                  style: mainButtonStyle(),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({
    super.key,
    required this.mode,
    required this.bank,
    required this.last4,
    required this.bankPhone,
  });
  final String mode;
  final String bank;
  final String last4;
  final String bankPhone;

  Future<void> saveAndContinue(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('mode', mode);
    await prefs.setString('bank', bank);
    await prefs.setString('last4', last4);
    await prefs.setString('bankPhone', bankPhone);
    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardScreen(
          mode: mode,
          bank: bank,
          last4: last4,
          bankPhone: bankPhone,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Step 3 of 3'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.sms, size: 64, color: primary),
              const SizedBox(height: 20),
              const Text(
                'Allow SMS alerts',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Guardian needs SMS permission to detect $bank transaction messages for account ****$last4.',
                style: const TextStyle(fontSize: 16, height: 1.45, color: grey),
              ),
              const SizedBox(height: 24),
              const _FeatureRow(
                Icons.visibility_off_outlined,
                'We ignore personal SMS',
                'Only bank transaction messages are checked.',
              ),
              const SizedBox(height: 16),
              const _FeatureRow(
                Icons.phone_android,
                'Stays on your phone',
                'Alerts are not uploaded to a server.',
              ),
              const SizedBox(height: 16),
              const _FeatureRow(
                Icons.notifications_active_outlined,
                'Instant warning',
                'You confirm: Was this you?',
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => saveAndContinue(context),
                style: mainButtonStyle(),
                child: const Text(
                  'Allow and Protect Me',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Without SMS permission, Guardian cannot protect you.',
                    ),
                  ),
                ),
                child: const Text('Not now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AlertRecord {
  const AlertRecord(this.title, this.detail, this.confirmed, this.time);
  final String title;
  final String detail;
  final bool confirmed;
  final String time;

  Map<String, dynamic> toJson() => {
    'title': title,
    'detail': detail,
    'confirmed': confirmed,
    'time': time,
  };

  factory AlertRecord.fromJson(Map<String, dynamic> json) => AlertRecord(
    json['title'] as String,
    json['detail'] as String,
    json['confirmed'] as bool,
    json['time'] as String,
  );
}

class ParsedSms {
  const ParsedSms(this.amount, this.direction, this.isBankAlert);
  final String amount;
  final String direction;
  final bool isBankAlert;
}

ParsedSms parseSms(String text) {
  final lower = text.toLowerCase();
  final amountMatch = RegExp(
    r'(ugx|ush|shs)\s*([0-9][0-9,]*(\.[0-9]+)?)',
    caseSensitive: false,
  ).firstMatch(text);
  final amount = amountMatch == null
      ? 'Unknown amount'
      : 'UGX ${amountMatch.group(2)}';
  const outWords = [
    'sent',
    'debited',
    'debit',
    'withdrawn',
    'withdrawal',
    'paid',
    'payment',
    'transferred',
  ];
  const inWords = ['received', 'credited', 'credit', 'deposited', 'deposit'];
  var direction = 'Money movement';
  if (outWords.any(lower.contains)) direction = 'Money OUT';
  if (inWords.any(lower.contains)) direction = 'Money IN';
  final isBankAlert = amountMatch != null && direction != 'Money movement';
  return ParsedSms(amount, direction, isBankAlert);
}

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({
    super.key,
    required this.bank,
    required this.last4,
    required this.bankPhone,
    required this.alertDetail,
  });
  final String bank;
  final String last4;
  final String bankPhone;
  final String alertDetail;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: red,
        foregroundColor: Colors.white,
        title: const Text('Emergency Help'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.warning_amber, size: 72, color: red),
              const SizedBox(height: 16),
              const Text(
                'Act now. Do not wait.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                alertDetail,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, height: 1.4, color: grey),
              ),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Text(
                      'Call $bank now',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      bankPhone,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: red,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Account ending ****$last4',
                      style: const TextStyle(color: grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const _FeatureRow(
                Icons.record_voice_over_outlined,
                'Say this to the bank',
                '"I did not authorize this transaction. Freeze my account and card now, and open a fraud case."',
              ),
              const SizedBox(height: 16),
              const _FeatureRow(
                Icons.lock_outline,
                'Never share secrets',
                'Do not share OTP, PIN, or password with anyone, even if they claim to be the bank.',
              ),
              const SizedBox(height: 16),
              const _FeatureRow(
                Icons.camera_alt_outlined,
                'Keep evidence',
                'Screenshot the bank SMS and this alert. Note the time.',
              ),
              const SizedBox(height: 16),
              const _FeatureRow(
                Icons.account_balance_outlined,
                'Go to the branch',
                'If the phone is not answered, go to the nearest branch with your ID immediately.',
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('On a real phone, this will call $bankPhone'),
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: red,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Call Bank Now',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Back to Dashboard'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.mode,
    required this.bank,
    required this.last4,
    required this.bankPhone,
  });
  final String mode;
  final String bank;
  final String last4;
  final String bankPhone;
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<AlertRecord> history = [];

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  Future<void> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('history') ?? [];
    if (!mounted) return;
    setState(() {
      history.clear();
      history.addAll(
        saved.map(
          (item) =>
              AlertRecord.fromJson(jsonDecode(item) as Map<String, dynamic>),
        ),
      );
    });
  }

  Future<void> saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'history',
      history.map((r) => jsonEncode(r.toJson())).toList(),
    );
  }

  String nowTime() {
    final n = DateTime.now();
    return '${n.hour.toString().padLeft(2, '0')}:${n.minute.toString().padLeft(2, '0')}';
  }

  void addRecord(bool confirmed, String detail) {
    setState(() {
      history.insert(
        0,
        AlertRecord(
          confirmed ? 'Confirmed by you' : 'NOT ME - alarm raised',
          detail,
          confirmed,
          nowTime(),
        ),
      );
    });
    saveHistory();
  }

  void openEmergency(String detail) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EmergencyScreen(
          bank: widget.bank,
          last4: widget.last4,
          bankPhone: widget.bankPhone,
          alertDetail: detail,
        ),
      ),
    );
  }

  void showWasThisYou(String detail) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Was this you?'),
        content: Text(detail),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              addRecord(false, detail);
              openEmergency(detail);
            },
            child: const Text(
              'NO, NOT ME',
              style: TextStyle(color: red, fontWeight: FontWeight.bold),
            ),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              addRecord(true, detail);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Confirmed. Saved in history.')),
              );
            },
            child: const Text('YES, IT WAS ME'),
          ),
        ],
      ),
    );
  }

  void pasteTestSms() {
    final controller = TextEditingController(
      text:
          '${widget.bank}: UGX 250,000 debited from account ****${widget.last4}. Balance UGX 1,200,000.',
    );
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Paste test bank SMS'),
        content: TextField(
          controller: controller,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Paste SMS here',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final parsed = parseSms(controller.text);
              Navigator.pop(dialogContext);
              if (!parsed.isBankAlert) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Not recognized as a bank alert. Ignored.'),
                  ),
                );
                return;
              }
              showWasThisYou(
                '${widget.bank} alert: ${parsed.direction} ${parsed.amount} on account ****${widget.last4}.',
              );
            },
            child: const Text('Analyze SMS'),
          ),
        ],
      ),
    );
  }

  Future<void> resetGuardian() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Account Guardian'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: primary,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.verified_user,
                      size: 64,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'PROTECTION ON',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${widget.mode} mode\n${widget.bank} ****${widget.last4}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.4,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const _FeatureRow(
                Icons.sms_outlined,
                'SMS watching',
                'Waiting for bank transaction alerts.',
              ),
              const SizedBox(height: 28),
              const Text(
                'Alert History',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 12),
              if (history.isEmpty)
                const _FeatureRow(
                  Icons.history,
                  'No alerts yet',
                  'Test an alert below. Your answer will be saved here.',
                ),
              ...history.map(
                (r) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _FeatureRow(
                    r.confirmed ? Icons.check_circle : Icons.warning,
                    '${r.title}  ${r.time}',
                    r.detail,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: pasteTestSms,
                style: mainButtonStyle(),
                child: const Text(
                  'Paste Test SMS',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => showWasThisYou(
                  '${widget.bank} alert: Money OUT UGX 150,000 on account ****${widget.last4}.',
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Quick Test Alert'),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () =>
                    openEmergency('Emergency help opened from dashboard.'),
                style: FilledButton.styleFrom(
                  backgroundColor: red,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Emergency Help',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: resetGuardian,
                child: const Text('Reset Guardian (testing only)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
