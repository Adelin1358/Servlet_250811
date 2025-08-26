<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 20.
  Time: 오후 7:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>멜롱 사이트</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
    <link href="/jsp/test/style10.css" rel="stylesheet" />
</head>
<body>
<%
    Map<String, Object> artistInfo = new HashMap<>();
    artistInfo.put("name", "아이유");
    artistInfo.put("debute", 2008);
    artistInfo.put("agency", "EDAM엔터테인먼트");
    artistInfo.put("photo", "https://musicmeta-phinf.pstatic.net/artist/000/112/112579.jpg?type=ff300_300");

    List<Map<String, Object>> musicList = new ArrayList<>();

    Map<String, Object> musicInfo = new HashMap<>();
    musicInfo.put("id", 1);
    musicInfo.put("title", "팔레트");
    musicInfo.put("album", "Palette");
    musicInfo.put("singer", "아이유");
    musicInfo.put("thumbnail", "https://musicmeta-phinf.pstatic.net/album/002/000/2000240.jpg?type=r360Fll");
    musicInfo.put("time", 217);
    musicInfo.put("composer", "아이유");
    musicInfo.put("lyricist", "아이유");
    musicList.add(musicInfo);

    musicInfo = new HashMap<>();
    musicInfo.put("id", 2);
    musicInfo.put("title", "좋은날");
    musicInfo.put("album", "Real");
    musicInfo.put("singer", "아이유");
    musicInfo.put("thumbnail", "https://musicmeta-phinf.pstatic.net/album/000/184/184117.jpg?type=r360Fll");
    musicInfo.put("time", 233);
    musicInfo.put("composer", "이민수");
    musicInfo.put("lyricist", "김이나");
    musicList.add(musicInfo);

    musicInfo = new HashMap<>();
    musicInfo.put("id", 3);
    musicInfo.put("title", "밤편지");
    musicInfo.put("album", "palette");
    musicInfo.put("singer", "아이유");
    musicInfo.put("thumbnail", "https://musicmeta-phinf.pstatic.net/album/002/000/2000240.jpg?type=r360Fll");
    musicInfo.put("time", 253);
    musicInfo.put("composer", "제휘,김희원");
    musicInfo.put("lyricist", "아이유");
    musicList.add(musicInfo);

    musicInfo = new HashMap<>();
    musicInfo.put("id", 4);
    musicInfo.put("title", "삐삐");
    musicInfo.put("album", "삐삐");
    musicInfo.put("singer", "아이유");
    musicInfo.put("thumbnail", "https://musicmeta-phinf.pstatic.net/album/002/559/2559408.jpg?type=r360Fll");
    musicInfo.put("time", 194);
    musicInfo.put("composer", "이종훈");
    musicInfo.put("lyricist", "아이유");
    musicList.add(musicInfo);

    musicInfo = new HashMap<>();
    musicInfo.put("id", 5);
    musicInfo.put("title", "스물셋");
    musicInfo.put("album", "CHAT-SHIRE");
    musicInfo.put("singer", "아이유");
    musicInfo.put("thumbnail", "https://musicmeta-phinf.pstatic.net/album/000/592/592471.jpg?type=r360Fll");
    musicInfo.put("time", 194);
    musicInfo.put("composer", "아이유,이종훈,이채규");
    musicInfo.put("lyricist", "아이유");
    musicList.add(musicInfo);

    musicInfo = new HashMap<>();
    musicInfo.put("id", 6);
    musicInfo.put("title", "Blueming");
    musicInfo.put("album", "Love poem");
    musicInfo.put("singer", "아이유");
    musicInfo.put("thumbnail", "https://musicmeta-phinf.pstatic.net/album/003/399/3399860.jpg?type=r360Fll");
    musicInfo.put("time", 217);
    musicInfo.put("composer", "아이유,이종훈,이채규");
    musicInfo.put("lyricist", "아이유");
    musicList.add(musicInfo);

    //
    String idString= request.getParameter("id");
    String songName = request.getParameter("songName");
%>
<div class="container">
    <header class=" d-flex">
        <div class="logo d-flex align-items-center">
            <h1 class="text-success">Melong</h1>
        </div>
        <div class="search d-flex align-items-center">
            <div class="input-group mb-2 ml-3">
                <input type="text" class="form-control " placeholder="Recipient's username" aria-label="Recipient's username" aria-describedby="button-addon2">
                <button class="btn btn-outline-secondary bg-success" type="button" id="button-addon2">Button</button>
            </div>
        </div>
    </header>
    <nav class="">
        <ul class="nav font-weight-bold">
            <li><a href="#" class="nav-link text-dark">멜롱 차트</a></li>
            <li><a href="#" class="nav-link text-dark">최신 음악</a></li>
            <li><a href="#" class="nav-link text-dark">장르 음악</a></li>
            <li><a href="#" class="nav-link text-dark">멜롱DJ</a></li>
            <li><a href="#" class="nav-link text-dark">뮤직 어워드</a></li>
        </ul>
    </nav>
    <section class="main-content">
        <div><h2>곡 정보</h2></div>
        <div class="artist-info border-success border border-2 d-flex p-3">
            <% for(int i= 0; i<musicList.size();i++){%>
            <% if( songName==null && idString.equals(musicList.get(i).get("id")) ){ %>
                <div>
                    <img width="150" src="<%=musicList.get(i).get("thumbnail")%>">
                </div>
                <div class="ml-4">
                    <h1><%=musicList.get(i).get("title")%></h1>
                    <div><%=musicList.get(i).get("singer")%></div>

                    <div>앨범 <%= musicList.get(i).get("album")%></div>
                    <div>재생시간 <%= musicList.get(i).get("time")%> 초 </div>
                    <div>작곡가 <%= musicList.get(i).get("composer")%></div>
                    <div>작사가 <%= musicList.get(i).get("lyricist")%></div>
                </div>
                <% } %>
                <% if( idString == null && songName.equals(musicList.get(i).get("title"))) { %>
                <div>
                    <img width="150" src="<%=musicList.get(i).get("thumbnail")%>">
                </div>
                <div class="ml-4">
                    <h1><%=musicList.get(i).get("title")%></h1>
                    <div><%=musicList.get(i).get("singer")%></div>

                    <div>앨범 <%= musicList.get(i).get("album")%></div>
                    <div>재생시간 <%= musicList.get(i).get("time")%> 초 </div>
                    <div>작곡가 <%= musicList.get(i).get("composer")%></div>
                    <div>작사가 <%= musicList.get(i).get("lyricist")%></div>
                </div>
                <% } %>
            <% } %>
        </div>
        <div class="song-list mt-3">
            <h3>가사</h3>
            <div>가사 정보 없음</div>
        </div>
    </section>
    <footer class="text-center small text-secondary justify-content-center mt-5">
        <div class="copyright">Copyright (C) 2028 Tube all rights reserved.</div>
    </footer>
</div>
</body>
</html>
