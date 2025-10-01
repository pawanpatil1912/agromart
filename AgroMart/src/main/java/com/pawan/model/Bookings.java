package com.pawan.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Component
@Entity
public class Bookings
{
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
	private int bookpId;
	private long fcontact;
	private int eqipId;
	private long vcontact;
	private String sDate;
	private String eDate;
	private String address;
	private String village;
	private String district;
	private String status;
	public int getBookpId() {
		return bookpId;
	}
	public void setBookpId(int bookpId) {
		this.bookpId = bookpId;
	}
	public long getFcontact() {
		return fcontact;
	}
	public void setFcontact(long fcontact) {
		this.fcontact = fcontact;
	}
	public int getEqipId() {
		return eqipId;
	}
	public void setEqipId(int eqipId) {
		this.eqipId = eqipId;
	}
	public long getVcontact() {
		return vcontact;
	}
	public void setVcontact(long vcontact) {
		this.vcontact = vcontact;
	}
	public String getsDate() {
		return sDate;
	}
	public void setsDate(String sDate) {
		this.sDate = sDate;
	}
	public String geteDate() {
		return eDate;
	}
	public void seteDate(String eDate) {
		this.eDate = eDate;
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
	public String getDistrict() {
		return district;
	}
	public void setDistrict(String district) {
		this.district = district;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public Bookings() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Bookings(int bookpId, long fcontact, int eqipId, long vcontact, String sDate, String eDate, String address,
			String village, String district, String status) {
		super();
		this.bookpId = bookpId;
		this.fcontact = fcontact;
		this.eqipId = eqipId;
		this.vcontact = vcontact;
		this.sDate = sDate;
		this.eDate = eDate;
		this.address = address;
		this.village = village;
		this.district = district;
		this.status = status;
	}
	@Override
	public String toString() {
		return "Bookings [bookpId=" + bookpId + ", fcontact=" + fcontact + ", eqipId=" + eqipId + ", vcontact="
				+ vcontact + ", sDate=" + sDate + ", eDate=" + eDate + ", address=" + address + ", village=" + village
				+ ", district=" + district + ", status=" + status + "]";
	}
	
	
}
