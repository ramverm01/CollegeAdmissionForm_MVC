package com.nit.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.nit.model.Course;
import com.nit.service.CourseService;

@Controller
public class CourseController
{

    @Autowired
    private CourseService courseService;

    // Open Course List
    @GetMapping("/courses")
    public String getAllCourses(Model model)
    {
        List<Course> courseList = courseService.getAllCourses();

        model.addAttribute("courses", courseList);

        return "courseList";
    }

    // Open Add Course Page
    @GetMapping("/addCourse")
    public String addCoursePage(Model model)
    {
        model.addAttribute("course", new Course());

        return "addCourse";
    }

    // Save Course
    @PostMapping("/saveCourse")
    public String saveCourse(@ModelAttribute("course") Course course)
    {
        courseService.saveCourse(course);

        return "redirect:/courses";
    }

    // View Course
    @GetMapping("/viewCourse/{id}")
    public String viewCourse(@PathVariable int id, Model model)
    {
        Course course = courseService.getCourseById(id);

        model.addAttribute("course", course);

        return "viewCourse";
    }

    // Open Update Course Page
    @GetMapping("/editCourse/{id}")
    public String editCourse(@PathVariable int id, Model model)
    {
        Course course = courseService.getCourseById(id);

        model.addAttribute("course", course);

        return "updateCourse";
    }

    // Update Course
    @PostMapping("/updateCourse")
    public String updateCourse(@ModelAttribute("course") Course course)
    {
        courseService.updateCourse(course);

        return "redirect:/courses";
    }

    // Delete Course
    @GetMapping("/deleteCourse/{id}")
    public String deleteCourse(@PathVariable int id)
    {
        courseService.deleteCourse(id);

        return "redirect:/courses";
    }

}