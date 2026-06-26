package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.packageDelivery;
import services.packageService;

@WebServlet("/adminPackage")
public class adminPackage extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public adminPackage() {
        super();
    }

    // List all packages and show the admin table
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        packageService service = new packageService();
        List<packageDelivery> packageDeliveryList = service.getAllPackages();
        request.setAttribute("packageDelivery", packageDeliveryList);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/DASHBOARD/adminTablePackage.jsp");
        dispatcher.forward(request, response);
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
