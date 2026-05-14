package com.jsp.jspdemo.controller;

import java.util.Arrays;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.jsp.jspdemo.model.Student;

@Controller
public class HomeController {

	//Send simple data using Model
    @GetMapping("/home")
    public String home(Model model) {
    	model.addAttribute("name", "pragtai");
    	model.addAttribute("surname", "divate");
    	model.addAttribute("city", "Mumbai");
        return "home";
    }
    
    //Example 2: Send object using Model
    @GetMapping("/student")
    public String student(Model model) {
    	Student student = new Student();
    	student.setRollno(1);
    	student.setName("PRAGTAI DIVATE");
    	student.setCity("Mumbai");
    	model.addAttribute("student", student);
		return "student";
    	
    }
    //Example 3: Send List using Model (JSTL)
    @GetMapping("/list")
    public String list(Model model) {
    	List<String> names = Arrays.asList("NITESH","PRAVIN","PRAGATI");
    	model.addAttribute("namesList", names);
		return "list";
    }
}