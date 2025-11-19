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

@WebServlet("/search")
public class SearchServletApp extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String query=req.getParameter("query");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pms","root","root");
			
			PreparedStatement ps = con.prepareStatement("select * from product where id=? or name like ? or brand like ?" );
			try{
				ps.setInt(1, Integer.parseInt(query));
			}catch(NumberFormatException e) {
				ps.setInt(1, -1);
			}
			ps.setString(2, "%"+query+"%");
			ps.setString(3, "%"+query+"%");
			
			ResultSet res = ps.executeQuery();
			
			req.setAttribute("rs", res);
			
			req.getRequestDispatcher("search.jsp").forward(req, resp);
			
			ps.close();
			res.close();
			con.close();
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
