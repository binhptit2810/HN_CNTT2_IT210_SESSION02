package org.example.session02.bai05.controller;

import org.example.session02.bai05.exception.EmployeeNotFoundException;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(Exception.class)
    public String handleException(Exception exception, Model model) {
        if (exception instanceof EmployeeNotFoundException employeeNotFoundException) {
            model.addAttribute("errorMessage",
                    "Nhan vien [" + employeeNotFoundException.getEmployeeCode() + "] khong ton tai trong he thong");
            return "error";
        }

        model.addAttribute("errorMessage", "Da xay ra loi ngoai du kien. Vui long thu lai sau.");
        return "error";
    }
}

