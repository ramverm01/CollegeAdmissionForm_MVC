package com.nit.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.nit.model.Course;

public class CourseRowMapper implements RowMapper<Course>
{

    @Override
    public Course mapRow(ResultSet rs, int rowNum) throws SQLException
    {
        Course course = new Course();

        course.setId(rs.getInt("id"));
        course.setCourseName(rs.getString("course_name"));
        course.setDuration(rs.getString("duration"));
        course.setFees(rs.getDouble("fees"));
        course.setTotalSeats(rs.getInt("total_seats"));
        course.setAvailableSeats(rs.getInt("available_seats"));
        course.setEligibility(rs.getString("eligibility"));
        course.setStatus(rs.getString("status"));

        return course;
    }

}