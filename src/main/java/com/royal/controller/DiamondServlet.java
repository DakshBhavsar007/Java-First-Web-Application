package com.royal.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DiamondServlet extends HttpServlet{
   @Override
   protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	// TODO Auto-generated method stub
	   String[] htmlColors = {
			    "#03055B",
			    "#2F4F2F",
			    "#6c5ce7",
			    "#786C3B",
			    "#FF69B4",
			    "#4169E1",
			    "#228B22",
			    "#1A1D23",
			    "#8B0A1A",
			    "#0097A7",
			    "#333333",
			    "#0047AB",
			    "#3E8E41",
			    "#632616",
			    "#1ABC9C",
			    "#454F55",
			    "#8B9467",
			    "#FFD700",
			    "#660066",
			    "#008000",
			    "#3498db",
			    "#e74c3c",
			    "#2ecc71",
			    "#9b59b6",
			    "#1a1d23"
			};

	   response.setContentType("text/html");
	   PrintWriter out = response.getWriter();

       int colorIndex = 0;
       for (int i = 1; i <= 5; i++) {
           for (int k = (5 - i); k >= 1; k--) {
               out.print("&nbsp;&nbsp;");
           }
           for (int j = 1; j <= i; j++) {
               out.print("<font color='" + htmlColors[colorIndex] + "'>* &nbsp;&nbsp;</font>");
               colorIndex++;
           }
           out.println("<br>");
       }

       colorIndex = 3;
       for (int i = 4; i >= 1; i--) {
           for (int k = 1; k <= (5 - i); k++) {
               out.print("&nbsp;&nbsp;");
           }
           for (int j = i; j >= 1; j--) {
               out.print("<font color='" + htmlColors[colorIndex] + "'>* &nbsp;&nbsp;</font>");
               colorIndex++;
           }
           out.println("<br>");
       }
   }
}
