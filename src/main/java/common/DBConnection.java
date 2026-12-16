package common;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class DBConnection {
	
	public static void closeDB(Connection con, PreparedStatement ps, ResultSet rs){
		if(rs != null) {
			try {
				rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		if(ps != null) {
			try {
				ps.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		if(con != null) {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		
	}
	
	public static Connection getConnection(){
		Connection con = null;
		// 1번째 oracle driver를 읽어온다.
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		}
		// 2번째 : DB에 접속한다.
		
		String db_url = "jdbc:oracle:thin:@1.245.91.229:1521/xe"; //DB주소
		String db_user = "NHTK"; //계정 ID
		String db_password = "Nhtk2026Dev"; //계정 PASSWORD
		
		try {
			con = DriverManager.getConnection(db_url, db_user, db_password);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return con;
	}
}
