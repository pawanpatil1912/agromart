package com.pawan.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.transaction.Transactional;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.orm.hibernate5.HibernateTemplate;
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
public class FarmerController 
{
	
	ApplicationContext contex=new ClassPathXmlApplicationContext("config.xml");
	Farmer farmer=(Farmer) contex.getBean("farmer");
	FarmerDao farmerDao=(FarmerDao) contex.getBean("farmerDao");
	EquipmentDao equipmentDao =(EquipmentDao) contex.getBean("equipmentDao");
	BookingsDao bookingsDao = (BookingsDao) contex.getBean("bookingsDao");

	
	@RequestMapping("/farmerDashboard1")
	public String openfarmerDashboard1()
	{
		return "farmerDashboard";
	}
	
	@RequestMapping("/farmerRegistration")
	public String openFarmerRegistration()
	{
		return "farmerRegistration";
	}
	//viewAllfarmer
//	@RequestMapping("/viewAllfarmer1")
//	public String openviewAllfarmer()
//	{
//		return "viewAllfarmer";
//	}
	
	@RequestMapping("/viewAllfarmer1")
	public String openviewAllVendor(Model m)
	{
		List<Farmer> allfarmer=farmerDao.getAllfarmer();
		m.addAttribute("allfarmer", allfarmer);
		return "viewAllfarmer";
	}
	
	
	@RequestMapping(path = "/farmerRegistration", method = RequestMethod.POST)
	public String farmerRegistration(HttpServletRequest request) {
	    

		System.out.println("IN farmer Side");
	        farmer.setContact(Long.parseLong(request.getParameter("contact")));
	        farmer.setName(request.getParameter("name"));
	        farmer.setAddress(request.getParameter("address"));
	        farmer.setVillage(request.getParameter("village"));
	        farmer.setTaluka(request.getParameter("taluka"));
	        farmer.setDistrict(request.getParameter("district"));
	        farmer.setPassword(request.getParameter("password"));
	        System.out.println("IN farmer Side");
	        long i = farmerDao.addFarmer(farmer);
	        if (i > 0) {
	        	System.out.println("IN Success");
	            return "success"; 
		        

	            // or return "farmerLogin" or appropriate success view
	        } else {
	            return "error";
	        }
	    }
	

	@RequestMapping(path="/farmerLogin" , method=RequestMethod.GET)
	public String farmerLogin(HttpServletRequest request)
	{
		System.out.println("Inside farmer login");
		Long contact=(Long.parseLong(request.getParameter("contact")));
		String password=request.getParameter("password");
		//long contact=Long.parseLong(scontact);
		System.out.println(contact);
		System.out.println(password);
		farmer=farmerDao.getFarmer(contact);
		if(contact.equals(farmer.getContact())&& password.equals(farmer.getPassword()))
		{
			 HttpSession session = request.getSession(true); // create session if doesn't exist
			    session.setAttribute("farmer", farmer);

			return "farmerDashboard";
		}
		else
		{
			return "error";
		}
	}
	
	//viewMyRental
	@RequestMapping("/viewMyRental")
	public String openviewMyRental(Model m, HttpServletRequest request)
	{
	    HttpSession session = request.getSession(false);
	    Farmer farmer = (Farmer) session.getAttribute("farmer");
	    System.out.println(farmer);
	    long fcontact = farmer.getContact();

	    List<Bookings> allfarmer = bookingsDao.ViewfarmerEquipment(fcontact);
	    m.addAttribute("allfarmer", allfarmer);
	    return "viewFarmerBookingjsp";
	}

	//deleteFarmer
	
	@RequestMapping("/deleteFarmer")
	public String deleteVendor(Model m, HttpServletRequest request) {
	    try {
	        Long contact = Long.parseLong(request.getParameter("contact"));
	        Farmer farmer = farmerDao.getFarmer(contact);
	        if (farmer != null) {
	            farmerDao.deletefarmer(farmer.getContact()); // now delete by ID
	        }
	        return "redirect:/viewAllFarmer1";
	    } catch (Exception e) {
	        e.printStackTrace();
	        return "error"; // Or show some error page
	    }
	}
	
}
	

