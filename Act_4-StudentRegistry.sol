// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentRegistry {

    // Student struct
    struct Student {
        string name;
        uint age;
        bool enrolled;
    }

    // Array of students
    Student[] public students;

    // Add a new student
    function addStudent(string memory _name, uint _age, bool _enrolled) public {
        students.push(Student(_name, _age, _enrolled));
    }

    // Get a student by index
    function getStudent(uint index) public view returns (string memory, uint, bool) {
        Student memory s = students[index];
        return (s.name, s.age, s.enrolled);
    }

    // Get total number of students
    function getTotalStudents() public view returns (uint) {
        return students.length;
    }
}