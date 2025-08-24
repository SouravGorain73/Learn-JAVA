package master.utilities;

import java.sql.*;
public class ConnectionFactory {
	private Connection cn = null;
	public Connection getConn() {	//(Onetime changes will be required for any changes of password etc)
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
			cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/FOODSAPPDB","root","sourav");	//ESTABLISH THE CONNECTION === (MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
			
			}
			catch(ClassNotFoundException ce) {
				ce.printStackTrace();
			}
			catch(SQLException se) {
				se.printStackTrace();
			}
		return cn;
	}
}
