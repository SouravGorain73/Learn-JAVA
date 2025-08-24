package master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
//import java.sql.ResultSet;
import java.sql.SQLException;
//import java.sql.Statement;

import master.dto.RegisterDto;
import master.utilities.ConnectionFactory;

public class RegisterDao {
	private Connection cn  = null;
//	private Statement st = null;
	private PreparedStatement ps = null;
	private ResultSet rs = null;
	private String check_login_sql = "select * from register where uname=? and pass=?";
	private String insert_sql = "insert into register values(?, ?, ?)";
	
	public void insertData(RegisterDto rdto) {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//		ConnectionFactory con = new ConnectionFactory();
//		cn = con.getConn();
		master.utilities.ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(insert_sql);
		ps.setString(1, rdto.getUname());
		ps.setString(2, rdto.getPass());
		ps.setString(3, rdto.getNm());
		ps.executeUpdate();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public boolean checkLogin(String uname, String pass) {
		boolean flag = false;
		try {
//			Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//			cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//			ConnectionFactory con = new ConnectionFactory();
//			cn = con.getConn();
			master.utilities.ConnectionFactory con = new ConnectionFactory();
			cn = con.getConn();
			ps = cn.prepareStatement(check_login_sql);
			ps.setString(1, uname);
			ps.setString(2, pass);
			rs = ps.executeQuery();	//Storing Data
			if(rs.next()) {
				flag = true;
			}
			}
//			catch(ClassNotFoundException ce) {
//				ce.printStackTrace();
//			}
			catch(SQLException se) {
				se.printStackTrace();
			}
		return flag;
	}
}
