import 'package:flutter/material.dart';
import '../widgets/instrument_card.dart';

class InstrumentsScreen extends StatelessWidget {
  const InstrumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Traditional Instruments'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // TODO: Replace with actual instrument data
          InstrumentCard(
            name: 'Instrument Name',
            description: 'Cultural description and significance will be displayed here',
            onTap: () {
              // Navigate to instrument details
            },
          ),
          const SizedBox(height: 16.0),
          InstrumentCard(
            name: 'Instrument Name',
            description: 'Cultural description and significance will be displayed here',
            onTap: () {
              // Navigate to instrument details
            },
          ),
          const SizedBox(height: 16.0),
          InstrumentCard(
            name: 'Instrument Name',
            description: 'Cultural description and significance will be displayed here',
            onTap: () {
              // Navigate to instrument details
            },
          ),
        ],
      ),
    );
  }
}
