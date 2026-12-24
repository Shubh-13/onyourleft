/// Display conversions. Domain math stays in SI units.

const double metersPerKilometer = 1000;
const double metersPerMile = 1609.344;
const double feetPerMeter = 3.280839895;
const double metersPerFoot = 0.3048;

enum UnitSystem { metric, imperial }

double metersToKilometers(double meters) => meters / metersPerKilometer;

double kilometersToMeters(double kilometers) => kilometers * metersPerKilometer;

double metersToMiles(double meters) => meters / metersPerMile;

double milesToMeters(double miles) => miles * metersPerMile;

double metersToFeet(double meters) => meters * feetPerMeter;

double feetToMeters(double feet) => feet * metersPerFoot;

/// Converts seconds-per-kilometer pace to seconds per mile.
double paceSecPerKmToSecPerMile(double secPerKm) =>
    secPerKm * metersPerMile / metersPerKilometer;

/// Converts seconds-per-mile pace to seconds per kilometer.
double paceSecPerMileToSecPerKm(double secPerMile) =>
    secPerMile * metersPerKilometer / metersPerMile;

double displayDistanceMeters(double meters, UnitSystem units) {
  return switch (units) {
    UnitSystem.metric => metersToKilometers(meters),
    UnitSystem.imperial => metersToMiles(meters),
  };
}

double displayElevationMeters(double meters, UnitSystem units) {
  return switch (units) {
    UnitSystem.metric => meters,
    UnitSystem.imperial => metersToFeet(meters),
  };
}

double? displayPaceSecPerKm(double? secPerKm, UnitSystem units) {
  if (secPerKm == null) {
    return null;
  }
  return switch (units) {
    UnitSystem.metric => secPerKm,
    UnitSystem.imperial => paceSecPerKmToSecPerMile(secPerKm),
  };
}
