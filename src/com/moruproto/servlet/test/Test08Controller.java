package com.moruproto.servlet.test;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@WebServlet("/servlet/test08")
public class Test08Controller extends HttpServlet {
    @Override
    public void doGet(HttpServletRequest request ,  HttpServletResponse response) throws IOException {
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html");

//        검색하기
//        검색어를 전달받아, 아래 주어진 리스트에서 해당 검색어가 포함된 문장을 브라우저 화면에 그대로 보여주는 서블릿을 작성하세요.
//        추가 기능: 검색된 단어는 <b> 태그를 이용해 진하게 표시하세요.
        PrintWriter out = response.getWriter();

        List<String> list = new ArrayList<>(Arrays.asList(
                "강남역 최고 맛집 소개합니다.",
                "오늘 기분 좋은 일이 있었네요.",
                "역시 맛집 데이트가 제일 좋네요.",
                "집에 가는 길에 동네 맛집 가서 안주 사갑니다.",
                "자축 저 오늘 생일 이에요."));

        String searchWord = request.getParameter("searchWord");

        out.println(""+
                "<html>\n"+
                "   <head><title>주문하기</title></head>\n"+
                "   <body>\n");

        for(int i = 0 ; i< list.size(); i++){
            if(list.get(i).contains(searchWord)){

                String[] words =list.get(i).split(searchWord);
                for(int j= 0 ; j < words.length; j++){
                    out.println(words[j]);
                    if(j!=words.length-1){
                        out.println("<b>"+searchWord+"</b>");
                    }

                }
                out.println("<hr>\n");
            }
        }
        /*
        for(String text:list) {
            if(text.contains(keyword)){
                String newText = text.replace(keyword, "<b>"+keyword+"</b>");
                out.println("   <div>" + newText + "</div> <hr>");
            }
        }
         */

        out.println(""+
                "   </body>\n"+
                "</html>\n");


    }
}
