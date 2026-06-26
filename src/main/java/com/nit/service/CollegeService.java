package com.nit.service;

import java.util.List;

import com.nit.model.Student;

public interface CollegeService
{
    // Save Student
    public int saveStudent(Student student);

    // Get All Students
    public List<Student> getAllStudents();

    // Get Student By Id
    public Student getStudentById(int id);

    // Update Student
    public int updateStudent(Student student);

    // Delete Student
    public int deleteStudent(int id);
    
 // Search Student
    List<Student> searchStudents(String keyword);
}