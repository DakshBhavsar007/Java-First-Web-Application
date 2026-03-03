package com.royal.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;

public class TestFilter implements Filter {
	public void init(FilterConfig fConfig) throws ServletException {
		
	}

	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
		// TODO Auto-generated method stub
		// place your code here
		//PreFiltering
		System.out.println("PRE FILTERING");
		// pass the request along the filter chain
		chain.doFilter(request, response);
		//PreFiltering
		System.out.println("POST FILTERING");
	}	

	public void destroy() {
		// TODO Auto-generated method stub
	}

}
