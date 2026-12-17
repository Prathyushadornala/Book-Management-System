
package com.bookmanagement.model;

import java.math.BigDecimal;

public class Book {

    private int id;
    private String bookName;
    private String author;
    private BigDecimal price;
    private String category;
    private String availability;

    public Book() {
    }

    public Book(String bookName, String author,
                BigDecimal price, String category,
                String availability) {

        this.bookName = bookName;
        this.author = author;
        this.price = price;
        this.category = category;
        this.availability = availability;
    }

    public Book(int id, String bookName, String author,
                BigDecimal price, String category,
                String availability) {

        this.id = id;
        this.bookName = bookName;
        this.author = author;
        this.price = price;
        this.category = category;
        this.availability = availability;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getBookName() {
        return bookName;
    }

    public void setBookName(String bookName) {
        this.bookName = bookName;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getAvailability() {
        return availability;
    }

    public void setAvailability(String availability) {
        this.availability = availability;
    }
}
