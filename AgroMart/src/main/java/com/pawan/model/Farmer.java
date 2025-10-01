package com.pawan.model;

import javax.persistence.Entity;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Component
@Entity
public class Farmer 
{
	@Id
	private long contact;
	private String name;
	private String address;
	private String village;
	private String taluka;
	private String district;
	private String password;
	
	public long getContact() {
		return contact;
	}
	public void setContact(long contact) {
		this.contact = contact;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getVillage() {
		return village;
	}
	public void setVillage(String village) {
		this.village = village;
	}
	public String getTaluka() {
		return taluka;
	}
	public void setTaluka(String taluka) {
		this.taluka = taluka;
	}
	public String getDistrict() {
		return district;
	}
	public void setDistrict(String district) {
		this.district = district;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public Farmer() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Farmer(long contact, String name, String address, String village, String taluka, String district,
			String password) {
		super();
		this.contact = contact;
		this.name = name;
		this.address = address;
		this.village = village;
		this.taluka = taluka;
		this.district = district;
		this.password = password;
	}
	@Override
	public String toString() {
		return "Farmer [contact=" + contact + ", name=" + name + ", address=" + address + ", village=" + village
				+ ", taluka=" + taluka + ", district=" + district + ", password=" + password + "]";
	}
	
	
	
}
