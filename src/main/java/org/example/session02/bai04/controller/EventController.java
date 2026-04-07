package org.example.session02.bai04.controller;

import org.example.session02.bai04.model.EventItem;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import java.math.BigDecimal;
import java.util.List;
import java.util.Locale;
import java.util.stream.Collectors;

@Controller
public class EventController {

    private static final List<EventItem> EVENTS = List.of(
            new EventItem(1L, "Spring Framework", "12/04/2026", new BigDecimal("1500000"), 25),
            new EventItem(2L, "Java Web Bootcamp", "22/04/2026", new BigDecimal("0"), 120),
            new EventItem(3L, "Cloud Native Day", "29/04/2026", new BigDecimal("890000"), 8),
            new EventItem(4L, "Security <b>Workshop\"", "04/05/2026", new BigDecimal("1250000"), 0)
    );

    @GetMapping("/events/search")
    public String search(@RequestParam(name = "keyword", defaultValue = "") String keyword, Model model) {
        String normalizedKeyword = keyword.trim().toLowerCase(Locale.ROOT);

        List<EventItem> filteredEvents = EVENTS.stream()
                .filter(event -> normalizedKeyword.isEmpty()
                        || event.getName().toLowerCase(Locale.ROOT).contains(normalizedKeyword))
                .collect(Collectors.toList());

        model.addAttribute("keyword", keyword);
        model.addAttribute("events", filteredEvents);
        return "events/search";
    }

    @GetMapping("/events/{id}/book")
    public String bookTicket(@PathVariable("id") long eventId) {
        // Keep booking flow simple for this exercise and redirect back to search page.
        return "redirect:/events/search";
    }
}


