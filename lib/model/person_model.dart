class PersonModel {
  final String name;
  final double age;
  final double classs;
  PersonModel({required this.name, required this.age, this.classs = 3});
  static List<PersonModel> people = [PersonModel(name: 'Scheeza', age: 21),
  PersonModel(name: 'Alishba', age: 23),
  PersonModel(name: 'Fatima', age: 22)];
}
