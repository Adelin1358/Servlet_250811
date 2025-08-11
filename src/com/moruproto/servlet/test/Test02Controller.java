package com.moruproto.servlet.test;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;

public class Test02Controller extends HttpServlet {
    @Override
    public void doGet(HttpServletRequest request , HttpServletResponse response)throws IOException {

        response.setCharacterEncoding("utf-8");
        response.setContentType("text/plain");

        PrintWriter out = response.getWriter();

        Date date = new Date();
        SimpleDateFormat formatter = new SimpleDateFormat("현재시간은 HH시 mm분 ss초");
        String dateTimeSetting= formatter.format(date);

        out.println(dateTimeSetting);
    }
}
