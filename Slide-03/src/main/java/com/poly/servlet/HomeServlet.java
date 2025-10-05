package com.poly.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/")
public class HomeServlet extends HttpServlet {
protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
		throws ServletException, IOException {
    // set condition
	String condition = "1";
	req.setAttribute("condition",condition );
	
	// set items
	String[] items= new String[] {"item 1", "item 2", "item 3"};
	req.setAttribute("items", items);
	
	// set user in session
	HashMap<String, String> userMap= new HashMap<>();
	userMap.put("fullname", "Nguyen Van Teo");
	userMap.put("age", "19");
	HttpSession session = req.getSession();
	session.setAttribute("user",userMap);
	
	// HashMap
	Map<String, Double> diems= new HashMap<>();
	diems.put("toan", 5.0);
	diems.put("ly", 7.0);
	req.setAttribute("map", diems);
	
	// list 
	List<String> tens= new ArrayList<>();
	tens.add("Phượng");
	tens.add("Hồng");
	req.setAttribute("list", tens);
	req.getRequestDispatcher("/views/Home.jsp").forward(req, resp);
	
}
}
