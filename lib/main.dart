import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TabsAssignment(),
    );
  }
}

class TabsAssignment extends StatefulWidget {
  const TabsAssignment({super.key});

  @override
  State<TabsAssignment> createState() => _TabsAssignmentState();
}

class _TabsAssignmentState extends State<TabsAssignment>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;

  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String get restorationId => 'inclass01_tabs_assignment';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );

    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: [for (final tab in tabs) Tab(text: tab)],
        ),
      ),

      // ✅ Bottom App Bar requirement
      bottomNavigationBar: const BottomAppBar(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.home),
              Text('Bottom App Bar'),
              Icon(Icons.settings),
            ],
          ),
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: const [
          TabOneTextAndDialog(),
          TabTwoImageAndInputs(),
          TabThreeButtonSnackBar(),
          TabFourListViewCards(),
        ],
      ),
    );
  }
}

// =====================================================
// TAB 1: Text + AlertDialog
// =====================================================
class TabOneTextAndDialog extends StatelessWidget {
  const TabOneTextAndDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blueGrey.shade50,
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Tab 1: Styled Text + Alert Dialog',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Press the button below to open an AlertDialog.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Alert Dialog'),
                    content: const Text('Hello! This is your alert dialog.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Show Alert Dialog'),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// TAB 2: Image + Text Inputs
// =====================================================
class TabTwoImageAndInputs extends StatefulWidget {
  const TabTwoImageAndInputs({super.key});

  @override
  State<TabTwoImageAndInputs> createState() => _TabTwoImageAndInputsState();
}

class _TabTwoImageAndInputsState extends State<TabTwoImageAndInputs> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String _previewName = '';
  String _previewMessage = '';

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _updatePreview() {
    setState(() {
      _previewName = _nameController.text.trim();
      _previewMessage = _messageController.text.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green.shade50,
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Text(
            'Tab 2: Image + Text Inputs',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),

          TextField(
            controller: _nameController,
            onChanged: (_) => _updatePreview(),
            decoration: const InputDecoration(
              labelText: 'Enter your name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _messageController,
            onChanged: (_) => _updatePreview(),
            decoration: const InputDecoration(
              labelText: 'Enter a message',
              border: OutlineInputBorder(),
            ),
            maxLines: 2,
          ),
          const SizedBox(height: 16),

          const Text(
            'Network Image:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),

          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                // Real working image URL
                'https://picsum.photos/300/200',
                width: 300,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Text('Image failed to load'),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ✅ Card widget example (extra, still fine)
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'Preview:\nName: ${_previewName.isEmpty ? "(none)" : _previewName}\n'
                'Message: ${_previewMessage.isEmpty ? "(none)" : _previewMessage}',
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// TAB 3: Button + SnackBar
// =====================================================
class TabThreeButtonSnackBar extends StatelessWidget {
  const TabThreeButtonSnackBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.orange.shade50,
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Button pressed in Tab 3!'),
              ),
            );
          },
          child: const Text('Click me'),
        ),
      ),
    );
  }
}

// =====================================================
// TAB 4: ListView + Card widgets
// =====================================================
class TabFourListViewCards extends StatelessWidget {
  const TabFourListViewCards({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'title': 'Item 1', 'subtitle': 'This is the first list item'},
      {'title': 'Item 2', 'subtitle': 'This is the second list item'},
      {'title': 'Item 3', 'subtitle': 'This is the third list item'},
      {'title': 'Item 4', 'subtitle': 'This is the fourth list item'},
    ];

    return Container(
      color: Colors.purple.shade50,
      padding: const EdgeInsets.all(12),
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(item['title']!),
              subtitle: Text(item['subtitle']!),
              trailing: const Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}
