import 'package:flutter/material.dart';

class ScheduleToggler extends StatefulWidget {
  final String schedule;

  const ScheduleToggler({super.key, required this.schedule});

  @override
  State<ScheduleToggler> createState() => _ScheduleTogglerState();
}

class _ScheduleTogglerState extends State<ScheduleToggler> {
  bool _isVisible = false;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedButton(
          onPressed: _toggleVisibility,
          child: Text(_isVisible ? 'Ocultar Horario' : 'Mostrar Horario'),
        ),
        if (_isVisible)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Row(
              children: [
                const Icon(Icons.access_time, size: 20),
                const SizedBox(width: 8),
                Text(
                  widget.schedule,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
