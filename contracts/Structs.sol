// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract StructLearning{
    struct Student{
        string name;
        uint age;
        string dept;
        string reg_number;
        bool active;
    }

    Student public  student;

    //mapping uses student's name to get student record
    mapping(string => Student) public  student_record;

    function set_student(string memory _name, uint256 _age, string memory dept, string memory reg_number, bool _active) public {
        student_record[_name] = Student(_name, _age, dept, reg_number, _active);
    }

    function getStudent() public view returns(string memory, uint, bool) {
        return (student.name, student.age,student.active);
    }

    //modifies student name
    function editName(string memory old_name, string memory new_name) private   {
        student_record[old_name].name = new_name;
    }
    //modifies student name in the mapping changing the value name entirely
    function editNameMap(string memory old_name, string memory new_name) private   {
        student_record[new_name] = Student(new_name, student_record[old_name].age, student_record[old_name].dept,
        student_record[old_name].reg_number, student_record[old_name].active);
        delete student_record[old_name];
    }

    //function deletes student record
}