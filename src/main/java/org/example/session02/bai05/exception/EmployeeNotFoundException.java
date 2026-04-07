package org.example.session02.bai05.exception;

public class EmployeeNotFoundException extends RuntimeException {
    private final String employeeCode;

    public EmployeeNotFoundException(String employeeCode) {
        super("Employee not found: " + employeeCode);
        this.employeeCode = employeeCode;
    }

    public String getEmployeeCode() {
        return employeeCode;
    }
}

