package services;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import controller.DBConnect;
//import controller.DConnect;
import model.User;

public class userservice {

	public void reguser(User user1) {
		
		try {
		    String query = "INSERT INTO userinfo (email, fname, password, nic, date_of_birth, country, province, district, housenumber, street, hometown, phonenumber, gender) " +
		                   "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

		    PreparedStatement pstmt = DBConnect.getConnection().prepareStatement(query);
		    pstmt.setString(1, user1.getEmail());
		    pstmt.setString(2, user1.getFname());
		    pstmt.setString(3, user1.getPassword());
		    pstmt.setString(4, user1.getNic());
		    pstmt.setString(5, user1.getDate_of_birth());
		    pstmt.setString(6, user1.getCountry());
		    pstmt.setString(7, user1.getProvince());
		    pstmt.setString(8, user1.getDistrict());
		    pstmt.setString(9, user1.getHousenumber());
		    pstmt.setString(10, user1.getStreet());
		    pstmt.setString(11, user1.getHometown());
		    pstmt.setString(12, user1.getPhonenumber());
		    pstmt.setString(13, user1.getGender());
		    System.out.println(user1.getEmail());
		    pstmt.executeUpdate();
		} catch (Exception e) {
		    e.printStackTrace();
		}

		
	}
	
	public boolean validate(User user2) {
		
		try {
			String query="select * from userinfo where email='"+user2.getEmail()+"'and  password='"+user2.getPassword()+"'";
			
			Statement statement =DBConnect.getConnection().createStatement();
			ResultSet re=statement.executeQuery(query);
			
			if(re.next()) {
				return true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}
	
public User getoneuser(User user2) {
		
		try {
			String query="select * from userinfo where email='"+user2.getEmail()+"'and  password='"+user2.getPassword()+"'";
			
			Statement statement =DBConnect.getConnection().createStatement();
			ResultSet re=statement.executeQuery(query);
			
			if(re.next()) {
				user2.setId(re.getInt("userid"));
                user2.setFname(re.getString("Fname"));
                user2.setEmail(re.getString("email"));
                user2.setPassword(re.getString("password"));
                user2.setNic(re.getString("nic"));
                user2.setDate_of_birth(re.getString("date_of_birth"));
                user2.setCountry(re.getString("country"));
                user2.setProvince(re.getString("province"));
                user2.setDistrict(re.getString("district"));
                user2.setHousenumber(re.getString("housenumber"));
                user2.setStreet(re.getString("street"));
                user2.setHometown(re.getString("hometown"));
                user2.setPhonenumber(re.getString("phonenumber"));
                user2.setGender(re.getString("gender"));
                //user2.setNic(re.getString("user"));
				return user2;
				
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return null;
	}

public void updateuserdetail(User user1) {
	/*try {
		
		String query = "update user1 set (Fname, password, nic, date_of_birth, country, province, district, housenumber, street, hometown, phonenumber, gender) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) where email=";

 PreparedStatement pstmt = DbConnect.getConnection().prepareStatement(query);
 pstmt.setString(1, user1.getEmail());
 pstmt.setString(2, user1.getFname());
 pstmt.setString(3, user1.getPassword());
 pstmt.setString(4, user1.getNic());
 pstmt.setString(5, user1.getDate_of_birth());
 pstmt.setString(6, user1.getCountry());
 pstmt.setString(7, user1.getProvince());
 pstmt.setString(8, user1.getDistrict());
 pstmt.setString(9, user1.getHousenumber());
 pstmt.setString(10, user1.getStreet());
 pstmt.setString(11, user1.getHometown());
 pstmt.setString(12, user1.getPhonenumber());
 pstmt.setString(13, user1.getGender());
 System.out.println(user1.getEmail());
 pstmt.executeUpdate();
		
	} catch (Exception e) {
		// TODO: handle exception
	}*/
	
	
	    try {
	    	System.out.println("Updating user with ID: " + user1.getId());
	        String query = "UPDATE userinfo SET Fname = ?, password = ?, nic = ?, date_of_birth = ?, country = ?, province = ?, " +
	                       "district = ?, housenumber = ?, street = ?, hometown = ?, phonenumber = ?, gender = ? " +
	                       "WHERE  userid= ?";
System.out.println(user1.getId());
	        PreparedStatement pstmt = DBConnect.getConnection().prepareStatement(query);

	        pstmt.setString(1, user1.getFname());
	        pstmt.setString(2, user1.getPassword());
	        pstmt.setString(3, user1.getNic());
	        pstmt.setString(4, user1.getDate_of_birth());
	        pstmt.setString(5, user1.getCountry());
	        pstmt.setString(6, user1.getProvince());
	        pstmt.setString(7, user1.getDistrict());
	        pstmt.setString(8, user1.getHousenumber());
	        pstmt.setString(9, user1.getStreet());
	        pstmt.setString(10, user1.getHometown());
	        pstmt.setString(11, user1.getPhonenumber());
	        pstmt.setString(12, user1.getGender());
	        pstmt.setInt(13, user1.getId()); // WHERE condition

	        int rowsAffected = pstmt.executeUpdate();
	        System.out.println("Update success. Rows affected: " + rowsAffected);

	    } catch (Exception e) {
	        e.printStackTrace(); // Show error in console for debugging
	    }
	}

public void deleteuser(User user0) {
	try {
		String query ="delete from userinfo where userid='"+user0.getId()+"'  ";
		Statement statement = DBConnect.getConnection().createStatement();
		statement.executeUpdate(query);
	} catch (Exception e) {
		e.printStackTrace();
	}
}
	
public User singledatabuttonuser(User user2) {
	
	try {
		String query="select * from userinfo where userid='"+user2.getId()+"'";
		
		Statement statement =DBConnect.getConnection().createStatement();
		ResultSet re=statement.executeQuery(query);
		
		if(re.next()) {
			user2.setId(re.getInt("userid"));
            user2.setFname(re.getString("Fname"));
            user2.setEmail(re.getString("email"));
            user2.setPassword(re.getString("password"));
            user2.setNic(re.getString("nic"));
            user2.setDate_of_birth(re.getString("date_of_birth"));
            user2.setCountry(re.getString("country"));
            user2.setProvince(re.getString("province"));
            user2.setDistrict(re.getString("district"));
            user2.setHousenumber(re.getString("housenumber"));
            user2.setStreet(re.getString("street"));
            user2.setHometown(re.getString("hometown"));
            user2.setPhonenumber(re.getString("phonenumber"));
            user2.setGender(re.getString("gender"));
            //user2.setNic(re.getString("user"));
			return user2;
			
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return null;
}

	


}
