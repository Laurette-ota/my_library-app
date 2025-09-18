import 'package:flutter/material.dart';

class NeumorphicToggleStatus extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const NeumorphicToggleStatus(
      {super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeColor: Colors.green,
    );
  }
}

/*import 'package:flutter/material.dart';
import 'package:flutter_neumorphic/flutter_neumorphic.dart';

/// Interrupteur 3D (Neumorphism) pour activer/désactiver un état.
class NeumorphicToggleStatus extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const NeumorphicToggleStatus({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return NeumorphicSwitch(
      value: value,
      onChanged: onChanged,
      height: 40,
      style: NeumorphicSwitchStyle(
        activeTrackColor: Colors.green,
        inactiveTrackColor: Colors.grey,
        thumbShape: NeumorphicShape.concave,
      ),
    );
  }
}*/
