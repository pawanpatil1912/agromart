package com.pawan.controller;

import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.pawan.dao.BookingsDao;
import com.pawan.dao.EquipmentDao;
import com.pawan.dao.FarmerDao;
import com.pawan.model.Bookings;
import com.pawan.model.Equipment;
import com.pawan.model.Farmer;
import com.pawan.model.Vendor;

@Controller
public class BookingsController {
	ApplicationContext contex = new ClassPathXmlApplicationContext("config.xml");
	Bookings bookings = (Bookings) contex.getBean("bookings");
	BookingsDao bookingsDao = (BookingsDao) contex.getBean("bookingsDao");
	EquipmentDao equipmentDao = (EquipmentDao) contex.getBean("equipmentDao");
	Equipment equipment = (Equipment) contex.getBean("equipment");
	Farmer farmer=(Farmer) contex.getBean("farmer");
	FarmerDao farmerDao=(FarmerDao) contex.getBean("farmerDao");

	// bookEquipment
	@RequestMapping("/bookEquipment1")
	public String openbookEquipment() {
		return "bookEquipment";
	}

	// bookEquipment
	// viewAllEquipment2
	
	
	@RequestMapping("/viewAllEquipment2")
	public String openviewAllVendor(Model m)
	{
	    List<Equipment> unbookedEquipment = equipmentDao.getUnbookedEquipment();
	    m.addAttribute("allequipment", unbookedEquipment);
	    return "bookEquipment";
	}
	
	//book1Equipment
	@RequestMapping(path="/book1Equipment", method=RequestMethod.POST)
	public String book1Equipment(Model m,HttpServletRequest request)
	{
		HttpSession session = request.getSession(false); // get existing session
	    
	    Farmer farmer = (Farmer) session.getAttribute("farmer");
	    

	    long fcontact=farmer.getContact();
		int eqipId=Integer.parseInt(request.getParameter("eqipId"));
		String startDate=request.getParameter("startDate");
		String endDate=request.getParameter("endDate");
		
		farmer=farmerDao.getFarmer(fcontact);
		
		String address=farmer.getAddress();
		String name=farmer.getName();
		String village=farmer.getVillage();
		String district=farmer.getDistrict();
		
		equipment=bookingsDao.getVendorContact(eqipId);
		long vcontact=equipment.getvContact();
		
		bookings.setEqipId(eqipId);
		bookings.setsDate(startDate);
		bookings.seteDate(endDate);
		bookings.setAddress(address);
		//bookings.set
		bookings.setVillage(village);
		bookings.setDistrict(district);
		bookings.setFcontact(fcontact);
		bookings.setVcontact(vcontact);
		bookings.setStatus("pending");
		
		int  i=bookingsDao.addBooking(bookings);
		if(i>0)
		{
			String status="Yes";
			equipment.setBook(status);
			bookingsDao.updateBookingStatus(equipment);
			return "success";
		}
	    return "success";
	} 
	

	
	//approveEquipment
	@RequestMapping("/approveEquipment")
	public String approveEquipment(HttpServletRequest request)
	{
		request.getParameter("eqipId");
//		HttpSession session = request.getSession(false); // get existing sessio
//	    Vendor vendor = (Vendor) session.getAttribute("vendor");
//	    
	   bookings=equipmentDao.getEquipmentforApproved(Integer.parseInt(request.getParameter("eqipId")));
	   bookings.setStatus("Approved");
	   bookingsDao.updateBookingStatus1(bookings);
	   
	   
	   return "success";
	}
	//rejectEquipment
	
	@RequestMapping("/rejectEquipment")
	public String rejectEquipment(HttpServletRequest request)
	{
		request.getParameter("eqipId");
//		HttpSession session = request.getSession(false); // get existing sessio
//	    Vendor vendor = (Vendor) session.getAttribute("vendor");
//	    
	   bookings=equipmentDao.getEquipmentforRejected(Integer.parseInt(request.getParameter("eqipId")));
	   bookings.setStatus("Rejected");
	   bookingsDao.updateBookingStatus1(bookings);
	   
	   
	   return "success";
	}
	
	//deleteEquipment
	
	@RequestMapping("/deleteEquipment")
	public String deleteEquipment(HttpServletRequest request)
	{
		//request.getParameter("eqipId");
//		HttpSession session = request.getSession(false); // get existing sessio
//	    Vendor vendor = (Vendor) session.getAttribute("vendor");
//	    
		int eqipId= Integer.parseInt(request.getParameter("eqId"));
	   equipment=equipmentDao.getEquipmentfor(eqipId);
	   equipmentDao.getEquipmentforDelete(equipment);

	   
	   return "success";
	}

}
