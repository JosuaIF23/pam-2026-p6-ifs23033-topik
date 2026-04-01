import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../data/models/watch_model.dart';
import '../../shared/widgets/loading_widget.dart';
import '../../shared/widgets/top_app_bar_widget.dart';

class WatchDetailScreen extends StatefulWidget {
  const WatchDetailScreen({super.key, required this.watchName});

  final String watchName;

  @override
  State<WatchDetailScreen> createState() => _WatchDetailScreenState();
}

class _WatchDetailScreenState extends State<WatchDetailScreen> {
  WatchModel? _watch;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final result = DummyData.getWatchesData()
          .where((w) => w.nama == widget.watchName)
          .firstOrNull;
      if (mounted) {
        setState(() => _watch = result);
        if (result == null && mounted) {
          Navigator.of(context).pop();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_watch == null) {
      return Scaffold(
        appBar: TopAppBarWidget(
          title: widget.watchName,
          showBackButton: true,
        ),
        body: const LoadingWidget(),
      );
    }

    return Scaffold(
      appBar: TopAppBarWidget(
        title: _watch!.nama,
        showBackButton: true,
      ),
      body: _WatchDetailBody(watch: _watch!),
    );
  }
}

class _WatchDetailBody extends StatelessWidget {
  const _WatchDetailBody({required this.watch});

  final WatchModel watch;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Image.asset(
                  watch.gambar,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 250,
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: Icon(
                      Icons.watch,
                      size: 80,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  watch.nama,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          _InfoCard(title: 'Kategori', content: watch.kategori),
          const SizedBox(height: 16),
          _InfoCard(title: 'Deskripsi', content: watch.deskripsi),
          const SizedBox(height: 16),
          _InfoCard(title: 'Fitur Utama', content: watch.fitur),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.content});

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 4,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Divider(height: 16),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}