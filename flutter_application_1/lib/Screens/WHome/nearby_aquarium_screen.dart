// // lib/nearby_aquarium_screen.dart

// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geocoding/geocoding.dart';

// class NearbyAquariumScreen extends StatefulWidget {
//   const NearbyAquariumScreen({super.key});

//   @override
//   State<NearbyAquariumScreen> createState() => _NearbyAquariumScreenState();
// }

// class _NearbyAquariumScreenState extends State<NearbyAquariumScreen> {
//   // Default camera position focused on Sri Lanka (Galle)
//   static const CameraPosition _initialCameraPosition = CameraPosition(
//     target: LatLng(6.0355, 80.2114), // Galle, Sri Lanka coordinates
//     zoom: 12.0,
//   );

//   late GoogleMapController _mapController;
//   final Set<Marker> _markers = {};
//   final TextEditingController _searchController =
//       TextEditingController(text: 'galle');

//   // Sample data for aquariums (You would replace this with real API data)
//   final List<Map<String, dynamic>> _aquariumLocations = [
//     {
//       'name': 'The Fizzy Aqua',
//       'lat': 6.0385,
//       'lon': 80.2110,
//       'address': 'Kuruminidu watta, Galle'
//     },
//     {
//       'name': 'Galle Fish Farm',
//       'lat': 6.0450,
//       'lon': 80.2150,
//       'address': 'Nearby Galle Bus Stand'
//     },
//     // Add more locations relevant to Sri Lanka
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _setMarkers(_aquariumLocations);
//   }

//   // Helper function to set the markers on the map
//   void _setMarkers(List<Map<String, dynamic>> locations) {
//     _markers.clear();
//     for (var loc in locations) {
//       _markers.add(
//         Marker(
//           markerId: MarkerId(loc['name']),
//           position: LatLng(loc['lat'], loc['lon']),
//           infoWindow: InfoWindow(
//             title: loc['name'],
//             snippet: loc['address'],
//           ),
//           icon: BitmapDescriptor.defaultMarkerWithHue(
//               BitmapDescriptor.hueRed), // Use red markers like the image
//         ),
//       );
//     }
//     setState(() {});
//   }

//   // Function to move the camera based on user search
//   Future<void> _searchLocation(String locationName) async {
//     try {
//       // Use the geocoding package to convert the location name (e.g., 'colombo') to coordinates
//       List<Location> locations =
//           await locationFromAddress(locationName + ", Sri Lanka");

//       if (locations.isNotEmpty) {
//         Location firstLocation = locations.first;
//         LatLng newPosition =
//             LatLng(firstLocation.latitude, firstLocation.longitude);

//         // Animate the camera to the new position
//         _mapController.animateCamera(
//           CameraUpdate.newCameraPosition(
//             CameraPosition(target: newPosition, zoom: 14.0),
//           ),
//         );

//         // Optionally, update the markers based on the new location (implement distance logic here)
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Location not found in Sri Lanka.')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error searching location: $e')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Nearby Aquariums'),
//         backgroundColor: Colors.green, // Green AppBar like the image
//       ),
//       body: Stack(
//         children: <Widget>[
//           // 1. Google Map Widget
//           GoogleMap(
//             mapType: MapType.normal,
//             initialCameraPosition: _initialCameraPosition,
//             onMapCreated: (GoogleMapController controller) {
//               _mapController = controller;
//               _searchLocation(
//                   _searchController.text); // Center on 'galle' on startup
//             },
//             markers: _markers, // Display the aquarium markers
//             myLocationEnabled: true,
//             zoomControlsEnabled: true,
//           ),

//           // 2. Search Bar (Positioned at the top)
//           Positioned(
//             top: 10.0,
//             left: 10.0,
//             right: 10.0,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 15.0),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(30.0),
//                 boxShadow: const [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 5.0,
//                     offset: Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: TextField(
//                 controller: _searchController,
//                 decoration: InputDecoration(
//                   hintText: 'Enter Location (e.g., Galle, Colombo)',
//                   border: InputBorder.none,
//                   icon: const Icon(Icons.location_on, color: Colors.green),
//                   suffixIcon: IconButton(
//                     icon: const Icon(Icons.search),
//                     onPressed: () {
//                       _searchLocation(_searchController.text);
//                     },
//                   ),
//                 ),
//                 onSubmitted: _searchLocation,
//               ),
//             ),
//           ),

//           // 3. Back and Exit Buttons (Positioned at the bottom)
//           Positioned(
//             bottom: 20.0,
//             left: 20.0,
//             right: 20.0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: <Widget>[
//                 // Back Button
//                 SizedBox(
//                   width: 100,
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white,
//                     ),
//                     child: const Text('Back'),
//                   ),
//                 ),
//                 // Exit Button
//                 SizedBox(
//                   width: 100,
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.of(context)
//                         .popUntil((route) => route.isFirst),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red,
//                       foregroundColor: Colors.white,
//                     ),
//                     child: const Text('Exit'),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// lib/nearby_aquarium_screen.dart

// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:http/http.dart' as http; // Correct HTTP import
// import 'dart:convert'; // For JSON parsing
// import 'package:google_api_headers/google_api_headers.dart'; // For API headers

