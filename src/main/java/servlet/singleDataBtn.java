package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.packageDelivery;
import services.packageService;


@WebServlet("/singleDataBtn")
public class singleDataBtn extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public singleDataBtn() {
        super();
         
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		packageDelivery pack=new packageDelivery();
		 pack.setId(Integer.parseInt(request.getParameter("id")));
		 
		 
		packageService service=new packageService();
		packageDelivery packageDelivery=service.singleDataBtn(pack);
		RequestDispatcher dispatcher=request.getRequestDispatcher("profile.jsp");
		request.setAttribute("packageDelivery",packageDelivery);
		
		dispatcher.forward(request, response);
		
		
	}

}
