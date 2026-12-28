import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/services/location_service.dart';
import 'package:latlong2/latlong.dart';

class MapPicker extends StatefulWidget {
  const MapPicker({
    super.key,
    this.value,
    required this.onChanged,
    this.height = 240,
  });

  final GeoPoint? value;
  final ValueChanged<GeoPoint?> onChanged;
  final double height;

  @override
  State<MapPicker> createState() => MapPickerState();
}

class MapPickerState extends State<MapPicker> {
  static const LatLng _fallbackCenter = LatLng(39.3631, 16.2262);
  final MapController _mapController = MapController();
  late LatLng _center;
  bool _loadingGps = false;

  @override
  void initState() {
    super.initState();
    _center = widget.value != null
        ? LatLng(widget.value!.latitude, widget.value!.longitude)
        : _fallbackCenter;
  }

  @override
  void didUpdateWidget(covariant MapPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != null && widget.value != oldWidget.value) {
      final next = LatLng(widget.value!.latitude, widget.value!.longitude);
      _center = next;
      _mapController.move(next, 15);
    }
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _loadingGps = true);
    try {
      final pos = await LocationService.getCurrentPosition();
      if (pos == null || !mounted) return;
      final target = LatLng(pos.latitude, pos.longitude);
      setState(() => _center = target);
      _mapController.move(target, 15);
      widget.onChanged(GeoPoint(pos.latitude, pos.longitude));
    } finally {
      if (mounted) setState(() => _loadingGps = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedPoint = widget.value != null
        ? LatLng(widget.value!.latitude, widget.value!.longitude)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.selectedLocationLabel,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            TextButton.icon(
              onPressed: _loadingGps ? null : _useCurrentLocation,
              icon: _loadingGps
                  ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Icon(Icons.my_location_rounded, size: 18),
              label: Text(l10n.useCurrentLocation),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: widget.height,
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _center,
                initialZoom: 14,
                onTap: (_, latLng) {
                  setState(() => _center = latLng);
                  widget.onChanged(GeoPoint(latLng.latitude, latLng.longitude));
                },
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.group_app',
                ),
                if (selectedPoint != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: selectedPoint,
                        width: 44,
                        height: 44,
                        child: const Icon(
                          Icons.location_pin,
                          color: Colors.red,
                          size: 44,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        if (selectedPoint != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              '${selectedPoint.latitude.toStringAsFixed(5)}, ${selectedPoint.longitude.toStringAsFixed(5)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}