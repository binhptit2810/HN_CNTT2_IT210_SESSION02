package org.example.session02.bai04.model;

import java.math.BigDecimal;

public class EventItem {
    private final long id;
    private final String name;
    private final String eventDate;
    private final BigDecimal price;
    private final int remainingTickets;

    public EventItem(long id, String name, String eventDate, BigDecimal price, int remainingTickets) {
        this.id = id;
        this.name = name;
        this.eventDate = eventDate;
        this.price = price;
        this.remainingTickets = remainingTickets;
    }

    public long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getEventDate() {
        return eventDate;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public int getRemainingTickets() {
        return remainingTickets;
    }
}

