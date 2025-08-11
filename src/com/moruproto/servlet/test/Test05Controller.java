package com.moruproto.servlet.test;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
@WebServlet("/servlet/test05")
public class Test05Controller extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

        response.setCharacterEncoding("utf-8");
        response.setContentType("text/html");


        PrintWriter out = response.getWriter();



        String numberString = request.getParameter("number");

        int number = Integer.parseInt(numberString);


        out.println(""+
                "<html>"+
                    "<head><title>구구단</title></head>"+
                    "<body>"+
                        "<ul>"
        );

        for(int i=1; i<=9; i++){
            out.println("<li>" +number + " X " +i + " = "+ (number * i) + "</li>");
        }
        out.println(""+
                        "</ul>"+
                    "</body>"+
                "</html>"
        );
    }
}
