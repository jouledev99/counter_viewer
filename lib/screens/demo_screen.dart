import 'package:flutter/material.dart';

class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key});

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  int count = 0;
  bool running = true;
  final List<DateTime> events = [];

  void recordEvent() {
    if (!running) return;
    setState(() {
      count++;
      events.insert(0, DateTime.now());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Viewer')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('LOCAL DEMO · Simulated events only'),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text('$count', style: Theme.of(context).textTheme.displayMedium),
                        const Text('Total count'),
                        const SizedBox(height: 8),
                        Text(running ? 'Simulation active' : 'Simulation paused'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton(onPressed: running ? recordEvent : null, child: const Text('Simulate event')),
                    OutlinedButton(onPressed: () => setState(() => running = !running), child: Text(running ? 'Pause' : 'Resume')),
                    OutlinedButton(onPressed: () => setState(() { count = 0; events.clear(); }), child: const Text('Reset')),
                  ],
                ),
                const SizedBox(height: 20),
                Text('Event history', style: Theme.of(context).textTheme.titleLarge),
                Expanded(
                  child: events.isEmpty
                    ? const Center(child: Text('No simulated events yet'))
                    : ListView.builder(
                        itemCount: events.length,
                        itemBuilder: (context, index) => ListTile(
                          leading: const Icon(Icons.sensors),
                          title: Text('Event ${count - index}'),
                          subtitle: Text(events[index].toLocal().toString()),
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
