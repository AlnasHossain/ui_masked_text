import 'package:flutter/material.dart';
import 'package:ui_masked_text/ui_masked_text.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI Masked Text Example',
      debugShowCheckedModeBanner: false,
      theme: _light,
      darkTheme: _dark,
      home: const ClientProfileScreen(),
    );
  }
}

typedef _Row = (IconData, Color, String, String, MaskType);

const _contact = <_Row>[
  (
    Icons.mail_rounded,
    Color(0xFF3B82F6),
    'Email',
    'donjohn@gmail.com',
    MaskType.email,
  ),
  (
    Icons.phone_rounded,
    Color(0xFF16A34A),
    'Phone',
    '+91 98765 43210',
    MaskType.phone,
  ),
];
const _accounts = <_Row>[
  (
    Icons.account_balance_rounded,
    Color(0xFFD98A12),
    'Bank account',
    '123456789012',
    MaskType.bankAccount,
  ),
  (
    Icons.badge_rounded,
    Color(0xFFE2564A),
    'National ID',
    '123456789',
    MaskType.ssn,
  ),
  (
    Icons.key_rounded,
    Color(0xFF8B5CF6),
    'API token',
    'sk_live_998877665544',
    MaskType.token,
  ),
];

/// A client profile with every sensitive value masked.
class ClientProfileScreen extends StatefulWidget {
  const ClientProfileScreen({super.key});

  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  bool _masked = true;

  Widget _value(String value, MaskType type, TextStyle style) => _masked
      ? MaskedText(value, maskType: type, style: style)
      : Text(value, style: style);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Client profile')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 40),
        children: [
          Stack(
            children: [
              Container(height: 176, color: colors.primaryContainer),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                child: Column(
                  children: [
                    _buildClient(colors),
                    const SizedBox(height: 20),
                    _buildCard(),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSwitch(colors),
                _buildGroup(colors, 'Contact', _contact),
                _buildGroup(colors, 'Accounts and ID', _accounts),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClient(ColorScheme colors) {
    return Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: colors.tertiary,
          child: const Icon(
            Icons.person_rounded,
            size: 30,
            color: Color(0xFF14224A),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _value(
                'Joe Smith',
                MaskType.name,
                const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const Text(
                'Savings customer',
                style: TextStyle(fontSize: 14, color: Color(0xFFC6D3F5)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCard() {
    const faint = TextStyle(fontSize: 13, color: Color(0xFFDCE6FF));

    return Container(
      height: 178,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2459DE),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40081640),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8B04A),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.contactless_rounded,
                color: Colors.white,
                size: 26,
              ),
            ],
          ),
          const Spacer(),
          _value(
            '4111 2222 3333 4444',
            MaskType.creditCard,
            const TextStyle(
              fontSize: 22,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          const Text('Credit card', style: faint),
        ],
      ),
    );
  }

  Widget _buildSwitch(ColorScheme colors) {
    return Material(
      color: colors.primary.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        secondary: Icon(
          _masked ? Icons.lock_rounded : Icons.lock_open_rounded,
          color: colors.primary,
        ),
        title: Text(
          _masked ? 'Details are hidden' : 'Details are visible',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: colors.onSurface,
          ),
        ),
        value: _masked,
        onChanged: (value) => setState(() => _masked = value),
      ),
    );
  }

  Widget _buildGroup(ColorScheme colors, String title, List<_Row> rows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            children: [
              for (final (i, (icon, tint, label, value, type))
                  in rows.indexed) ...[
                if (i > 0)
                  Divider(height: 1, indent: 68, color: colors.outlineVariant),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: tint,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, size: 21, color: Colors.white),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              label,
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            _value(
                              value,
                              type,
                              TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: colors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

ThemeData _theme({
  required Brightness brightness,
  required Color header,
  required Color primary,
  required Color onPrimary,
  required Color background,
  required Color surface,
  required Color outline,
  required Color accent,
}) {
  final colors =
      ColorScheme.fromSeed(seedColor: primary, brightness: brightness).copyWith(
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: header,
        onPrimaryContainer: Colors.white,
        tertiary: accent,
        surface: surface,
        surfaceContainerLow: background,
        outlineVariant: outline,
      );

  return ThemeData(
    colorScheme: colors,
    scaffoldBackgroundColor: background,
    appBarTheme: AppBarTheme(
      backgroundColor: header,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      titleTextStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      actionsPadding: const EdgeInsets.only(right: 8),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

final _light = _theme(
  brightness: Brightness.light,
  header: const Color(0xFF14307A),
  primary: const Color(0xFF1D4ED8),
  onPrimary: Colors.white,
  background: const Color(0xFFF0F3FA),
  surface: Colors.white,
  outline: const Color(0xFFDCE3F1),
  accent: const Color(0xFFE8B04A),
);

final _dark = _theme(
  brightness: Brightness.dark,
  header: const Color(0xFF14224A),
  primary: const Color(0xFF8AAEFF),
  onPrimary: const Color(0xFF0A1A3F),
  background: const Color(0xFF0B1020),
  surface: const Color(0xFF161E33),
  outline: const Color(0xFF2A3550),
  accent: const Color(0xFFE8B04A),
);
