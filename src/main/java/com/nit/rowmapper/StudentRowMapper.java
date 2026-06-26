package com.nit.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.nit.model.Student;

public class StudentRowMapper implements RowMapper<Student>
{

    @Override
    public Student mapRow(ResultSet rs, int rowNum) throws SQLException
    {
        Student student = new Student();

        student.setId(rs.getInt("id"));
        student.setName(rs.getString("name"));
        student.setFatherName(rs.getString("father_name"));
        student.setMotherName(rs.getString("mother_name"));
        student.setEmail(rs.getString("email"));
        student.setMobile(rs.getString("mobile"));

        if (rs.getDate("dob") != null)
        {
            student.setDob(rs.getDate("dob").toLocalDate());
        }

        student.setGender(rs.getString("gender"));
        student.setCourse(rs.getString("course"));
        student.setQualification(rs.getString("qualification"));
        student.setPercentage(rs.getDouble("percentage"));
        student.setAddress(rs.getString("address"));
        student.setCity(rs.getString("city"));
        student.setState(rs.getString("state"));
        student.setPincode(rs.getString("pincode"));
        student.setAdmissionStatus(rs.getString("admission_status"));

        if (rs.getDate("admission_date") != null)
        {
            student.setAdmissionDate(rs.getDate("admission_date").toLocalDate());
        }

        return student;
    }

}