/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.model.bl.StudntFacadeLocal;
import za.ac.tut.model.entity.Studnt;

/**
 *
 * @author Administrator
 */
public class GetWithRange extends HttpServlet {

    @EJB
    private StudntFacadeLocal sfl;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer max = Integer.parseInt(request.getParameter("max"));
        Integer min = Integer.parseInt(request.getParameter("min"));
        
        List<Studnt> students = sfl.getWithRange(min, max);
        
        request.setAttribute("students", students);
        
        RequestDispatcher disp = request.getRequestDispatcher("student_with_range_outcome.jsp");
        disp.forward(request, response);
    }
}
