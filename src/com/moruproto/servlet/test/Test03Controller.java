package com.moruproto.servlet.test;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/servlet/test03")
public class Test03Controller extends HttpServlet {
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setCharacterEncoding("utf-8");
        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        out.println(""+
                "<html>"+
                    "<head><title>뉴스 기사 출력</title></head>"+
                    "<body>"+
                        "<header><h1>[단독] 고양이가 야옹해</h1></header>"+
                        "<footer>"+
                            "<div>기사 입력시간: 2025/08/07 19:42:42</div>"+
                            "<hr>"+
                            "<div>끝</div>"+
                        "</footer>"+
                    "</body>"+
                "</html>");

    }
}
