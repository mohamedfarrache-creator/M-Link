import 'package:flutter/material.dart';

enum MachineStatus { ok, due, anomaly, pending }

class ChecklistItem {
  const ChecklistItem({
    required this.label,
    this.done = false,
  });

  final String label;
  final bool done;

  ChecklistItem copyWith({bool? done}) {
    return ChecklistItem(
      label: label,
      done: done ?? this.done,
    );
  }

  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      label: json['label'] as String,
      done: json['done'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'done': done,
    };
  }
}

class Machine {
  const Machine({
    required this.id,
    required this.name,
    required this.serial,
    required this.project,
    required this.site,
    required this.zone,
    required this.mapX,
    required this.mapY,
    required this.status,
    required this.nextKw,
    required this.machineType,
    required this.drsNumbers,
    required this.checklist,
  });

  final String id;
  final String name;
  final String serial;
  final String project;
  final String site;
  final String zone;
  final double mapX;
  final double mapY;
  final MachineStatus status;
  final int nextKw;
  final String machineType;
  final List<String> drsNumbers;
  final List<ChecklistItem> checklist;

  Color get statusColor {
    switch (status) {
      case MachineStatus.ok:
        return Colors.green;
      case MachineStatus.due:
        return Colors.red;
      case MachineStatus.anomaly:
        return Colors.orange;
      case MachineStatus.pending:
        return Colors.blue;
    }
  }

  String get statusLabel {
    switch (status) {
      case MachineStatus.ok:
        return 'OK';
      case MachineStatus.due:
        return 'Preventif en retard';
      case MachineStatus.anomaly:
        return 'Anomalie signalee';
      case MachineStatus.pending:
        return 'En attente';
    }
  }

  Machine copyWith({
    MachineStatus? status,
    int? nextKw,
    String? machineType,
    List<String>? drsNumbers,
    List<ChecklistItem>? checklist,
  }) {
    return Machine(
      id: id,
      name: name,
      serial: serial,
      project: project,
      site: site,
      zone: zone,
      mapX: mapX,
      mapY: mapY,
      status: status ?? this.status,
      nextKw: nextKw ?? this.nextKw,
      machineType: machineType ?? this.machineType,
      drsNumbers: drsNumbers ?? this.drsNumbers,
      checklist: checklist ?? this.checklist,
    );
  }

  factory Machine.fromJson(Map<String, dynamic> json) {
    return Machine(
      id: json['id'] as String,
      name: json['name'] as String,
      serial: json['serial'] as String,
      project: json['project'] as String,
      site: json['site'] as String,
      zone: json['zone'] as String,
      mapX: (json['mapX'] as num).toDouble(),
      mapY: (json['mapY'] as num).toDouble(),
      status: MachineStatus.values.firstWhere(
        (value) => value.name == json['status'],
        orElse: () => MachineStatus.pending,
      ),
      nextKw: json['nextKw'] as int,
      machineType: json['machineType'] as String? ?? 'EQUIPEMENT DE TEST',
      drsNumbers: (json['drsNumbers'] as List<dynamic>? ?? const <dynamic>[])
          .map((item) => item.toString())
          .toList(),
      checklist: (json['checklist'] as List<dynamic>)
          .map((item) => ChecklistItem.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'serial': serial,
      'project': project,
      'site': site,
      'zone': zone,
      'mapX': mapX,
      'mapY': mapY,
      'status': status.name,
      'nextKw': nextKw,
      'machineType': machineType,
      'drsNumbers': drsNumbers,
      'checklist': checklist.map((item) => item.toJson()).toList(),
    };
  }
}
