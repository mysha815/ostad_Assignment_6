import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late GoogleMapController _mapController;

  Set<Marker> _markers = <Marker>{
    Marker(
      markerId: MarkerId('office'),
      position: LatLng(23.795285011504653, 90.40711339563131),
      icon: BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueAzure,
      ),
      onTap: () {
        print('on tap at my office location');
      },
      infoWindow: InfoWindow(title: 'My Current Location', onTap: () {}),
      draggable: true,
      onDragStart: (LatLng startLatLng) {
        print('Drag start: $startLatLng');
      },
      onDragEnd: (LatLng startLatLng) {
        print('Drag end: $startLatLng');
      },
    ),
    Marker(
      markerId: MarkerId('home'),
      position: LatLng(23.802865820721614, 90.40861710906029),
      icon: BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueViolet,
      ),
      onTap: () {
        print('on tap at my office location');
      },
      infoWindow: InfoWindow(title: 'My Home', onTap: () {}),
      draggable: true,
      onDragStart: (LatLng startLatLng) {
        print('Drag start: $startLatLng');
      },
      onDragEnd: (LatLng startLatLng) {
        print('Drag end: $startLatLng');
      },
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: GoogleMap(
        mapType: MapType.normal,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        zoomControlsEnabled: true,
        zoomGesturesEnabled: true,
        trafficEnabled: true,
        onTap: (LatLng latLng) {
          print('Tapped on : $latLng');
        },
        onLongPress: (LatLng latLng) {
          print('Long pressed on : $latLng');
        },
        initialCameraPosition: CameraPosition(
          zoom: 16,
          target: LatLng(23.793658483514, 90.40683698304692),
        ),
        onMapCreated: (GoogleMapController controller) {
          _mapController = controller;
        },
        markers: _markers,
        polylines: <Polyline>{
          Polyline(
            polylineId: PolylineId('home-to-office-line'),
            points: [
              LatLng(23.802865820721614, 90.40861710906029),
              LatLng(23.795285011504653, 90.40711339563131),

            ],
            color: Colors.purple,
            width: 4,
            startCap: Cap.roundCap,
            endCap: Cap.roundCap,
            onTap: () {},
            consumeTapEvents: true,
          ),
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              _mapController.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(
                    target: LatLng(23.795285011504653, 90.40711339563131),
                    zoom: 15,
                  ),
                ),
              );
            },
            child: Icon(Icons.factory),
          ),
          FloatingActionButton(
            onPressed: () {
              _mapController.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(
                    target: LatLng(23.719435420479336, 90.36848187446594),
                    zoom: 15,
                  ),
                ),
              );
            },
            child: Icon(Icons.home),
          ),
        ],
      ),
    );
  }
}