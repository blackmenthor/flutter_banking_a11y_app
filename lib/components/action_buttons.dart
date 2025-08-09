import 'package:flutter/material.dart';

class ActionButton {
  final IconData icon;
  final String label;
  final String description;
  final Color iconColor;
  final VoidCallback? onTap;

  const ActionButton({
    required this.icon,
    required this.label,
    required this.description,
    required this.iconColor,
    this.onTap,
  });
}

class ActionButtons extends StatelessWidget {
  final List<ActionButton> buttons;

  const ActionButtons({
    super.key,
    required this.buttons,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Action buttons',
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: buttons.map((button) => _buildButton(button)).toList(),
        ),
      ),
    );
  }

  Widget _buildButton(ActionButton button) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: ElevatedButton(
          onPressed: button.onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            elevation: 2,
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            minimumSize: const Size(0, 56),
          ),
          child: Semantics(
            label: button.label,
            hint: 'Double tap to ${button.description}',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(button.icon, color: button.iconColor, size: 24),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    button.label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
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