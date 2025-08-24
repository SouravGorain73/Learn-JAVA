package master;
import java.sql.*;

class TestConnection{
	private Connection cn  = null;
	private Statement st = null;
	private PreparedStatement ps = null;
	private ResultSet rs = null;
	private String select_sql = "select * from Product";
	private String insert_sql = "insert into product values(?, ?, ?, ?)";
	private String delete_sql = "delete from product where pid=?";
	private String update_sql = "update product set pname=?, pqty=?, price=? where pid=?";
	private String pname_sql = "select * from product where pname=?";
	
	public void pNameData(String pName) {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
		ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(pname_sql);
		ps.setString(1, pName);
		rs = ps.executeQuery();	//Storing Data
		while(rs.next()) {
			System.out.println(rs.getString(1) + " --> " + rs.getString(2) + " --> " + rs.getInt(3) + " --> " + rs.getDouble(4));
		}
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public void updateData() {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
		ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(update_sql);
		ps.setString(1, "LAPTOP");
		ps.setInt(2, 7);
		ps.setDouble(3, 50000.00);
		ps.setString(4, "P2");
		ps.executeUpdate();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public void deleteData() {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
		ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(delete_sql);
		ps.setString(1, "P3");
		ps.executeUpdate();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public void insertData() {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
		ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		ps = cn.prepareStatement(insert_sql);
		ps.setString(1, "P3");
		ps.setString(2, "TAB");
		ps.setInt(3, 10);
		ps.setDouble(4, 22000.00);
		ps.executeUpdate();	//Storing Data
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
	
	public void getData() {
		try {
//		Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//		cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
		ConnectionFactory con = new ConnectionFactory();
		cn = con.getConn();
		st=cn.createStatement();	//Creating the Statement
		rs = st.executeQuery(select_sql);	//Execute the query and store the data into Result Set
		while(rs.next()) {
			System.out.println(rs.getString(1) + " --> " + rs.getString(2) + " --> " + rs.getInt(3) + " --> " + rs.getDouble(4));
		}
		}
//		catch(ClassNotFoundException ce) {
//			ce.printStackTrace();
//		}
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
}
public class Java_Mysql_Connection {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		TestConnection ts = new TestConnection();
		//ts.insertData();
//		ts.updateData();
//		ts.deleteData();
//		ts.getData();
		ts.pNameData("LAPTOP");
	}

}
