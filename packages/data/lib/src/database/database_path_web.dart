/// Web review builds keep the database in memory, so there is no file path.
Future<Never> activityDatabaseFile() {
  throw UnsupportedError('activity.db is stored in memory on web');
}
