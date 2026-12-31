/// Tautan rute Google Maps ke satu titik (PLAN-03 AT3-22).
///
/// Memakai URL universal `https://www.google.com/maps/dir/?api=1&destination=lat,lng`:
/// di Android dibuka langsung oleh app Google Maps bila terpasang, selain itu
/// di browser. Tanpa API server dan tanpa kunci. Koordinat tidak dicatat ke log.
Uri klDirectionsUri(num lat, num lng) => Uri.https(
  'www.google.com',
  '/maps/dir/',
  {'api': '1', 'destination': '$lat,$lng'},
);
