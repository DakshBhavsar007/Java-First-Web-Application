package com.royal.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RegisterServlet extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();


        String name = request.getParameter("name");
        String enroll = request.getParameter("enroll");
        String branch = request.getParameter("branch");
        String sem = request.getParameter("sem");


        if (name.isEmpty() || enroll.isEmpty() || branch.isEmpty() || sem.isEmpty()) {

            out.println("<h3 style='color:red;'>All fields are required!</h3>");
            RequestDispatcher rd = request.getRequestDispatcher("register.html");
            rd.include(request, response);
        } 
        else {

            out.println("<h2>Student " + name + 
                        " (Enrollment: " + enroll + 
                        ") registered successfully in " + branch + 
                        " Branch, Semester " + sem + ".</h2>");
        }

        out.close();
    }
}
