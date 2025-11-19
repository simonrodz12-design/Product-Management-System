package pms;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/newuser")
public class NewUserSignup extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pms","root","root");
			
			PreparedStatement ps = con.prepareStatement("insert into users values(?,?,?,?)");
			ps.setString(1, req.getParameter("username"));
			ps.setString(2, req.getParameter("password"));
			ps.setString(3, req.getParameter("email"));
			ps.setLong(4, Long.parseLong(req.getParameter("phone")));
			
			if(ps.executeUpdate()>=1)
				req.getRequestDispatcher("signupsuccess.jsp").forward(req, resp);
			else
				req.getRequestDispatcher("error.jsp").forward(req, resp);
		} catch (SQLIntegrityConstraintViolationException e) {			
			req.getRequestDispatcher("error.jsp").forward(req, resp);			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
