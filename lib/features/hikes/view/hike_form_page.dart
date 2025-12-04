// lib/features/hikes/view/hike_form_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:summitrack/core/widgets/create_route_map.dart'; // Import create_route_map
import 'package:summitrack/features/hikes/model/hike.dart';
import 'package:summitrack/core/widgets/map_picker.dart';
import 'package:summitrack/core/widgets/route_map_display.dart';
import 'package:summitrack/features/hikes/model/route.dart';
import '../view_model/hike_form_view_model.dart';

class HikeFormPage extends ConsumerWidget {
  final int? hikeId;
  const HikeFormPage({super.key, this.hikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(hikeFormProvider(hikeId));

    return Scaffold(
      appBar: AppBar(title: Text(hikeId == null ? 'Add Hike' : 'Edit Hike')),
      body: async.when(
        skipLoadingOnReload: true,
        data: (initial) => _FormBody(initial: initial),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}

/* ---------- form body ---------- */
class _FormBody extends ConsumerStatefulWidget {
  final Hike? initial;
  const _FormBody({required this.initial});

  @override
  ConsumerState<_FormBody> createState() => _FormBodyState();
}

class _FormBodyState extends ConsumerState<_FormBody> {
  /* ---------- existing controllers ---------- */
  late final TextEditingController _name;
  late final TextEditingController _location;
  late final TextEditingController _length;
  late final TextEditingController _desc;
  late final TextEditingController _duration;
  late final TextEditingController _type;
  late final TextEditingController _image;
  late final TextEditingController _latitude;
  late final TextEditingController _longitude;

  DateTime _date = DateTime.now();
  bool _parking = false;
  String _difficulty = 'Easy';
  HikeRoute? _hikeRoute;

  int _step = 0; // ← stepper index

  static const List<String> _difficultyOptions = ['Easy', 'Moderate', 'Hard'];

  @override
  void initState() {
    super.initState();
    final h = widget.initial;
    _name = TextEditingController(text: h?.name ?? '');
    _location = TextEditingController(text: h?.location ?? '');
    _length = TextEditingController(text: h?.lengthInKm.toString() ?? '');
    _desc = TextEditingController(text: h?.description ?? '');
    _duration = TextEditingController(text: h?.estimatedDuration ?? '');
    _type = TextEditingController(text: h?.hikeType ?? '');
    _image = TextEditingController(text: h?.imageUrl ?? '');
    _latitude = TextEditingController(text: h?.latitude?.toString() ?? '');
    _longitude = TextEditingController(text: h?.longitude?.toString() ?? '');
    _date = h == null ? DateTime.now() : DateTime.fromMillisecondsSinceEpoch(h.date);
    _parking = h?.parkingAvailable ?? false;
    
    // Validate difficulty
    String loadedDifficulty = h?.difficulty ?? 'Easy';
    if (!_difficultyOptions.contains(loadedDifficulty)) {
      loadedDifficulty = 'Easy';
    }
    _difficulty = loadedDifficulty;
    
    // Load initial route if available
    if (h?.routeGeojson != null) {
      _hikeRoute = HikeRoute.fromGeoJson(
        h!.routeGeojson!,
        elevationGain: h.elevationGain,
        startLat: h.startLat,
        startLong: h.startLong,
        endLat: h.endLat,
        endLong: h.endLong,
      );
    } else if (h?.latitude != null && h?.longitude != null) {
      // Fallback for old data with just a point
      _hikeRoute = HikeRoute(points: [
        RoutePoint(latitude: h!.latitude!, longitude: h.longitude!),
      ]);
    }
  }

  @override
  void dispose() {
    _name.dispose(); _location.dispose(); _length.dispose(); _desc.dispose();
    _duration.dispose(); _type.dispose(); _image.dispose();
    _latitude.dispose(); _longitude.dispose();
    super.dispose();
  }

  /* ---------- existing helpers ---------- */
  void _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context, initialDate: _date,
      firstDate: DateTime(2000), lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickLocation(BuildContext context) async {
    final loc = await showMapPicker(context,
        initialLatitude: double.tryParse(_latitude.text),
        initialLongitude: double.tryParse(_longitude.text));
    if (loc != null) setState(() {
      _latitude.text = loc.latitude.toStringAsFixed(6);
      _longitude.text = loc.longitude.toStringAsFixed(6);
    });
  }

  Future<void> _createRoute(BuildContext context) async {
    final route = await showCreateRouteDialog(context);
    if (route != null) {
      setState(() {
        _hikeRoute = route;
        // Auto-fill length if not set manually
        if (_length.text.isEmpty) {
          _length.text = route.calculateDistance().toStringAsFixed(2);
        }
        // Auto-fill start location if not set
        if (_latitude.text.isEmpty && route.startLat != null) {
          _latitude.text = route.startLat!.toStringAsFixed(6);
          _longitude.text = route.startLong!.toStringAsFixed(6);
        }
      });
    }
  }

  Future<void> _save() async {
    final length = double.tryParse(_length.text) ?? 0;
    if (_name.text.trim().isEmpty || length <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name and distance are required')),
      );
      return;
    }

    await ref.read(hikeFormProvider(widget.initial?.id).notifier).save(
      name: _name.text.trim(),
      location: _location.text.trim(),
      length: length,
      difficulty: _difficulty,
      date: _date.millisecondsSinceEpoch,
      parking: _parking,
      description: _desc.text.trim().isEmpty ? null : _desc.text.trim(),
      duration: _duration.text.trim().isEmpty ? null : _duration.text.trim(),
      type: _type.text.trim().isEmpty ? null : _type.text.trim(),
      imageUrl: _image.text.trim().isEmpty ? null : _image.text.trim(),
      latitude: double.tryParse(_latitude.text),
      longitude: double.tryParse(_longitude.text),
      // Pass new route fields
      elevationGain: _hikeRoute?.elevationGain,
      routeGeojson: _hikeRoute?.toGeoJson(),
      startLat: _hikeRoute?.startLat,
      startLong: _hikeRoute?.startLong,
      endLat: _hikeRoute?.endLat,
      endLong: _hikeRoute?.endLong,
    );
  }

  /* ---------- step content ---------- */
  List<Step> _steps() => [
    Step(
      state: _step > 0 ? StepState.complete : StepState.indexed,
      isActive: _step >= 0,
      title: const Text('Basic Info'),
      content: Column(
        children: [
          TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Name *')),
          TextFormField(controller: _location, decoration: const InputDecoration(labelText: 'Location *')),
          TextFormField(controller: _length, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Distance (km) *')),
          TextFormField(controller: _desc, maxLines: 3, decoration: const InputDecoration(labelText: 'Description')),
          TextFormField(controller: _duration, decoration: const InputDecoration(labelText: 'Est. duration')),
          TextFormField(controller: _type, decoration: const InputDecoration(labelText: 'Type (loop, out-back…)')),
          TextFormField(controller: _image, decoration: const InputDecoration(labelText: 'Image URL')),
        ],
      ),
    ),
    Step(
      state: _step > 1 ? StepState.complete : StepState.indexed,
      isActive: _step >= 1,
      title: const Text('Location & Route'),
      content: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.location_on),
              label: const Text('Pick Start Location'),
              onPressed: () => _pickLocation(context),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: TextFormField(controller: _latitude, readOnly: true, decoration: const InputDecoration(labelText: 'Latitude'))),
              const SizedBox(width: 12),
              Expanded(child: TextFormField(controller: _longitude, readOnly: true, decoration: const InputDecoration(labelText: 'Longitude'))),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              icon: const Icon(Icons.map),
              label: Text(_hikeRoute == null ? 'Create Route' : 'Edit Route'),
              onPressed: () => _createRoute(context),
            ),
          ),
          const SizedBox(height: 16),
          if (_hikeRoute != null)
            SizedBox(
              height: 250,
              child: RouteMapDisplay(route: _hikeRoute!, hikeName: _name.text),
            ),
        ],
      ),
    ),
    Step(
      isActive: _step >= 2,
      title: const Text('Extra Details'),
      content: Column(
        children: [
          ListTile(
            title: const Text('Date'),
            trailing: TextButton(
              onPressed: () => _pickDate(context),
              child: Text('${_date.day}/${_date.month}/${_date.year}'),
            ),
          ),
          SwitchListTile(
            title: const Text('Parking available'),
            value: _parking,
            onChanged: (v) => setState(() => _parking = v),
          ),
          DropdownButtonFormField<String>(
            value: _difficulty,
            items: _difficultyOptions
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => _difficulty = v ?? 'Easy'),
            decoration: const InputDecoration(labelText: 'Difficulty'),
          ),
        ],
      ),
    ),
  ];

  /* ---------- scaffold with stepper ---------- */
  @override
  Widget build(BuildContext context) {
    ref.listen(hikeFormProvider(widget.initial?.id), (_, next) {
      if (next.hasValue && !next.isLoading) context.goNamed('home');
    });

    // Determine if the screen is wide enough for a horizontal stepper
    final isWideScreen = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      body: Stepper(
        // Use vertical stepper on narrow screens to prevent overflow
        type: isWideScreen ? StepperType.horizontal : StepperType.vertical,
        currentStep: _step,
        steps: _steps(),
        onStepContinue: () {
          if (_step < _steps().length - 1) {
            setState(() => _step++);
          } else {
            _save();
          }
        },
        onStepCancel: () {
          if (_step > 0) setState(() => _step--);
        },
        controlsBuilder: (context, details) {
          final isLast = _step == _steps().length - 1;
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                if (_step > 0)
                  TextButton(onPressed: details.onStepCancel, child: const Text('BACK')),
                const Spacer(),
                ElevatedButton(
                  onPressed: details.onStepContinue,
                  child: Text(isLast ? 'SAVE' : 'NEXT'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
