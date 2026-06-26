package services;
import controller.DBConnect;


import model.Driver;

import java.sql.Connection;

import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;


//insert
public class DriverServices {
	
	
	
	public void registerDriver(Driver dr) {
        try {
            Connection con = DBConnect.getConnection();
            String query = "INSERT INTO driverinfo (name, lic_num, dob, p_num, email, vehicle_t, vehicle_num) VALUES ('"
                    + dr.getFullname() + "', '"
                    + dr.getLicense() + "', '"
                    + dr.getDob() + "', '"
                    + dr.getPhone() + "', '"
                    + dr.getEmail() + "', '"
                    + dr.getVehicle() + "', '"
                    + dr.getVehicleNumber() + "')";
            
            Statement stmt = con.createStatement();
            stmt.executeUpdate(query);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
	
	//read
	
	public ArrayList<Driver> getallDrivers(){
		
		
		try {
			
			ArrayList<Driver> listdriver = new  ArrayList<Driver>();
			
			String query = "select * from driverinfo";
			
			Statement statement = DBConnect.getConnection().createStatement();
			ResultSet rs = statement.executeQuery(query);
			
			while(rs.next()) {
				
				Driver dr = new Driver();
				
				dr.setFullname(rs.getString("name"));
				dr.setLicense(rs.getString("lic_num"));
				dr.setDob(rs.getString("dob"));
				dr.setPhone(rs.getString("p_num"));
				dr.setEmail(rs.getString("email"));;
				dr.setVehicle(rs.getString("vehicle_t"));
				dr.setVehicleNumber(rs.getString("vehicle_num"));
				
				listdriver.add(dr);
			}
			
			return listdriver;
			
			
			
		} catch (Exception e) {
			e.printStackTrace();
			
			return null;
			
		}
		
		
	}
	
	//update
	
	
public void updateDriver(Driver Driver) {
		
		try {
			
			 String query = "UPDATE driverinfo SET lic_num='" + Driver.getLicense()
             + "', dob='" + Driver.getDob()
             + "', p_num='" + Driver.getPhone()
             + "', email='" + Driver.getEmail()
             + "', vehicle_t='" + Driver.getVehicle()
             + "', vehicle_num='" + Driver.getVehicleNumber()
             + "' WHERE name='" + Driver.getFullname() + "'";
			Statement statement = DBConnect.getConnection().createStatement();
			
			statement.executeUpdate(query);
			
			
		} catch (Exception e) {
			
			e.printStackTrace();
			
		}
		
	}

//

public Driver Single_DataButton(Driver dr) {
	try {
		
		String query = "Select * from driverinfo where name = '"+dr.getFullname()+"'";
		
		Statement statement = DBConnect.getConnection().createStatement();
		
		
		ResultSet rs = statement.executeQuery(query);
		
		if(rs.next()) {
			
			dr.setFullname(rs.getString("name"));
			dr.setLicense(rs.getString("lic_num"));
			dr.setDob(rs.getString("dob"));
			dr.setPhone(rs.getString("p_num"));
			dr.setEmail(rs.getString("email"));;
			dr.setVehicle(rs.getString("vehicle_t"));
			dr.setVehicleNumber(rs.getString("vehicle_num"));
			
			return dr;
			
		}
		
	} catch (Exception e) {
		e.printStackTrace();
		
		
		
	}
	return null;
}
	
	
//delete


public void deleteDriver(Driver dr) {
	
	try {
		
		String query =" DELETE FROM driverinfo where name ='"+dr.getFullname()+"'";
		
		Statement statement = DBConnect.getConnection().createStatement();
		
		statement.execute(query);
		
		
	} catch (Exception e) {
		e.printStackTrace();
	}
	
}

//login

public boolean validate(Driver dr) {
	
	try {
		
		String query = "select * from driverinfo where email = '"+dr.getEmail()+"' and lic_num = '"+dr.getLicense()+"'";
		
		Statement statement = DBConnect.getConnection().createStatement();
		
		ResultSet rs = statement.executeQuery(query);
		
		if(rs.next()) {
			return true;
		}
		
	} catch (Exception e) {
		e.printStackTrace();
	}
	
	
	return false;
}

//profile reade

public Driver getone(Driver dr) {
	
	try {
		
		String query = "select * from driverinfo where email = '"+dr.getEmail()+"' and lic_num = '"+dr.getLicense()+"'";
		
		Statement statement = DBConnect.getConnection().createStatement();
		
		ResultSet rs = statement.executeQuery(query);
		
		if(rs.next()) {
			dr.setFullname(rs.getString("name"));
			dr.setLicense(rs.getString("lic_num"));
			dr.setDob(rs.getString("dob"));
			dr.setPhone(rs.getString("p_num"));
			dr.setEmail(rs.getString("email"));;
			dr.setVehicle(rs.getString("vehicle_t"));
			dr.setVehicleNumber(rs.getString("vehicle_num"));
			
			
			
			return dr;
		}
		
	} catch (Exception e) {
		e.printStackTrace();
	}
	
	
	return null;
}


//profile update

 public void updateProfileDriver(Driver Driver) {
	 
	 
	 try {
			
		 String query = "UPDATE driverinfo SET lic_num='" + Driver.getLicense()
         + "', dob='" + Driver.getDob()
         + "', p_num='" + Driver.getPhone()
         + "', email='" + Driver.getEmail()
         + "', vehicle_t='" + Driver.getVehicle()
         + "', vehicle_num='" + Driver.getVehicleNumber()
         + "' WHERE name='" + Driver.getFullname() + "'";
		
		 Statement statement = DBConnect.getConnection().createStatement();
		
		statement.executeUpdate(query);
		
		
	} catch (Exception e) {
		
		e.printStackTrace();
		
	}
	 
	 
	 
 }
 
 
 //delete profile
 
 public void deleteDriver_profile(Driver dr) {
		
		try {
			
			String query =" DELETE FROM driverinfo where name ='"+dr.getFullname()+"'";
			
			Statement statement = DBConnect.getConnection().createStatement();
			
			statement.execute(query);
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}

	

}
