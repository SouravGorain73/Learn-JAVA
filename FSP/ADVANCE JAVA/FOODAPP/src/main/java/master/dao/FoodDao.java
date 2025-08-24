package master.dao;
import java.sql.*;

import master.dto.FoodDto;
//import master.ConnectionFactory;
import master.utilities.ConnectionFactory;

public class FoodDao {
	private Connection cn  = null;
	private Statement st = null;
	private PreparedStatement ps = null;
	private ResultSet rs = null;
	private String select_sql = "select * from FOODS";
	private String insert_sql = "insert into FOODS values(?, ?, ?)";
	private String delete_sql = "delete from FOODS where fid=?";
	private String update_sql = "update FOODS set fname=?, price=? where fid=?";
	private String search_sql = "select * from FOODS where fid=?";
	
	public ResultSet getData() {
		try {
//			Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//			cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//			ConnectionFactory con = new ConnectionFactory();
//			cn = con.getConn();
			master.utilities.ConnectionFactory con = new ConnectionFactory();
			cn = con.getConn();
			st=cn.createStatement();
			rs=st.executeQuery(select_sql);
			}
//			catch(ClassNotFoundException ce) {
//				ce.printStackTrace();
//			}
			catch(SQLException se) {
				se.printStackTrace();
			}
		return rs;
	}
	public void insertData(FoodDto fdto) {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//		ConnectionFactory con = new ConnectionFactory();
//		cn = con.getConn();
		master.utilities.ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(insert_sql);
		ps.setString(1, fdto.getFid());
		ps.setString(2, fdto.getFname());
		ps.setDouble(3, fdto.getPrice());
		ps.executeUpdate();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public void deleteData(FoodDto fdto) {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
		master.utilities.ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(delete_sql);
		ps.setString(1, fdto.getFid());
		ps.executeUpdate();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public void updateData(FoodDto fdto) {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//		ConnectionFactory con = new ConnectionFactory();
//		cn = con.getConn();
		master.utilities.ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(update_sql);
		ps.setString(1, fdto.getFname());
		ps.setDouble(2, fdto.getPrice());
		ps.setString(3, fdto.getFid());
		ps.executeUpdate();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public ResultSet searchData(String fid) {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
		master.utilities.ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(search_sql);
		ps.setString(1, fid);
		rs=ps.executeQuery();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
		return rs;
	}
}
