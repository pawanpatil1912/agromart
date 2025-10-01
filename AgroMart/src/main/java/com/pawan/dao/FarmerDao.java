package com.pawan.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.pawan.model.Farmer;
import com.pawan.model.Vendor;


@Component
public class FarmerDao
{
	@Autowired
	FarmerDao farmerDao;
	@Autowired
	HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	@Transactional
	public long addFarmer(Farmer obj)
	{
		System.out.println("IN DAo");
		long i=(Long) hibernateTemplate.save(obj);
		return i;
	}
	
	public Farmer getFarmer(Long contact)
	{
		return hibernateTemplate.get(Farmer.class, contact);
	}
	//getAllFarmer
	
	public List<Farmer> getAllfarmer()
	{
		return hibernateTemplate.loadAll(Farmer.class);
	}
	
	
	@Transactional
	public void deletefarmer(Long contact) {
	    Farmer farmer = getFarmer(contact); // fetch the vendor object by contact
	    if(farmer != null) {
	        hibernateTemplate.delete(farmer); //  delete the actual Vendor entity
	    }
	}
}
