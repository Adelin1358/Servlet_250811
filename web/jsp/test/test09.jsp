<%@ page import="java.util.Map" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashMap" %><%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 19.
  Time: 오후 7:20
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>IPTV 채널 목록</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
    <link href="/jsp/test/style.css" rel="stylesheet" />
</head>
<body>
<%
    List<Map<String, String>> channelList = new ArrayList<>();
    Map<String, String> map = new HashMap<String, String>() {{ put("ch", "5"); put("name", "SBS"); put("category", "지상파"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "7"); put("name", "KBS2"); put("category", "지상파"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "9"); put("name", "KBS1"); put("category", "지상파"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "11"); put("name", "MBC"); put("category", "지상파"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "54"); put("name", "OCN"); put("category", "영화"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "56"); put("name", "Screen"); put("category", "영화"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "57"); put("name", "Mplex"); put("category", "영화"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "30"); put("name", "KBS 드라마"); put("category", "드라마"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "32"); put("name", "MBC 드라마"); put("category", "드라마"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "34"); put("name", "Olive"); put("category", "드라마"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "3"); put("name", "tvN"); put("category", "예능"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "28"); put("name", "MBC Every1"); put("category", "예능"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "48"); put("name", "JTBC2"); put("category", "예능"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "49"); put("name", "E채널"); put("category", "예능"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "120"); put("name", "SPOTV"); put("category", "스포츠"); }};
    channelList.add(map);
    map = new HashMap<String, String>() {{ put("ch", "121"); put("name", "KBSN 스포츠"); put("category", "스포츠"); }};
    channelList.add(map);

    String searchCategory= request.getParameter("searchCategory");
%>
    <div class="container ">
        <header class=" d-flex justify-content-center align-items-center">
            <h1 class="text-danger">Sk broadband IPTV</h1>
        </header>
        <nav class="bg-danger ">
            <ul class="nav nav-fill font-weight-bold ">
                <li class = "nav-item mt-3"><a class="nav-link text-light" href="/jsp/test/test09.jsp">전체</a></li>
                <li class = "nav-item mt-3"><a class="nav-link text-light" href="/jsp/test/test09.jsp?searchCategory=지상파">지상파</a></li>
                <li class = "nav-item mt-3"><a class="nav-link text-light" href="/jsp/test/test09.jsp?searchCategory=드라마">드라마</a></li>
                <li class = "nav-item mt-3"><a class="nav-link text-light" href="/jsp/test/test09.jsp?searchCategory=예능">예능</a></li>
                <li class = "nav-item mt-3"><a class="nav-link text-light" href="/jsp/test/test09.jsp?searchCategory=예능">영화</a></li>
                <li class = "nav-item mt-3"><a class="nav-link text-light" href="/jsp/test/test09.jsp?searchCategory=스포츠">스포츠</a></li>
            </ul>
        </nav>
        <section class=" ">
            <div>
                <table class="table text-center">
                    <thead>
                        <tr>
                            <th>채널</th>
                            <th>채널명</th>
                            <th>카테고리</th>
                        </tr>
                    </thead>
                    <tbody>

                    <% for(Map<String, String> channel : channelList ){%>
                        <% if( searchCategory == null ||searchCategory.equals(channel.get("category"))){%>
                        <tr>
                            <td><%=channel.get("ch")%></td>
                            <td><%=channel.get("name")%></td>
                            <td><%=channel.get("category")%></td>
                        </tr>
                        <% }%>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </section>
        <footer class="text-center small text-secondary justify-content-center mt-5">
            <div class="copyright">Copyright (C) 2028 Tube all rights reserved.</div>
        </footer>
    </div>
</body>
</html>
