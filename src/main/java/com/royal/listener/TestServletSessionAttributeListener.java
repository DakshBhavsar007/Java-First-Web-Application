package com.royal.listener;

import jakarta.servlet.http.HttpSessionAttributeListener;
import jakarta.servlet.http.HttpSessionBindingEvent;


public class TestServletSessionAttributeListener implements HttpSessionAttributeListener {
	@Override
	public void attributeAdded(HttpSessionBindingEvent event) {
		System.out.println("TestServletSessionAttributeListener----attributeAdded()");
	}
	@Override
	public void attributeReplaced(HttpSessionBindingEvent event) {
		System.out.println("TestServletSessionAttributeListener----attributeReplaced()");
	}
	@Override
	public void attributeRemoved(HttpSessionBindingEvent event) {
		System.out.println("TestServletSessionAttributeListener----attributeRemoved()");
	}
}