// class NearbyAquariumScreen extends StatefulWidget {
//   const NearbyAquariumScreen({super.key});

//   @override
//   State<NearbyAquariumScreen> createState() => _NearbyAquariumScreenState();
// }

// class _NearbyAquariumScreenState extends State<NearbyAquariumScreen> {
//   // Default camera position focused on Colombo, Sri Lanka
//   static const CameraPosition _initialCameraPosition = CameraPosition(
//     target: LatLng(6.9271, 79.8612),
//     zoom: 12.0,
//   );

//   late GoogleMapController _mapController;
//   final Set<Marker> _markers = {};
//   final TextEditingController _searchController =
//       TextEditingController(text: 'Colombo');

//   // ⭐️ 1. Define your API Key once
//   // USE THE SAME API KEY YOU PUT IN AndroidManifest.xml
//   static const String API_KEY = "YOUR_COPIED_API_KEY_HERE";

//   // lib/nearby_aquarium_screen.dart

//   @override
//   void initState() {
//     super.initState();
//     // Controller initialization logic goes here, but no map interaction yet.
//   }

//   // Helper function to set the markers on the map using JSON Place results
//   void _setMarkers(List<dynamic> locations) {
//     _markers.clear();
//     for (var result in locations) {
//       final lat = result['geometry']['location']['lat'];
//       final lng = result['geometry']['location']['lng'];
//       final name = result['name'];
//       final vicinity = result['vicinity'];

//       _markers.add(
//         Marker(
//           markerId: MarkerId(name),
//           position: LatLng(lat, lng),
//           infoWindow: InfoWindow(
//             title: name,
//             snippet: vicinity ?? 'Aquarium',
//           ),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         ),
//       );
//     }
//     setState(() {});
//   }

//   // Function to move the camera and search for nearby aquariums
//   Future<void> _searchLocation(String locationName) async {
//     // Basic check for API key
//     if (API_KEY == "AIzaSyByBAAPfSL1Uoo-C9XQFK8DloWl_iP4ZUA") {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//             content:
//                 Text('ERROR: Please replace API_KEY placeholder in code.')),
//       );
//       return;
//     }

//     try {
//       // 1. Convert Location Name to Coordinates (using Geocoding API)
//       List<Location> locations =
//           await locationFromAddress(locationName + ", Sri Lanka");

//       if (locations.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Location not found.')),
//         );
//         return;
//       }

//       Location firstLocation = locations.first;
//       LatLng newPosition =
//           LatLng(firstLocation.latitude, firstLocation.longitude);

//       // Animate the camera
//       if (mounted && _mapController != null) {
//         _mapController.animateCamera(
//           CameraUpdate.newCameraPosition(
//             CameraPosition(target: newPosition, zoom: 14.0),
//           ),
//         );
//       }

//       // 2. Search for Nearby Aquariums using Places API (Direct HTTP Call)
//       final baseUrl =
//           'https://maps.googleapis.com/maps/api/place/nearbysearch/json';
//       final locationString = "${newPosition.latitude},${newPosition.longitude}";

//       // Construct the URI with the location, radius (5km), type, and key
//       final uri = Uri.parse(
//           '$baseUrl?location=$locationString&radius=5000&type=store&keyword=aquarium|fish shop|pet shop&key=$API_KEY');

//       // Get necessary headers (Fixes the undefined getter 'get' error)
//       final headers = await GoogleApiHeaders().getHeaders();

//       // Execute the HTTP GET request (Fixes the undefined name 'response' error)
//       final response = await http.get(uri, headers: headers);

//       if (response.statusCode != 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content:
//                   Text('Network error: Status code ${response.statusCode}')),
//         );
//         return;
//       }

//       final jsonResponse = json.decode(response.body);

