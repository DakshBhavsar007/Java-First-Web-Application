package com.royal.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Enumeration;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class LoginServlet2 extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		Enumeration <String>e=request.getParameterNames();
		PrintWriter out = response.getWriter();
		String username=request.getParameter("username");
	 	String password=request.getParameter("password");
	 	if (username.trim().length()>=0 && !password.contains("@123")) {
			out.print("<b>Invalid Credentials....!</b><br><b>Plz try again..</b>");
		}
	 	else {
	 		out.print("<b>Login Successfully...</b><br>");
		 	out.print("Welcome "+username+"<br>");
	 	}
	}

	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request,response);
	}
}
