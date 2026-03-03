class Leader {

  int? id;
  String name;
  String department;

  Leader({
    this.id,
    required this.name,
    required this.department
  });

  Map<String, dynamic> toMap() {

    return {
      "id": id,
      "name": name,
      "department": department
    };
  }

  factory Leader.fromMap(Map<String, dynamic> map) {

    return Leader(
        id: map["id"],
        name: map["name"],
        department: map["department"]
    );
  }
}