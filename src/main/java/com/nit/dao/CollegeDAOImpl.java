package com.nit.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nit.model.Student;
import com.nit.rowmapper.StudentRowMapper;

@Repository
public class CollegeDAOImpl implements CollegeDAO
{

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Save Student
    @Override
    public int saveStudent(Student student)
    {
        String sql = "INSERT INTO student(name,father_name,mother_name,email,mobile,dob,gender,course,qualification,percentage,address,city,state,pincode,admission_status,admission_date) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

        return jdbcTemplate.update(
                sql,
                student.getName(),
                student.getFatherName(),
                student.getMotherName(),
                student.getEmail(),
                student.getMobile(),
                student.getDob(),
                student.getGender(),
                student.getCourse(),
                student.getQualification(),
                student.getPercentage(),
                student.getAddress(),
                student.getCity(),
                student.getState(),
                student.getPincode(),
                student.getAdmissionStatus(),
                student.getAdmissionDate());
    }

    // Get All Students
    @Override
    public List<Student> getAllStudents()
    {
        String sql = "SELECT * FROM student";
        return jdbcTemplate.query(sql, new StudentRowMapper());
    }

    // Get Student By Id
    @Override
    public Student getStudentById(int id)
    {
        String sql = "SELECT * FROM student WHERE id=?";
        return jdbcTemplate.queryForObject(sql, new StudentRowMapper(), id);
    }

    // Update Student
    @Override
    public int updateStudent(Student student)
    {
        String sql = "UPDATE student SET name=?,father_name=?,mother_name=?,email=?,mobile=?,dob=?,gender=?,course=?,qualification=?,percentage=?,address=?,city=?,state=?,pincode=?,admission_status=?,admission_date=? WHERE id=?";

        return jdbcTemplate.update(
                sql,
                student.getName(),
                student.getFatherName(),
                student.getMotherName(),
                student.getEmail(),
                student.getMobile(),
                student.getDob(),
                student.getGender(),
                student.getCourse(),
                student.getQualification(),
                student.getPercentage(),
                student.getAddress(),
                student.getCity(),
                student.getState(),
                student.getPincode(),
                student.getAdmissionStatus(),
                student.getAdmissionDate(),
                student.getId());
    }

    // Delete Student
    @Override
    public int deleteStudent(int id)
    {
        String sql = "DELETE FROM student WHERE id=?";
        return jdbcTemplate.update(sql, id);
    }
    
 // Search Student
    @Override
    public List<Student> searchStudents(String keyword)
    {
        String sql = "SELECT * FROM student WHERE "
                   + "name LIKE ? OR "
                   + "email LIKE ? OR "
                   + "mobile LIKE ? OR "
                   + "course LIKE ?";

        String searchKey = "%" + keyword + "%";

        return jdbcTemplate.query(
                sql,
                new StudentRowMapper(),
                searchKey,
                searchKey,
                searchKey,
                searchKey);
    }

}