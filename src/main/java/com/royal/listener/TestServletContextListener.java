package com.royal.listener;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;


public class TestServletContextListener implements ServletContextListener {
	@Override
	public void contextInitialized(ServletContextEvent sce) {
		System.out.println("contextInitialized------contextInitialized()");
	}
	
	
	@Override
	public void contextDestroyed(ServletContextEvent sce) {
		System.out.println("contextInitialized------contextDestroyed()");
	}
}
