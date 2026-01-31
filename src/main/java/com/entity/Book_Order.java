/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.entity;

/**
 *
 * @author Admin
 
public class Book_Order {
    
    private int id;
    private String orderId;
    private String userName;
    private String email;
    private String phno;
    private String address;
    private String bookName;
    private String author;
    private String price;
    private String paymentType;
  
    public Book_Order(){
        super();
        
    }
    public String getBookName(){
        return bookName;
    }
    public void setBookName(String bookName){
        this.bookName=bookName;
    }
    public String getAuthor(){
       return author;
}
    public void setAuthor(String author){
        this.author=author;
    }
    public String getPrice(){
        return price;
    }
    public void setPrice(String price){
        this.price=price;
    }
    public String getOrderId(){
        return orderId;
    }
    public void setOrderId(String orderId){
        this.orderId=orderId;
    }
    public int getId(){
        return id;
    }
    public void setId(int id){
        this.id=id;
    }
    
    public String getUserName(){
        return userName;
    }
    public void setUserName(String userName){
        this.userName=userName;
    }
    
    public String getEmail(){
        return email;
    }
    public void setEmail(String email){
        this.email=email;
    }
    
    public String getPhno(){
        return phno;
    }
    public void setPhno(String phno){
        this.phno=phno;
    }
    
    public String getAddress(){
        return address;
    }
    public void setAddress(String address){
        this.address=address;
    }
    public String getPaymentType(){
        return paymentType;
    }
    public void setPaymentType(String paymentType){
        this.paymentType=paymentType;
    }
    
    @Override
    public String toString(){
       return "Book_Order [id=" + id 
       + ", userName=" + userName 
       + ", email=" + email 
       + ", phno=" + phno 
       + ", address=" + address 
       + ", paymentType=" + paymentType + "]";

    }
       
    
}
* */



public class Book_Order {

    private int id;
    private String orderId;
    private String userName;
    private String email;
    private String phno;
    private String address;
    private String bookName;
    private String author;
    private double price;   // ✅ String → double
    private String paymentType;

    public Book_Order() {
        super();
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getOrderId() { return orderId; }
    public void setOrderId(String orderId) { this.orderId = orderId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhno() { return phno; }
    public void setPhno(String phno) { this.phno = phno; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getBookName() { return bookName; }
    public void setBookName(String bookName) { this.bookName = bookName; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getPaymentType() { return paymentType; }
    public void setPaymentType(String paymentType) { this.paymentType = paymentType; }

    @Override
    public String toString() {
        return "Book_Order [id=" + id 
                + ", orderId=" + orderId
                + ", userName=" + userName 
                + ", email=" + email 
                + ", phno=" + phno
                + ", address=" + address 
                + ", bookName=" + bookName
                + ", author=" + author
                + ", price=" + price
                + ", paymentType=" + paymentType + "]";
    }
}

