package org.example.session02.bai03.model;

import java.math.BigDecimal;
import java.util.Date;

public class OrderItem {
    private final String orderCode;
    private final String productName;
    private final BigDecimal totalAmount;
    private final Date orderDate;

    public OrderItem(String orderCode, String productName, BigDecimal totalAmount, Date orderDate) {
        this.orderCode = orderCode;
        this.productName = productName;
        this.totalAmount = totalAmount;
        this.orderDate = orderDate;
    }

    public String getOrderCode() {
        return orderCode;
    }

    public String getProductName() {
        return productName;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public Date getOrderDate() {
        return orderDate;
    }
}

