package com.royal.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class FourthServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		ServletConfig config = getServletConfig();
		PrintWriter out = response.getWriter();
		
		out.print("<b>urlName :</b>"+config.getInitParameter("urlName")+"<br>");
		out.print("<b>driverClass :</b>"+config.getInitParameter("driverClass")+"<br>");
		out.print("<b>userName :</b>"+config.getInitParameter("userName")+"<br>");
		out.print("<b>password :</b>"+config.getInitParameter("password")+"<br>");
	}
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doGet(request, response);
	}
}
