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
public class GetStudentServlet extends HttpServlet {

    @EJB
    private StudntFacadeLocal sfl;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Studnt> students = sfl.findAll();
        
        request.setAttribute("students", students);
        
        RequestDispatcher disp = request.getRequestDispatcher("get_outcome.jsp");
        disp.forward(request, response);
    }
}
