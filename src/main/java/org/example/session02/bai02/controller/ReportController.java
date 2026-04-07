package org.example.session02.bai02.controller;

import org.example.session02.bai02.model.StudentReport;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
import java.util.List;
import java.util.Locale;
import java.util.stream.Collectors;

@Controller
public class ReportController {

    private static final List<StudentReport> REPORTS = List.of(
            new StudentReport("SV001", "Nguyen An", "Java Web", 9.1),
            new StudentReport("SV002", "Tran Binh", "Database", 7.8),
            new StudentReport("SV003", "Le Chi", "Spring MVC", 5.9),
            new StudentReport("SV004", "Pham Dung", "Algorithms", 3.7)
    );

    @GetMapping("/report")
    public String report(@RequestParam(name = "keyword", defaultValue = "") String keyword, Model model) {
        String normalizedKeyword = keyword.trim().toLowerCase(Locale.ROOT);

        List<StudentReport> filteredReports = REPORTS.stream().filter(item -> normalizedKeyword.isEmpty() || item.getStudentName().toLowerCase(Locale.ROOT).contains(normalizedKeyword) || item.getSubject().toLowerCase(Locale.ROOT).contains(normalizedKeyword)).collect(Collectors.toList());

        model.addAttribute("reports", filteredReports);
        model.addAttribute("keyword", keyword);
        model.addAttribute("generatedAt", LocalDate.now());
        return "report";
    }
}

