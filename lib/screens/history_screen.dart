/// History screen: browse, load and delete Solid Pod snapshots.
///
// Time-stamp: <Monday 2026-03-16 22:01:12 +1100 Graham Williams>
///
/// Copyright (C) 2026, Togaware Pty Ltd
///
/// Licensed under the GNU General Public License, Version 3 (the "License");
///
/// License: https://opensource.org/license/gpl-3-0
//
// This program is free software: you can redistribute it and/or modify it under
// the terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
// FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU General Public License along with
// this program.  If not, see <https://opensource.org/license/gpl-3-0>.
///
/// Authors: Claude, Graham Williams

library;

import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:konapod/screens/history_export.dart';
import 'package:konapod/services/app_provider.dart';
import 'package:konapod/services/pod_service.dart';
import 'package:konapod/theme/hyundai_theme.dart';
import 'package:konapod/widgets/error_dialog.dart';

/// History screen — browse, load, and delete archived snapshots from the pod.

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<String> _files = [];
  bool _loading = true;
  bool _busy = false;
  String? _error;
  String? _deleting;

  @override
  void initState() {
    super.initState();
    _loadList();
  }

  Future<void> _loadList() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final files = await PodService.listStatusFiles();
      setState(() {
        _files = files;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Could not load history: $e';
        _loading = false;
      });
    }
  }

  Future<void> _loadFile(String filename) async {
    final provider = context.read<AppProvider>();
    final ok = await provider.loadPodFile(filename);
    if (mounted && ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Loaded $filename'),
          backgroundColor: HyundaiColors.success,
        ),
      );
    }
  }

  Future<void> _confirmDelete(String filename) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete snapshot?'),
        content: Text(
          'This will permanently delete:\n\n$filename\n\n'
          'This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: HyundaiColors.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) await _deleteFile(filename);
  }

  Future<void> _deleteFile(String filename) async {
    setState(() => _deleting = filename);
    final error = await PodService.deleteStatusFile(filename);
    if (!mounted) return;
    if (error != null) {
      // 20260725 gjw Errors use a modal dialog rather than a SnackBar.
      await showErrorDialog(
        context,
        title: 'Delete failed',
        message: error,
      );
    } else {
      setState(() => _files.remove(filename));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Deleted $filename'),
          backgroundColor: HyundaiColors.success,
        ),
      );
      // If the deleted file was the active one, clear it in the provider.
      final provider = context.read<AppProvider>();
      if (provider.loadedFilename == filename) provider.clearLoadedFile();
    }
    setState(() => _deleting = null);
  }

  /// Formats filename as: Status Save Sunday 12 April 2026 at 08:15:15
  /// Uses a direct regex so it works regardless of prefix/suffix constants.
  String _formatTitle(String filename) {
    final match = RegExp(
      r'(\d{4})(\d{2})(\d{2})T(\d{2})(\d{2})(\d{2})',
    ).firstMatch(filename);
    if (match == null) return filename;
    final dt = DateTime(
      int.parse(match.group(1)!),
      int.parse(match.group(2)!),
      int.parse(match.group(3)!),
      int.parse(match.group(4)!),
      int.parse(match.group(5)!),
      int.parse(match.group(6)!),
    );
    return '${DateFormat('EEEE d MMMM yyyy').format(dt)}'
        ' at ${DateFormat('HH:mm:ss').format(dt)}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    Widget body;

    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_error != null) {
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              color: HyundaiColors.error,
              size: 48,
            ),
            const Gap(16),
            Text(
              _error!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: HyundaiColors.error),
            ),
            const Gap(16),
            ElevatedButton.icon(
              onPressed: _loadList,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    } else if (_files.isEmpty) {
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.history,
              size: 64,
              color: Theme.of(context)
                  .colorScheme
                  .onSurfaceVariant
                  .withValues(alpha: 0.3),
            ),
            const Gap(16),
            const Text(
              'No snapshots saved yet.',
              style: TextStyle(fontSize: 16),
            ),
            const Gap(8),
            Text(
              'Log in to Bluelink and tap Save to Pod to create a snapshot.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    } else {
      body = ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _files.length,
        separatorBuilder: (_, __) => const Gap(8),
        itemBuilder: (_, i) {
          final f = _files[i];
          final isLoaded = provider.loadedFilename == f;
          final isDeleting = _deleting == f;

          final tile = ListTile(
            leading: isDeleting
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    isLoaded ? Icons.radio_button_checked : Icons.history,
                    color: isLoaded ? HyundaiColors.accent : null,
                  ),
            title: Text(
              _formatTitle(f),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              f,
              style: const TextStyle(fontSize: 11),
            ),
            trailing: isDeleting
                ? null
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isLoaded)
                        const Chip(
                          label: Text('Active'),
                          backgroundColor: HyundaiColors.accent,
                          labelStyle:
                              TextStyle(color: Colors.white, fontSize: 11),
                        )
                      else
                        IconButton(
                          icon: const Icon(Icons.arrow_circle_down_outlined),
                          tooltip: 'Load this snapshot',
                          onPressed: () => _loadFile(f),
                        ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Delete snapshot',
                        color: HyundaiColors.error,
                        onPressed: isDeleting ? null : () => _confirmDelete(f),
                      ),
                    ],
                  ),
          );

          return Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: isLoaded
                  ? const BorderSide(color: HyundaiColors.accent, width: 2)
                  : BorderSide.none,
            ),
            child: tile,
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        bottom: _busy
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4),
                child: LinearProgressIndicator(),
              )
            : null,
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file_outlined),
            tooltip: 'Import history from JSON',
            onPressed: _busy ? null : () => _importJson(context),
          ),
          if (_files.isNotEmpty) ...[
            IconButton(
              icon: const Icon(Icons.download_outlined),
              tooltip: 'Export history as JSON',
              onPressed: _busy ? null : () => _exportJson(context),
            ),
            IconButton(
              icon: const Icon(Icons.picture_as_pdf_outlined),
              tooltip: 'Export history as PDF',
              onPressed: _busy ? null : () => _exportPdf(context),
            ),
          ],
        ],
      ),
      body: body,
    );
  }

  // ── Import/Export — delegated to HistoryExport ───────────────────────────

  Future<void> _exportJson(BuildContext ctx) async {
    setState(() => _busy = true);
    await HistoryExport.exportJson(ctx, _files);
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _importJson(BuildContext ctx) async {
    setState(() => _busy = true);
    await HistoryExport.importJson(ctx);
    if (mounted) setState(() => _busy = false);
    await _loadList();
  }

  Future<void> _exportPdf(BuildContext ctx) async {
    setState(() => _busy = true);
    await HistoryExport.exportPdf(ctx, _files);
    if (mounted) setState(() => _busy = false);
  }
}
