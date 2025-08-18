<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<html lang="ko">
<head>
    <meta charset="utf-8">
    <title>배탈의 민족 검색</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
</head>
<body>
<%
    List<Map<String, Object>> list = new ArrayList<>();
    Map<String, Object> map = new HashMap<String, Object>() {{ put("name", "버거킹"); put("menu", "햄버거"); put("point", 4.3); }};
    list.add(map);
    map = new HashMap<String, Object>() {{ put("name", "BBQ"); put("menu", "치킨"); put("point", 3.8); }};
    list.add(map);
    map = new HashMap<String, Object>() {{ put("name", "교촌치킨"); put("menu", "치킨"); put("point", 4.1); }};
    list.add(map);
    map = new HashMap<String, Object>() {{ put("name", "도미노피자"); put("menu", "피자"); put("point", 4.5); }};
    list.add(map);
    map = new HashMap<String, Object>() {{ put("name", "맥도날드"); put("menu", "햄버거"); put("point", 3.8); }};
    list.add(map);
    map = new HashMap<String, Object>() {{ put("name", "BHC"); put("menu", "치킨"); put("point", 4.2); }};
    list.add(map);
    map = new HashMap<String, Object>() {{ put("name", "반올림피자"); put("menu", "피자"); put("point", 4.3); }};
    list.add(map);

    //
    String searchingMenu= request.getParameter("searchingMenu");
    String pointCondition =request.getParameter("point4condition");

%>
    <div class="container">
        <header><h2 class="text-center">검색 결과</h2></header>
        <section>
            <div>
                <table>
                    <thead>
                        <tr>
                            <td>메뉴</td>
                            <td>상호</td>
                            <td>별점</td>
                        </tr>
                    </thead>
                    <tbody>
                    <% if(pointCondition.equals("on") ){%>

                        <% for(int i= 0  ; i <list.size();i++) {%>
                            <% if((searchingMenu.equals(list.get(i).get("menu")))&& ((Double)list.get(i).get("point") >= 4.0) ){%>

                                <tr>
                                    <td><%=list.get(i).get("menu")%></td>
                                    <td><%=list.get(i).get("name")%></td>
                                    <td><%=list.get(i).get("point")%></td>
                                </tr>
                            <% } %>
                        <% } %>

                    <% }else if(pointCondition == null){ %>
                        <% for(int i= 0  ; i <list.size();i++) {%>
                            <% if(searchingMenu.equals(list.get(i).get("menu"))){%>
                            <tr>
                                <td><%=list.get(i).get("menu")%></td>
                                <td><%=list.get(i).get("name")%></td>
                                <td><%=list.get(i).get("point")%></td>
                            </tr>
                            <% } %>
                        <% } %>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </section>
    </div>
</body>
</html>
