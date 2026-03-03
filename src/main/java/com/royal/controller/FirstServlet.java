package com.royal.controller;

import java.io.IOException;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;

import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class FirstServlet extends HttpServlet {
		@Override
		public void init() throws ServletException {
		// TODO Auto-generated method stub
			System.out.println("FirstServlet---init()---FirstServlet Object created "+this);
		}
		@Override
		protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			// TODO Auto-generated method stub
			
			System.out.println("FirstServlet--Servlet--service() : Hello");
			System.out.println(request.getRequestDispatcher("royal"));
		}
		@Override
		public void destroy() {
		// TODO Auto-generated method stub
			System.out.println("FirstServlet---destroy()---FirstServlet Object "+this);
		}
}
