package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.packageDelivery;
import services.packageService;

@WebServlet("/customerPackage")
public class customerPackage extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public customerPackage() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        packageService service = new packageService();
        
        // Check ID parameter exists
        String idParam = request.getParameter("id");
        
        if (idParam != null && !idParam.isEmpty()) {
            // Get specific package by ID
            try {
                int id = Integer.parseInt(idParam);
                packageDelivery pack = new packageDelivery();
                pack.setId(id);
                pack = service.getOne(pack);
                
                if (pack != null) {
                    // Set as a single object
                    request.setAttribute("pack", pack);
                    System.out.println("Loading single package with ID: " + id);
                }
            } catch (NumberFormatException e) {
                System.out.println("Invalid ID format: " + idParam);
            }
        } else {
            // Get all packages
            List<packageDelivery> packageDeliveryList = service.getAllPackages();
            request.setAttribute("packageList", packageDeliveryList);
            System.out.println("Loading all packages: " + packageDeliveryList.size());
        }
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("profileCustomer.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
