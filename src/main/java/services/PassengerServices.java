
package services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import controller.DBConnect;
import model.Passenger;



public class PassengerServices  {

	// Write(Create) -  Book_Ride.jsp
    // servlet - Createride.java
    public void createride(Passenger p) {
        try {
            String query = "INSERT INTO rideinfo (startdestination, enddestination, ride_date, ride_time, phonenumber) VALUES ('"
                    + p.getStartdestination() + "', '"
                    + p.getEnddestination() + "', '"
                    + p.getRide_date() + "', '"
                    + p.getRide_time() + "', '"
                    + p.getPhonenumber() + "')";

            Statement statement = DBConnect.getConnection().createStatement();
            statement.executeUpdate(query);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    
    
    
    // back end // Read - RideDashboard.jsp
    // servlet - Readride.java
    public List<Passenger> getAllRides() {
        List<Passenger> passengers = new ArrayList<>();
        try (
            Connection conn = DBConnect.getConnection();
            Statement statement = conn.createStatement();
            ResultSet rs = statement.executeQuery("SELECT * FROM rideinfo");
        ) {
            while (rs.next()) {
                Passenger p = new Passenger();
                p.setRideid(rs.getInt("rideid"));
                p.setStartdestination(rs.getString("startdestination"));
                p.setEnddestination(rs.getString("enddestination"));
                p.setRide_date(rs.getString("ride_date"));
                p.setRide_time(rs.getString("ride_time"));
                p.setPhonenumber(rs.getString("phonenumber"));
                passengers.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return passengers;
    }

    

    // Update -  Edit_Ride.jsp (buttons on RideDashboard.jsp & Passenger_Profile.jsp pages)
    // servlet - Updateride.java

    public void updatePassenger(Passenger p) {
        String sql = "UPDATE rideinfo "
                   + "SET startdestination=?, enddestination=?, ride_date=?, ride_time=?, phonenumber=? "
                   + "WHERE rideid=?";
        try ( Connection conn = DBConnect.getConnection();
              PreparedStatement stmt = conn.prepareStatement(sql) ) {

            stmt.setString(1, p.getStartdestination());
            stmt.setString(2, p.getEnddestination());
            stmt.setString(3, p.getRide_date());
            stmt.setString(4, p.getRide_time());
            stmt.setString(5, p.getPhonenumber());
            stmt.setInt(6, p.getRideid());

            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

   
    
    
    

    // Delete -  RideDashboard.jsp & Passenger_Profile.jsp
    // servlet - Deleteride.java

    public void Deleteride(int rideid) {
        try {
            String query = "DELETE FROM rideinfo WHERE rideid='" + rideid + "'";

            // Get the database connection
            Connection conn = DBConnect.getConnection();
            
            // Create a statement object
            Statement statement = conn.createStatement();

            // Execute the query to delete the data
            statement.executeUpdate(query);

            // Close the statement
            statement.close();

        } catch (Exception e) {
            e.printStackTrace(); // Print the error details
        }
    }    
    

    
    // Front end // Read - Passenger_Profile.jsp
    // servlet - ViewPassengerProfile.java
    public Passenger getPassengerById(int rideid) {
        Passenger p = null;
        String sql = "SELECT * FROM rideinfo WHERE rideid = ?";
        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql)
        ) {
            stmt.setInt(1, rideid);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    p = new Passenger();
                    p.setRideid(         rs.getInt("rideid"));
                    p.setStartdestination(rs.getString("startdestination"));
                    p.setEnddestination(  rs.getString("enddestination"));
                    p.setRide_date(      rs.getString("ride_date"));
                    p.setRide_time(      rs.getString("ride_time"));
                    p.setPhonenumber(    rs.getString("phonenumber"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }

}
