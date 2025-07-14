// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract ReviewWorks {
    struct  Student {
        string name;
        string department;
        uint age;
        uint matric_no;
    }

    Student public student;

    mapping (string => Student) public student_record;

    function set_student(string memory name,string memory department, uint age, uint matric_no) public {
        student_record[name] = Student(name, department, age, matric_no);
    }

    function get_student_right(string memory name) public view returns (string memory, string memory,uint) {
        return(student_record[name].name,student_record[name].department, student_record[name].age);
    }

    // function get_student_wrong() public view returns (string memory, string memory,uint) {
    //     return(student.name,student.department, student.age);
    // }

    function edit_student(string memory name, string memory _name) public {
        student_record[name].name = _name;
    }

    function edit_student_key(string memory old_key, string memory new_key) public {
        student_record[new_key] = Student (
           student_record[old_key].name, 
            student_record[old_key].department, 
            student_record[old_key].age, 
            student_record[old_key].matric_no
            );
        delete student_record[old_key];
    }
    
}