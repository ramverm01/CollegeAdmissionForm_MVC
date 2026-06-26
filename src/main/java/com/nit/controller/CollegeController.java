package com.nit.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nit.model.Student;
import com.nit.service.CollegeService;

@Controller
public class CollegeController
{

    @Autowired
    private CollegeService collegeService;

    // Redirect Default URL
    @GetMapping("/")
    public String index()
    {
        return "redirect:/home";
    }

    // Home Page
    @GetMapping("/home")
    public String homePage()
    {
        return "index";
    }
    
 // Dashboard
    @GetMapping("/dashboard")
    public String dashboard(Model model)
    {
        model.addAttribute("totalStudents",
                collegeService.getAllStudents().size());

        return "dashboard";
    }

    // Open Admission Form
    @GetMapping("/admission")
    public String admissionPage(Model model)
    {
        model.addAttribute("student", new Student());
        return "admission";
    }

    // Save Student
    @PostMapping("/saveStudent")
    public String saveStudent(@ModelAttribute("student") Student student, Model model)
    {
        int result = collegeService.saveStudent(student);

        if (result > 0)
        {
            model.addAttribute("msg", "Congratulations! Admission Submitted Successfully.");
        }
        else
        {
            model.addAttribute("msg", "Admission Failed! Please try again.");
        }

        return "submit";
    }

    // Display All Students
    @GetMapping("/students")
    public String getAllStudents(Model model)
    {
        List<Student> studentList = collegeService.getAllStudents();
        model.addAttribute("students", studentList);

        return "studentList";
    }
    
 // Search Students
    @GetMapping("/searchStudent")
    public String searchStudent(
            @RequestParam("keyword") String keyword,
            Model model)
    {
        List<Student> studentList = collegeService.searchStudents(keyword);

        model.addAttribute("students", studentList);

        return "studentList";
    }

    // Open Update Form
    @GetMapping("/edit/{id}")
    public String editStudent(@PathVariable("id") int id, Model model)
    {
        Student student = collegeService.getStudentById(id);
        model.addAttribute("student", student);

        return "updateStudent";
    }

    //Update Student
    @PostMapping("/updateStudent")
    public String updateStudent(@ModelAttribute("student") Student student)
    {
        System.out.println(student);

        collegeService.updateStudent(student);

        return "redirect:/students";
    }

    // Delete Student
    @GetMapping("/delete/{id}")
    public String deleteStudent(@PathVariable("id") int id)
    {
        collegeService.deleteStudent(id);

        return "redirect:/students";
    }

}