package com.pawan.controller;

import java.util.List;
import java.util.ArrayList;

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
import com.pawan.dao.VendorDao;
import com.pawan.model.Bookings;
import com.pawan.model.Equipment;
import com.pawan.model.Vendor;

@Controller
public class VendorController

{
	
	ApplicationContext contex=new ClassPathXmlApplicationContext("config.xml");
	Vendor vendor=(Vendor) contex.getBean("vendor");
	VendorDao vendorDao=(VendorDao) contex.getBean("vendorDao");
	BookingsDao bookingsDao = (BookingsDao) contex.getBean("bookingsDao");
	EquipmentDao equipmentDao =(EquipmentDao) contex.getBean("equipmentDao");

	@RequestMapping("/vendorRegistration1")
	public String openvendorRegistration()
	{
		return "vendorRegistration";
	}
	//viewAllVendor
	
	@RequestMapping("/viewAllVendor")
	public String openviewAllVendor(Model m)
	{
		List<Vendor> allvendor=vendorDao.getAllVendor();
		m.addAttribute("allvendor", allvendor);
		return "viewAllVendors";
	}
	//deleteVendor
	@RequestMapping("/deleteVendor")
	public String deleteVendor(Model m, HttpServletRequest request) {
	    try {
	        Long contact = Long.parseLong(request.getParameter("contact"));
	        Vendor vendor = vendorDao.getvendor(contact);
	        if (vendor != null) {
	            vendorDao.deleteVendor(vendor.getContact()); // now delete by ID
	        }
	        return "redirect:/viewAllVendor";
	    } catch (Exception e) {
	        e.printStackTrace();
	        return "error"; // Or show some error page
	    }
	}

	
	
	@RequestMapping(path="/vendorRegistration" , method=RequestMethod.GET)
	public String  vendorRegistration(HttpServletRequest request)
	{
		 	vendor.setContact(Long.parseLong(request.getParameter("contact")));
		 	vendor.setName(request.getParameter("name"));
		 	vendor.setBusinessName(request.getParameter("businessName"));
		 	vendor.setVillage(request.getParameter("village"));
		 	vendor.setTaluka(request.getParameter("taluka"));
		 	vendor.setDistrict(request.getParameter("district"));
		 	vendor.setPassword(request.getParameter("password"));
	        System.out.println("IN farmer Side");
	        long i =vendorDao.addVendor(vendor);
	        if (i > 0) {
	        	System.out.println("IN Success");
	            return "success"; 
		        

	            // or return "farmerLogin" or appropriate success view
	        } else {
	            return "error";
	        }
	}
	
	
	
	
	@RequestMapping(path="/vendorLogin" , method=RequestMethod.GET)
	public String vendorLogin(HttpServletRequest request)
	{
		System.out.println("Inside vendor login");
		Long contact=(Long.parseLong(request.getParameter("contact")));
		String password=request.getParameter("password");
		//long contact=Long.parseLong(scontact);
		System.out.println(contact);
		System.out.println(password);
		vendor=vendorDao.getvendor(contact);
		if(contact.equals(vendor.getContact())&& password.equals(vendor.getPassword()))
		{
			HttpSession session = request.getSession();
			session.setAttribute("vendor", vendor);

			return "vendorDashboard";
		}
		else
		{
			return "error";
		}
	}
	
	//viewVendorEquipment
	@RequestMapping("/viewVendorEquipment")
	public String viewAllEquipment(Model m, HttpServletRequest request) {
	    HttpSession session = request.getSession(false); // Get existing session

	   

	    Vendor vendor = (Vendor) session.getAttribute("vendor");
	    long contact = vendor.getContact();

	    System.out.println(vendor);
	    List<Equipment> allEquipment = equipmentDao.getAllEquipment();
	    List<Equipment> vendorEquipment = new ArrayList<Equipment>();

	    for (Equipment e : allEquipment) {
	        if (e.getvContact() == contact) {
	            vendorEquipment.add(e);
	        }
	    }

	    m.addAttribute("allEquipment", vendorEquipment);
	    return "viewVendorEquipment1"; // Your JSP file
	}
	
	//vendorDashboard1
	@RequestMapping("/vendorDashboard1")
	public String openvendorDashboard1()
	{
		return "vendorDashboard";
	}

}
