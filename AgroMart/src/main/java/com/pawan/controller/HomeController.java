package com.pawan.controller;

import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.pawan.dao.FarmerDao;
import com.pawan.model.Farmer;

@Controller
public class HomeController
{
	ApplicationContext contex=new ClassPathXmlApplicationContext("config.xml");
//	Farmer farmer=(Farmer) contex.getBean("farmer");
//	FarmerDao farmerDao=(FarmerDao) contex.getBean("farmerDao");
//	
	 
	@RequestMapping("/index1")
	public String openlogoutPage()
	{
		return "index";
	}
	
	
	@RequestMapping("/")
	public String openIndexPage()
	{
		return "index";
	}
	
	
	@RequestMapping("/adminLogin")
	public String openAdminLogin()
	{
		return "adminLogin";
	}
	@RequestMapping(path="/adminLogin", method=RequestMethod.POST)
	public String adminLogin(HttpServletRequest request)
	{
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		if(email.equals("admin@gmail.com")&& password.equals("admin"))
		{
			return "adminDashboard";
		}
		else
		{
			return "error";
		}
	}
	
	
	
	@RequestMapping("/farmerLogin1")
	public String openFarmerLogin()
	{
		return "farmerLogin";
	}
	
	

	@RequestMapping("/vendorLogin1")
	public String openVendorLogin()
	{
		return "vendorLogin";
	}
	
	@RequestMapping("/adminDashboard1")
	public String openadminDashboard()
	{
		return "adminDashboard";
	}
	
	

}
