package com.jsp.jspdemo.controller;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jsp.jspdemo.model.Employee;

@Controller
public class EmployeeCurdOperation {
	List<Employee> empList = new ArrayList<>();
	
	@GetMapping("/employeeCurdFormList")
	public String getEmployeeDetails(Model model) {
		model.addAttribute("employees", empList);
		return "employeeCurdFormList";
	}
	@PostMapping("/saveEmployeeCurd")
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
        return "employeeCurdFormList";
    }

    // DELETE EMPLOYEE
    @GetMapping("/deleteEmployee")
    public String deleteEmployee(@RequestParam String empno, Model model) {

        Iterator<Employee> itr = empList.iterator();
        while (itr.hasNext()) {
            Employee e = itr.next();
            if (e.getEmpno().equals(empno)) {
                itr.remove();
                break;
            }
        }
        //empList.removeIf(e -> e.getEmpno().equals(empno));

        model.addAttribute("employees", empList);
        model.addAttribute("successMsg", "Employee Deleted Successfully!");
        return "employeeCurdFormList";
    }

    // EDIT EMPLOYEE (Fetch data and show in form)
    @GetMapping("/editEmployee")
    public String editEmployee(@RequestParam String empno, Model model) {

        for (Employee e : empList) {
            if (e.getEmpno().equals(empno)) {
                model.addAttribute("editEmployee", e);
                break;
            }
        }

        model.addAttribute("employees", empList);
        return "employeeCurdFormList";
    }

    // UPDATE EMPLOYEE
    @PostMapping("/updateEmployee")
    public String updateEmployee(@RequestParam String empno,
                                 @RequestParam String empname,
                                 @RequestParam String empcity,
                                 Model model) {

        for (Employee e : empList) {
            if (e.getEmpno().equals(empno)) {
                e.setEmpname(empname);
                e.setEmpcity(empcity);
                break;
            }
        }

        model.addAttribute("employees", empList);
        model.addAttribute("successMsg", "Employee Updated Successfully!");
        return "employeeCurdFormList";
    }
}
