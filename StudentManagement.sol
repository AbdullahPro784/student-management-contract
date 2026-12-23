// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {

    // Details of one student
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    // id => student details
    mapping(uint => Student) private students;

    // id => true if that student has been added
    mapping(uint => bool) private studentExists;

    event StudentAdded(uint id, string name);
    event StudentUpdated(uint id, string name);

    // Add a new student
    function addStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(!studentExists[_id], "Student already exists");
        require(bytes(_name).length > 0, "Name is required");
        require(_age > 0, "Age must be greater than 0");
        require(bytes(_department).length > 0, "Department is required");

        students[_id] = Student(_id, _name, _age, _department);
        studentExists[_id] = true;

        emit StudentAdded(_id, _name);
    }

    // Update an existing student
    function updateStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(studentExists[_id], "Student does not exist");
        require(bytes(_name).length > 0, "Name is required");
        require(_age > 0, "Age must be greater than 0");
        require(bytes(_department).length > 0, "Department is required");

        students[_id] = Student(_id, _name, _age, _department);

        emit StudentUpdated(_id, _name);
    }

    // Retrieve a student's data
    function getStudent(uint _id) public view returns (uint id, string memory name, uint age, string memory department) {
        require(studentExists[_id], "Student does not exist");

        Student memory s = students[_id];
        return (s.id, s.name, s.age, s.department);
    }
}