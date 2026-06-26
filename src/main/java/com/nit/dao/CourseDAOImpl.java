package com.nit.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nit.model.Course;
import com.nit.rowmapper.CourseRowMapper;

@Repository
public class CourseDAOImpl implements CourseDAO
{

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Save Course
    @Override
    public int saveCourse(Course course)
    {
        String sql = "INSERT INTO course(course_name,duration,fees,total_seats,available_seats,eligibility,status) VALUES(?,?,?,?,?,?,?)";

        return jdbcTemplate.update(
                sql,
                course.getCourseName(),
                course.getDuration(),
                course.getFees(),
                course.getTotalSeats(),
                course.getAvailableSeats(),
                course.getEligibility(),
                course.getStatus());
    }

    // Get All Courses
    @Override
    public List<Course> getAllCourses()
    {
        String sql = "SELECT * FROM course";

        return jdbcTemplate.query(sql, new CourseRowMapper());
    }

    // Get Course By ID
    @Override
    public Course getCourseById(int id)
    {
        String sql = "SELECT * FROM course WHERE id=?";

        return jdbcTemplate.queryForObject(sql, new CourseRowMapper(), id);
    }

    // Update Course
    @Override
    public int updateCourse(Course course)
    {
        String sql = "UPDATE course SET course_name=?,duration=?,fees=?,total_seats=?,available_seats=?,eligibility=?,status=? WHERE id=?";

        return jdbcTemplate.update(
                sql,
                course.getCourseName(),
                course.getDuration(),
                course.getFees(),
                course.getTotalSeats(),
                course.getAvailableSeats(),
                course.getEligibility(),
                course.getStatus(),
                course.getId());
    }

    // Delete Course
    @Override
    public int deleteCourse(int id)
    {
        String sql = "DELETE FROM course WHERE id=?";

        return jdbcTemplate.update(sql, id);
    }

}