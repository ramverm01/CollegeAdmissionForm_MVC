package com.nit.service;

import java.util.List;

import com.nit.model.Course;

public interface CourseService
{
    // Save Course
    int saveCourse(Course course);

    // Get All Courses
    List<Course> getAllCourses();

    // Get Course By ID
    Course getCourseById(int id);

    // Update Course
    int updateCourse(Course course);

    // Delete Course
    int deleteCourse(int id);
}