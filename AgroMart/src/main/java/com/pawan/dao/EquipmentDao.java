package com.pawan.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.hibernate.criterion.DetachedCriteria;
import org.hibernate.criterion.Restrictions;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.pawan.model.Bookings;
import com.pawan.model.Equipment;
import com.pawan.model.Farmer;

@Component
public class EquipmentDao
{
	@Autowired
	HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	//Add Equipment
	@Transactional
	public Integer addEquipment(Equipment obj) {
	    return (Integer) hibernateTemplate.save(obj);
	}

	
	
	//Delete Equipment
	public Equipment getEquipmentfor(int equip)
	{
		return hibernateTemplate.get(Equipment.class, equip);
	}
	@Transactional
	public void getEquipmentforDelete(Equipment equipment)
	{
		hibernateTemplate.delete(equipment);
	}
	
	//Get All Equipment
	public  List<Equipment> getAllequipment()
	{
		return hibernateTemplate.loadAll(Equipment.class);
	}
	
	
	
	@SuppressWarnings("deprecation")
	public List<Equipment> getUnbookedEquipment() 
	{
	    return (List<Equipment>) hibernateTemplate.find("from Equipment where book = 'No'");
	}
	

	public List<Equipment> viewVendorEquipment(long contact) {
	    DetachedCriteria criteria = DetachedCriteria.forClass(Equipment.class);
	    criteria.add(Restrictions.eq("contact", contact)); // vendor's contact number
	    List<Equipment> list = (List<Equipment>) hibernateTemplate.findByCriteria(criteria);
	    return list;
	}
	
	public List<Equipment> getAllEquipment() 
	{
		
        return hibernateTemplate.loadAll(Equipment.class);
    }

	public Bookings getEquipmentforApproved(int eqipId)
	{
		return hibernateTemplate.get(Bookings.class, eqipId);
	}

	public Bookings getEquipmentforRejected(int eqipId)
	{
		return hibernateTemplate.get(Bookings.class, eqipId);
	}
	
	public int deleteEquipmentById(int eqipId)
	{
	    Equipment equipment = hibernateTemplate.get(Equipment.class, eqipId);
	    if (equipment != null)
	    {
	        hibernateTemplate.delete(equipment);
	        return 1; // success
	    }
	    return 0; // not found
	}
	



}
