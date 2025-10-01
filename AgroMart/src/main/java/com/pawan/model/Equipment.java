package com.pawan.model;


import javax.persistence.*;

import org.springframework.stereotype.Component;

@Component
@Entity
public class Equipment 
{
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
	private int eqipId;
	private long vContact;
	private String name;
	private String type;
	private double rentPerDay;
	private String book;
	public int getEqipId() {
		return eqipId;
	}
	public void setEqipId(int eqipId) {
		this.eqipId = eqipId;
	}
	public long getvContact() {
		return vContact;
	}
	public void setvContact(long vContact) {
		this.vContact = vContact;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public double getRentPerDay() {
		return rentPerDay;
	}
	public void setRentPerDay(double rentPerDay) {
		this.rentPerDay = rentPerDay;
	}
	public String getBook() {
		return book;
	}
	public void setBook(String book) {
		this.book = book;
	}
	public Equipment() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Equipment(int eqipId, long vContact, String name, String type, double rentPerDay, String book) {
		super();
		this.eqipId = eqipId;
		this.vContact = vContact;
		this.name = name;
		this.type = type;
		this.rentPerDay = rentPerDay;
		this.book = book;
	}
	
	
	
	
	
}