//       // 3. Update Markers with Search Results
//       if (jsonResponse['status'] == 'OK' && jsonResponse['results'] != null) {
//         _setMarkers(jsonResponse['results']);
//       } else {
//         _markers.clear();
//         setState(() {});
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content: Text(
//                   'No aquariums found near ${locationName}. API Status: ${jsonResponse['status']}')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error during search: $e')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Nearby Aquariums'),
//         backgroundColor: Colors.green,
//       ),
//       body: Stack(
//         children: <Widget>[
//           // 1. Google Map Widget
//           GoogleMap(
//             mapType: MapType.normal,
//             initialCameraPosition: _initialCameraPosition,
//             onMapCreated: (GoogleMapController controller) {
//               _mapController = controller;
//               _searchLocation(_searchController.text);
//             },
//             markers: _markers, // Display the dynamic markers
//             myLocationEnabled: true,
//             zoomControlsEnabled: true,
//           ),

//           // 2. Search Bar
//           Positioned(
//             top: 10.0,
//             left: 10.0,
//             right: 10.0,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 15.0),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(30.0),
//                 boxShadow: const [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 5.0,
//                     offset: Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: TextField(
//                 controller: _searchController,
//                 decoration: InputDecoration(
//                   hintText: 'Enter Location (e.g., Galle, Colombo)',
//                   border: InputBorder.none,
//                   icon: const Icon(Icons.location_on, color: Colors.green),
//                   suffixIcon: IconButton(
//                     icon: const Icon(Icons.search),
//                     onPressed: () {
//                       _searchLocation(_searchController.text);
//                     },
//                   ),
//                 ),
//                 onSubmitted: _searchLocation,
//               ),
//             ),
//           ),

//           // 3. Back and Exit Buttons
//           Positioned(
//             bottom: 20.0,
//             left: 20.0,
//             right: 20.0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: <Widget>[
//                 // Back Button
//                 SizedBox(
//                   width: 100,
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white,
//                     ),
//                     child: const Text('Back'),
//                   ),
//                 ),
//                 // Exit Button
//                 SizedBox(
//                   width: 100,
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.of(context)
//                         .popUntil((route) => route.isFirst),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red,
//                       foregroundColor: Colors.white,
//                     ),
//                     child: const Text('Exit'),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// lib/nearby_aquarium_screen.dart (HARDCODED VERSION)

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';

class NearbyAquariumScreen extends StatefulWidget {
  const NearbyAquariumScreen({super.key});

  @override
  State<NearbyAquariumScreen> createState() => _NearbyAquariumScreenState();
}

class _NearbyAquariumScreenState extends State<NearbyAquariumScreen> {
  // Default camera position focused on Colombo, Sri Lanka
  static const CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(6.9271, 79.8612),
    zoom: 12.0,
  );

  // Hardcoded list of prominent aquarium/fish shop locations in Southern and Western Provinces
  final List<Map<String, dynamic>> _fixedAquariumLocations = const [
    {
      'name': 'The Fizzy Aqua',
      'lat': 6.0406332,
      'lon': 80.2431734,
      'address': 'Galle'
    },
    {
      'name': 'National Maritime Museum',
      'lat': 6.02796,
      'lon': 80.21813,
      'address': 'Galle Fort'
    },
    {
      'name': 'Ima Aquarium',
      'lat': 6.161494,
      'lon': 80.180264,
      'address': 'Baddegama'
    },
    {
      'name': 'SAHASKA AQUARIUM',
      'lat': 5.96802,
      'lon': 80.42878,
      'address': 'Weligama (Matara)'
    },
    {
      'name': 'Randika Aquarium',
      'lat': 6.890,
      'lon': 79.870,
      'address': 'Colombo'
    },
    {
      'name': 'A-Z Fish Store',
      'lat': 6.9271,
      'lon': 79.8612,
      'address': 'Colombo'
    },
  ];

  late GoogleMapController _mapController;
  final Set<Marker> _markers = {};
  final TextEditingController _searchController =
      TextEditingController(text: 'Colombo');

  @override
  void initState() {
    super.initState();
    // No search call here to prevent LateInitializationError
  }

  // Helper function to set the markers using the fixed list
  void _setFixedMarkers() {
    _markers.clear();
    for (var loc in _fixedAquariumLocations) {
      _markers.add(
        Marker(
          markerId: MarkerId(loc['name'] as String),
          position: LatLng(loc['lat'] as double, loc['lon'] as double),
          infoWindow: InfoWindow(
            title: loc['name'] as String,
            snippet: loc['address'] as String,
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    }
    setState(() {});
  }

  // Function to move the camera based on the search input
  Future<void> _searchLocation(String locationName) async {
    try {
      // 1. Convert Location Name to Coordinates (using Geocoding API)
      List<Location> locations =
          await locationFromAddress(locationName + ", Sri Lanka");

      if (locations.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location not found.')),
        );
        return;
      }

      Location firstLocation = locations.first;
      LatLng newPosition =
          LatLng(firstLocation.latitude, firstLocation.longitude);

      // Animate the camera
      if (mounted) {
        _mapController.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: newPosition, zoom: 14.0),
          ),
        );
      }

      // Since we are hardcoding, we just keep the same markers and move the camera.
      // In a real app, you would filter markers here based on proximity.

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Map moved to ${locationName}. Markers are fixed.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error during search: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Aquariums (Fixed Data)'),
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: <Widget>[
          // 1. Google Map Widget
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _initialCameraPosition,
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
              // Set the fixed markers when the map is created
              _setFixedMarkers();
              // Set initial camera position based on the initial search text
              _searchLocation(_searchController.text);
            },
            markers: _markers, // Display the hardcoded markers
            myLocationEnabled: true,
            zoomControlsEnabled: true,
          ),

          // 2. Search Bar
          Positioned(
            top: 10.0,
            left: 10.0,
            right: 10.0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30.0),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 5.0,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Enter Location (e.g., Galle, Matara)',
                  border: InputBorder.none,
                  icon: const Icon(Icons.location_on, color: Colors.green),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      _searchLocation(_searchController.text);
                    },
                  ),
                ),
                onSubmitted: _searchLocation,
              ),
            ),
          ),

          // 3. Back and Exit Buttons
          Positioned(
            bottom: 20.0,
            left: 20.0,
            right: 20.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                // Back Button
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Back'),
                  ),
                ),
                // Exit Button
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context)
                        .popUntil((route) => route.isFirst),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Exit'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
