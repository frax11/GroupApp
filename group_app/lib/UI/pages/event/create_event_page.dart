import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/UI/widgets/event_cards.dart';
import 'package:group_app/UI/widgets/date_time_picker.dart';
import 'package:group_app/UI/widgets/map_picker.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/objects/event_obj.dart';
import 'package:group_app/model/support/util/event_Enum.dart';
import 'package:group_app/services/event_service.dart';
import 'package:group_app/services/location_service.dart';

class CreateEventPage extends StatefulWidget {
  const CreateEventPage({super.key, this.initialEvent});

  final EventObj? initialEvent;

  @override
  State<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends State<CreateEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _maxParticipantsController = TextEditingController(text: '10');
  final _eventService = EventService();

  EventEnum _category = EventEnum.study;
  DateTime _dateTime = DateTime.now().add(const Duration(hours: 1));
  GeoPoint? _pickedPlace;
  bool _saving = false;

  bool get _isEditing => widget.initialEvent != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialEvent;
    if (initial != null) {
      _titleController.text = initial.title;
      _descriptionController.text = initial.description ?? '';
      _maxParticipantsController.text =
          (initial.maxParticipants ?? 10).toString();
      _category = EventEnum.fromString(initial.category);
      _dateTime = initial.start;
      _pickedPlace = initial.place;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _maxParticipantsController.dispose();
    super.dispose();
  }

  Future<GeoPoint?> _resolvePlace() async {
    if (_pickedPlace != null) return _pickedPlace;
    final pos = await LocationService.getCurrentPosition();
    if (pos == null) return null;
    final fallback = GeoPoint(pos.latitude, pos.longitude);
    if (mounted) setState(() => _pickedPlace = fallback);
    return fallback;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.notAuthenticated)),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final place = await _resolvePlace();
      if (place == null) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.locationRequiredError)),
        );
        return;
      }

      final maxParticipants =
          int.tryParse(_maxParticipantsController.text.trim()) ?? 10;

      if (_isEditing) {
        final id = widget.initialEvent!.id;
        await FirebaseFirestore.instance.collection('events').doc(id).update({
          'title': _titleController.text.trim(),
          'description': _descriptionController.text.trim(),
          'category': _category.name,
          'dateTime': Timestamp.fromDate(_dateTime),
          'place': place,
          'maxParticipants': maxParticipants,
        });
      } else {
        final event = EventObj(
          id: '',
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          category: _category.name,
          start: _dateTime,
          place: place,
          maxParticipants: maxParticipants,
          participants: const [],
          createdBy: FirebaseAuth.instance.currentUser!.uid,
        );

        await _eventService.createEvent(event);
      }

      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final maxPreview =
        int.tryParse(_maxParticipantsController.text.trim()) ?? 10;
    final titleText = _titleController.text.trim();
    final descText = _descriptionController.text.trim();
    final currentCount = widget.initialEvent?.participants?.length ?? 0;

    final previewEvent = EventObj(
      id: widget.initialEvent?.id ?? '',
      title: titleText.isEmpty ? l10n.eventTitlePreview : titleText,
      description: descText.isEmpty ? l10n.eventDescriptionPreview : descText,
      category: _category.name,
      start: _dateTime,
      place: _pickedPlace,
      participants: widget.initialEvent?.participants ?? const [],
      maxParticipants: maxPreview,
      createdBy: FirebaseAuth.instance.currentUser!.uid,
    );

    return Scaffold(
      appBar: AppbarWidget(
        title: _isEditing ? 'Modifica evento' : l10n.createEventTitle,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            EventCards(
              event: previewEvent,
              trailing: '$currentCount/$maxPreview',
            ),
            const SizedBox(height: 12),
            SegmentedButton<EventEnum>(
              segments: EventEnum.values
                  .map(
                    (e) => ButtonSegment<EventEnum>(
                  value: e,
                  label: Text(e.localizedLabel(context)),
                ),
              )
                  .toList(),
              selected: {_category},
              onSelectionChanged: (set) {
                setState(() => _category = set.first);
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(labelText: l10n.eventTitleLabel),
              onChanged: (_) => setState(() {}),
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.eventDescriptionLabel),
              onChanged: (_) => setState(() {}),
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _maxParticipantsController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l10n.maxParticipantsLabel),
              onChanged: (_) => setState(() {}),
              validator: (v) {
                final n = int.tryParse((v ?? '').trim());
                if (n == null || n < 1) return l10n.invalidNumberError;
                return null;
              },
            ),
            const SizedBox(height: 12),
            DateTimePicker(
              value: _dateTime,
              onChanged: (dt) => setState(() => _dateTime = dt),
            ),
            const SizedBox(height: 12),
            MapPicker(
              value: _pickedPlace,
              onChanged: (p) => setState(() => _pickedPlace = p),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _submit,
              child: _saving
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : Text(_isEditing ? 'Salva modifiche' : l10n.publishButton),
            ),
          ],
        ),
      ),
    );
  }
}