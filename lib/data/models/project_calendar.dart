class ProjectCalendar {
  const ProjectCalendar({
    required this.project,
    required this.sourceFile,
    required this.machineType,
    required this.drsNumbers,
  });

  final String project;
  final String sourceFile;
  final String machineType;
  final List<String> drsNumbers;
}
