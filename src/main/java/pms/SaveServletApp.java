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


@WebServlet("/signin")
public class SaveServletApp extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
        try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			Connection con= DriverManager.getConnection("jdbc:mysql://localhost:3306/pms","root", "root");
			
			PreparedStatement ps= con.prepareStatement("insert into product values(?,?,?,?)");
			ps.setInt(1, Integer.parseInt(req.getParameter("id")));
			ps.setString(2, req.getParameter("name"));
			ps.setDouble(3, Double.parseDouble(req.getParameter("price")));
			ps.setString(4, req.getParameter("brand"));
			
			int rows=ps.executeUpdate();
			
			if(rows==1)
				req.getRequestDispatcher("addproduct.jsp").forward(req, resp);
			else 
				req.getRequestDispatcher("exist.jsp").forward(req, resp);
			
			ps.close();
			con.close();
        }catch (SQLIntegrityConstraintViolationException e) {
        	req.getRequestDispatcher("exist.jsp").forward(req, resp);
        }catch (ClassNotFoundException | SQLException e) {
				e.printStackTrace();
			}
	}
	

}
