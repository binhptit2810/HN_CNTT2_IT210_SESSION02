package org.example.session02.bai05.model;

import java.math.BigDecimal;
import java.util.Date;

public class Employee {
    private final String code;
    private final String fullName;
    private final String department;
    private final BigDecimal salary;
    private final Date joinDate;
    private final String status;

    public Employee(String code, String fullName, String department, BigDecimal salary, Date joinDate, String status) {
        this.code = code;
        this.fullName = fullName;
        this.department = department;
        this.salary = salary;
        this.joinDate = joinDate;
        this.status = status;
    }

    public String getCode() {
        return code;
    }

    public String getFullName() {
        return fullName;
    }

    public String getDepartment() {
        return department;
    }

    public BigDecimal getSalary() {
        return salary;
    }

    public Date getJoinDate() {
        return joinDate;
    }

    public String getStatus() {
        return status;
    }
}

