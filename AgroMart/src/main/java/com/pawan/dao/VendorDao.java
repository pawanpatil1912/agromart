package com.pawan.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.pawan.model.Farmer;
import com.pawan.model.Vendor;

@Component
public class VendorDao
{
	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}

	@Autowired
	HibernateTemplate hibernateTemplate;
	
	
	@Transactional
	public long addVendor(Vendor obj)
	{
		System.out.println("IN DAo");
		long i=(Long) hibernateTemplate.save(obj);
		return i;
	}
	
	
	public Vendor getvendor(long contact)
	{
		return hibernateTemplate.get(Vendor.class, contact);
	}
	
	public List<Vendor> getAllVendor()
	{
		return hibernateTemplate.loadAll(Vendor.class);
	}
	
	//delete Vendor
	@Transactional
	public void deleteVendor(Long contact) {
	    Vendor vendor = getvendor(contact); // fetch the vendor object by contact
	    if(vendor != null) {
	        hibernateTemplate.delete(vendor); //  delete the actual Vendor entity
	    }
	}

}
