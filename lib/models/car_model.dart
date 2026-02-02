class CarTaskModel {
  int? id;
  String taskName;
  int isDone;

  CarTaskModel({this.id, required this.taskName, this.isDone = 0});

  factory CarTaskModel.fromMap(Map<String, dynamic> json) => CarTaskModel(
    id: json['id'],
    taskName: json['taskName'],
    isDone: json['isDone'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'taskName': taskName,
    'isDone': isDone,
  };
}