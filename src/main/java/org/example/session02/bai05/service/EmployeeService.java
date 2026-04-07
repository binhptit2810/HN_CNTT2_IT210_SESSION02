package org.example.session02.bai05.service;

import org.example.session02.bai05.exception.EmployeeNotFoundException;
import org.example.session02.bai05.model.Employee;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.Calendar;
import java.util.List;

@Service
public class EmployeeService {

    private static final List<Employee> EMPLOYEES = List.of(
            new Employee("NV001", "Nguyen Thi Lan", "Ke toan", new BigDecimal("15000000"),
                    new Calendar.Builder().setDate(2020, Calendar.MARCH, 1).build().getTime(), "Dang lam"),
            new Employee("NV002", "Tran Van Hung", "Ky thuat", new BigDecimal("25000000"),
                    new Calendar.Builder().setDate(2019, Calendar.JULY, 15).build().getTime(), "Dang lam"),
            new Employee("NV003", "Le Minh Duc", "Kinh doanh", new BigDecimal("18500000"),
                    new Calendar.Builder().setDate(2021, Calendar.NOVEMBER, 20).build().getTime(), "Nghi phep"),
            new Employee("NV004", "Pham Thu Huong", "Ky thuat", new BigDecimal("22000000"),
                    new Calendar.Builder().setDate(2022, Calendar.JANUARY, 5).build().getTime(), "Dang lam"),
            new Employee("NV005", "Hoang Van Nam", "Ke toan", new BigDecimal("12000000"),
                    new Calendar.Builder().setDate(2023, Calendar.JUNE, 10).build().getTime(), "Thu viec")
    );

    public List<Employee> getAllEmployees() {
        return EMPLOYEES;
    }

    public Employee getByCode(String code) {
        return EMPLOYEES.stream()
                .filter(employee -> employee.getCode().equals(code))
                .findFirst()
                .orElseThrow(() -> new EmployeeNotFoundException(code));
    }

    public BigDecimal getTechnicalDepartmentTotalSalary() {
        return EMPLOYEES.stream()
                .filter(employee -> "Ky thuat".equals(employee.getDepartment()))
                .map(Employee::getSalary)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
}

