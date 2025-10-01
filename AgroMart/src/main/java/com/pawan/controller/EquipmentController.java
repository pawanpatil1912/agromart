package com.pawan.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.pawan.dao.EquipmentDao;
import com.pawan.dao.VendorDao;
import com.pawan.model.Bookings;
import com.pawan.model.Equipment;
import com.pawan.model.Farmer;
import com.pawan.model.Vendor;

import jdk.nashorn.internal.ir.RuntimeNode.Request;

@Controller
public class EquipmentController
{
	ApplicationContext contex=new ClassPathXmlApplicationContext("config.xml");
	Equipment equipment =(Equipment) contex.getBean("equipment");
	EquipmentDao equipmentDao =(EquipmentDao) contex.getBean("equipmentDao");
	Vendor vendor =(Vendor) contex.getBean("vendor");
	
	@RequestMapping("/addEquipment1")
	public String addEquipment()
	{
		return "addEquipment";
	}
	//viewAllEquipment
	
	@RequestMapping("/viewAllEquipment")
	public String openviewAllVendor(Model m)
	{
		List<Equipment> allequipment=equipmentDao.getAllequipment();
		m.addAttribute("allequipment", allequipment);
		return "viewAllEquipment";
	}
	
	
	//addEquipment
	

	@RequestMapping(path = "/addEquipment", method = RequestMethod.POST)
	public String addEquipment(HttpServletRequest request) {
	    
		HttpSession session = request.getSession(false); // get existing session
	    
	    Vendor vendor = (Vendor) session.getAttribute("vendor");
	    
	    
		System.out.println("IN addEquipment Side");
		int eqipId=0;
		long vContact=vendor.getContact();
		String name=vendor.getName();
		String book="No";
		Double rentPerDay=Double.parseDouble(request.getParameter("rentPerDay"));
		System.out.println(vContact);
		System.out.println(name);
		equipment.setvContact(vContact);
		equipment.setName(name);
		equipment.setBook(book);
		equipment.setType(request.getParameter("type"));
		equipment.setRentPerDay(rentPerDay);
	     
		int i=equipmentDao.addEquipment(equipment);
	     
	        if (i > 0)
	        {
	        	System.out.println("IN Success");
	            return "success"; 
		        

	            // or return "farmerLogin" or appropriate success view
	        } else {
	            return "error";
	        }
	    }
	
	
		//deleteEquipment
	
	
	
}
