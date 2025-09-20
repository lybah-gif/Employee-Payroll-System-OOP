class Employee{
  late String name;
  late int id;
  late int salary;

  Employee({required this.name, required this.id, required this.salary});

  void calculateSalary(){
    print("Salary: $salary");
  }
}
class Manager extends Employee{
  late int bonus;

  Manager({required String name,
    required int id,
    required int salary ,
    required this.bonus}) : super(id: id,name: name, salary: salary);
@override
  void calculateSalary(){
  print("***********Manager's Information**************");
    print("Name:   $name");
    print("ID:     $id");
    print("Salary: ${salary + bonus}");
  }
}
class Developer extends Employee{
  late int overtime;

  Developer({required String name,
    required int id,
    required int salary ,
    required this.overtime}) : super(id: id,name: name, salary: salary);
  @override
  void calculateSalary(){
    print("***********Developer's Information***********");
    print("Name:   $name");
    print("ID:     $id");
    print("Salary: ${salary + overtime}");
  }
}
void main(){
Manager ali = Manager(name: "ALi", id: 1, salary: 50000, bonus: 2500);
ali.calculateSalary();
Developer sara = Developer(name: "Sara", id: 2, salary: 70000, overtime: 5000);
sara.calculateSalary();
}