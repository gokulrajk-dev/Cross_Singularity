class HomeCubitState {
  final int selectedIndex;
  final List<String> pageTitles;

  HomeCubitState({
    this.selectedIndex = 0,
    this.pageTitles = const [
      'Overview',
      'Attendance Log',
      'Attendance Record',
      'Timetable',
      'Subjects',
      'Profile',
    ],
  });
}
