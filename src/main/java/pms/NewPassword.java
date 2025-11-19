package pms;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/newpassword")
public class NewPassword extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pms","root","root");
		
		PreparedStatement ps = con.prepareStatement("select * from users where username=? and email=? and phone=?");
		ps.setString(1,req.getParameter("username"));
		ps.setString(2, req.getParameter("email"));
		ps.setLong(3, Long.parseLong(req.getParameter("phone")));
		ResultSet res = ps.executeQuery();
		
		if(res.next()) {
			req.setAttribute("username", req.getParameter("username"));
			req.getRequestDispatcher("newpassword.jsp").forward(req, resp);
			
		}
		else
			req.getRequestDispatcher("invaliduser.jsp").forward(req, resp);
		

		con.close();
		res.close();
		ps.close();
				
	} catch (ClassNotFoundException | SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	}
}
