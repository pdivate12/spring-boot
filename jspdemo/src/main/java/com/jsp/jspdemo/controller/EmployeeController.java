package com.jsp.jspdemo.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jsp.jspdemo.model.Employee;

@Controller
public class EmployeeController {
	
	List<Employee> empList = new ArrayList<>();	
	@GetMapping("/employeeForm")
	public String employeeForm() {
		return "employeeForm";
	}
	
	@PostMapping("/saveEmployee")
	public String saveStudent(@RequestParam String empno, @RequestParam String empname, @RequestParam String empcity) {

		Employee employee = new Employee();
		employee.setEmpno(empno);
		employee.setEmpname(empname);
		employee.setEmpcity(empcity);
		empList.add(employee);
		return "redirect:/employeeList";
	}
	 @GetMapping("/employeeList")
	    public String studentList(Model model) {
	        model.addAttribute("employees", empList);
	        return "employeeList";
	    }
	 @GetMapping("/employeePage")
	 public String employeePage(Model model) {
	     model.addAttribute("employees", empList);
	     return "employeeFormList";
	 }

	 @GetMapping("/employeePageAdvance")
	 public String employeePage1(Model model) {
	     model.addAttribute("employees", empList);
	     return "employeeFormListAdvance";
	 }
	 
	 @PostMapping("/saveEmployeeDetails")
	 public String saveEmployee(@RequestParam String empno,
	                            @RequestParam String empname,
	                            @RequestParam String empcity,
	                            Model model) {

	     Employee employee = new Employee();
	     employee.setEmpno(empno);
	     employee.setEmpname(empname);
	     employee.setEmpcity(empcity);

	     empList.add(employee);

	     model.addAttribute("employees", empList);
	     model.addAttribute("successMsg", "Employee Saved Successfully!");

	     return "employeeFormListAdvance";   // returning same JSP page
	 }

}
