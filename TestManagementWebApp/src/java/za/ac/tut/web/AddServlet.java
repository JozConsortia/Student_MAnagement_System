package za.ac.tut.web;

import java.io.IOException;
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
public class AddServlet extends HttpServlet {

    @EJB
    private StudntFacadeLocal sfl;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        //parameter from the form
        Long id = Long.parseLong(request.getParameter("id"));
        String name = request.getParameter("name");
        Integer mark = Integer.parseInt(request.getParameter("markObtained"));
        
        //create student
        Studnt student = createStudent(id, name, mark);
        
        //persist student
        sfl.create(student);
        
        //forward request
        RequestDispatcher disp = request.getRequestDispatcher("add_outcome.jsp");
        disp.forward(request, response);
    }

    private Studnt createStudent(Long id, String name, Integer mark) {
        
        Studnt s = new Studnt();
        
        s.setId(id);
        s.setName(name);
        s.setMark(mark);
        
        return s;    
    }
}
