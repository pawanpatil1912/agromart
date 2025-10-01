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

@Component
public class BookingsDao
{
	@Autowired
	HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	//getvendor contact
	public Equipment  getVendorContact(int eqipId)
	{
		return hibernateTemplate.get(Equipment.class, eqipId);
	}
	
	
	//Add Booking
	@Transactional
	public int addBooking(Bookings bookings)
	{
		return (Integer) hibernateTemplate.save(bookings);
	}
	
	//update booking status
	@Transactional
	public void updateBookingStatus(Equipment equipment)
	{
		hibernateTemplate.update(equipment);
	}
//	//ViewfarmerEquipment
	
	
	public List<Bookings> ViewfarmerEquipment(long contact) {
	    DetachedCriteria criteria = DetachedCriteria.forClass(Bookings.class);
	    criteria.add(Restrictions.eq("fcontact", contact)); // match plain field
	    List<Bookings> list = (List<Bookings>) hibernateTemplate.findByCriteria(criteria);
	    return list;
	}

	//
	
	@Transactional
	public void updateBookingStatus1(Bookings bookings)
	{
		hibernateTemplate.update(bookings);
	}

}
