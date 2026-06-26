package com.nit.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nit.dao.CourseDAO;
import com.nit.model.Course;

@Service
public class CourseServiceImpl implements CourseService
{

    @Autowired
    private CourseDAO courseDAO;

    // Save Course
    @Override
    public int saveCourse(Course course)
    {
        return courseDAO.saveCourse(course);
    }

    // Get All Courses
    @Override
    public List<Course> getAllCourses()
    {
        return courseDAO.getAllCourses();
    }

    // Get Course By ID
    @Override
    public Course getCourseById(int id)
    {
        return courseDAO.getCourseById(id);
    }

    // Update Course
    @Override
    public int updateCourse(Course course)
    {
        return courseDAO.updateCourse(course);
    }

    // Delete Course
    @Override
    public int deleteCourse(int id)
    {
        return courseDAO.deleteCourse(id);
    }

}