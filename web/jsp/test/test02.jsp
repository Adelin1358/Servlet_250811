<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 13.
  Time: 오후 8:05
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>BMI 수치 결과</title>
</head>
<body>

<%!
    public double getBmi(int height, int weight){
        double bmi = weight / ((height / 100.0) * (height / 100.0));
        return bmi;
    }

    public String getResult(double bmi){
        if(bmi<18.5){
            return "저체중";
        }else if(bmi<25){
            return "정상";
        }else if(bmi<30){
            return "과체중";
        }else{
            return "비만";
        }
    }
%>

<%
    String heightString = request.getParameter("height");
    String weightString = request.getParameter("weight");

    int height = Integer.parseInt(heightString);
    int weight = Integer.parseInt(weightString);

    double bmi = getBmi(height,weight);
    String result = getResult(bmi);

%>

    <header><h2>BMI 측정 결과</h2></header>
    <section>
        <div>당신은 <%=result%>입니다</div>
        <div>BMI 수치 :  <%=bmi%></div>
    </section>
</body>
</html>
