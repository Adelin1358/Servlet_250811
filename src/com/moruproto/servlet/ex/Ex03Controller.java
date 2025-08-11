package com.moruproto.servlet.ex;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/servlet/ex03")
public class Ex03Controller extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

        response.setCharacterEncoding("utf-8");
        response.setContentType("application/json");
        //response.setContentType("text/html");
        //이름과 생년월일을 전달 받고
        //이름과 나이를 html로 구성

        PrintWriter out = response.getWriter();

        //request에서 name이란 파라미터 이름으로값을 꺼낼테니 name이라는 이름을 전달해라
        request.getParameter("name");
        String name= request.getParameter("name");
        //request에서 birthday이란 파라미터 이름으로 20031008형식으로 생년월일 을 꺼내 쓸테니
        //birthday라는 이름으로 생년월일을 전달해라

        String birthday = request.getParameter("birthday");
        String yearString = birthday.substring(0,4);
        int year = Integer.parseInt(yearString);

        int age = 2025 - year + 1 ;

        //이름과 나이 데이터를 응답애 담는다.
        // 최정우 , 24
        // 응답에 데이터만 담기 위한 !!문자열!!규격
        // JSON(Javascript Object Notation)
        // ["최정우", "김신", "유우성"]
        // {"name":"최정우", "age":24}
        //

        out.println("{\"name\":\"" + name + "\", \"age\":" + age + "}");

//        out.println(""+
//                "<html>"+
//                "   <head><title>"+name+"</title></head>\n"+
//                "   <body>\n"+
//                "       <h3>이름 : "+ name + "</h3>\n"+
//                "       <h3>나이 : "+ age +  "</h3>\n"+
//                "   </body>"+
//                "</html>");

    }
}
