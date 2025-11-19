package pms;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/password")
public class NewPasswordVaild extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pms","root","root");
			String password=req.getParameter("password");
			String repassword=req.getParameter("repassword");
			
			if(password.equals(repassword)) {
				PreparedStatement ps = con.prepareStatement("update users set password=? where username=?");
				ps.setString(1, repassword);
				ps.setString(2, req.getParameter("username"));
				ps.executeUpdate();
				req.getRequestDispatcher("newpasswordsuccess.jsp").forward(req, resp);
			}
			else
				req.getRequestDispatcher("newpassworderror.jsp").forward(req, resp);
			
			
			
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
