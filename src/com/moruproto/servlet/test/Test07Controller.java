package com.moruproto.servlet.test;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/servlet/test07")
public class Test07Controller  extends HttpServlet {
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html");
//        주소, 결제 카드, 가격 정보를 파라미터로 전달받아, 주문 결과가 브라우저 화면에 그대로 보이도록 서블릿을 작성하세요.
//                아래 조건에 해당할 경우, 지정된 안내 문구를 화면에 표시하세요.
//        전달받은 주소에 서울시가 포함되어 있지 않으면 → 배달 불가 지역입니다 출력
//        전달받은 결제 카드가 신한카드인 경우 → 결제 불가 카드입니다. 출력

        PrintWriter out = response.getWriter();
        String address= request.getParameter("address");
        String payCard= request.getParameter("payCard");
        String priceString= request.getParameter("price");
        int price = Integer.parseInt(priceString);

        out.println(""+
                "<html>"+
                "   <head><title>주문하기</title></head>"+
                "   <body>");

        if(address.contains("서울시")){
            if(!payCard.equals("신한카드")){
                out.println(""+
                        "<h2>" + address + " 배달 준비중</h2>"+
                        "<hr>"+
                        "<div>결제금액 : "+price+"원</div>");
            }else{
                out.println(""+
                        "<h2>결제 불가 카드입니다.</h2>");
            }
        }else{
            out.println(""+
                    "<h2>배달 불가 지역입니다.</h2>");
        }

        out.println(""+
                "   </body>"+
                "</html>");


    }
}
