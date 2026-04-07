package org.example.session02.bai03.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.session02.bai03.model.OrderItem;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.math.BigDecimal;
import java.util.Calendar;
import java.util.List;

@Controller
public class OrderController {

    @GetMapping("/orders")
    public String orders(HttpServletRequest request, HttpServletResponse response, Model model) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }

        model.addAttribute("orders", buildSampleOrders());
        incrementGlobalViewCount(request.getServletContext());

        // Prevent browser from serving stale protected page after logout + Back button.
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        return "orders";
    }

    private void incrementGlobalViewCount(ServletContext application) {
        synchronized (application) {
            Integer count = (Integer) application.getAttribute("totalViewCount");
            if (count == null) {
                count = 0;
            }
            application.setAttribute("totalViewCount", count + 1);
        }
    }

    private List<OrderItem> buildSampleOrders() {
        return List.of(
                new OrderItem("OD001", "Laptop Asus", new BigDecimal("18500000"),
                        new Calendar.Builder().setDate(2026, Calendar.MARCH, 2).build().getTime()),
                new OrderItem("OD002", "Chuot Logitech", new BigDecimal("750000"),
                        new Calendar.Builder().setDate(2026, Calendar.MARCH, 4).build().getTime()),
                new OrderItem("OD003", "Ban phim co", new BigDecimal("1450000"),
                        new Calendar.Builder().setDate(2026, Calendar.MARCH, 5).build().getTime()),
                new OrderItem("OD004", "Man hinh 27 inch", new BigDecimal("6290000"),
                        new Calendar.Builder().setDate(2026, Calendar.MARCH, 6).build().getTime())
        );
    }
}

