<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 14.
  Time: 오후 6:50
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>길이 변환</title>
</head>
<body>
<%
    int lengthCm = Integer.parseInt(request.getParameter("lengthCm"));

    String[] unitArray = request.getParameterValues("unit");
    String unitString="";

    for(int i = 0; i< unitArray.length;i++){
        if(unitArray[i].equals("inch")){
            unitString += (lengthCm / 2.54) + " inch <br> ";
        }else if(unitArray[i].equals("yard")){
            unitString += (lengthCm / 91.44) +" yard <br> ";
        }else if(unitArray[i].equals("feet")){
            unitString += (lengthCm / 30.48) + " feet <br> ";
        }else if(unitArray[i].equals("meter")){
            unitString += (lengthCm / 100.0) + " meter <br> ";
        }else{
            return ;
        }
    }

%>

<%!
//    String unitString="";
//    public void printLengthUnit( int lengthCm,String[] unitArray){
//        for(int i = 0; i< unitArray.length;i++){
//            if(unitArray[i].equals("inch")){
//                unitString += (lengthCm / 2.54)+"inch\n";
//            }else if(unitArray[i].equals("yard")){
//                unitString += (lengthCm / 91.44) +"yard\n";
//            }else if(unitArray[i].equals("feet")){
//                unitString += (lengthCm / 30.48)+"feet\n";
//            }else if(unitArray[i].equals("meter")){
//                unitString += (lengthCm / 100)+"meter\n";
//            }else{
//                return ;
//            }
//        }
//    }
%>
    <div class="container">
        <header><h2>변환 결과</h2></header>
        <section>
            <div><%=lengthCm%>cm</div>
            <br>
            <div>
                <%= unitString %>
            </div>
        </section>
    </div>
</body>
</html>
