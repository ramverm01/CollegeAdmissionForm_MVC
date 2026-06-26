package com.nit.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nit.dao.CollegeDAO;
import com.nit.model.Student;

@Service
public class CollegeServiceImpl implements CollegeService
{

    @Autowired
    private CollegeDAO collegeDAO;

    // Save Student
    @Override
    public int saveStudent(Student student)
    {
        return collegeDAO.saveStudent(student);
    }

    // Get All Students
    @Override
    public List<Student> getAllStudents()
    {
        return collegeDAO.getAllStudents();
    }

    // Get Student By Id
    @Override
    public Student getStudentById(int id)
    {
        return collegeDAO.getStudentById(id);
    }

    // Update Student
    @Override
    public int updateStudent(Student student)
    {
        return collegeDAO.updateStudent(student);
    }

    // Delete Student
    @Override
    public int deleteStudent(int id)
    {
        return collegeDAO.deleteStudent(id);
    }
    
 // Search Student
    @Override
    public List<Student> searchStudents(String keyword)
    {
        return collegeDAO.searchStudents(keyword);
    }

}