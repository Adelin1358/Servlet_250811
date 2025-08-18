<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 14.
  Time: 오후 6:47
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>사칙연산</title>
</head>
<body>
<%
    int number1 = Integer.parseInt(request.getParameter("number1"));
    int number2 = Integer.parseInt(request.getParameter("number2"));
    String operator = request.getParameter("operator");
%>
<%!
    public double calculateResult(int number1, String operator, int number2){
        switch (operator) {
            case "+" :
                return number1+number2;
            case "-" :
                return number1-number2;
            case "X" :
                return number1*number2;
            case "÷" :
                return number1/number2;
            default:
                break;
        }
        return 0;
    }

%>
    <div class="container">
        <header>
            <h2>계산 결과</h2>
        </header>
        <section>
            <div><%=number1%> <%=operator%> <%=number2%> = <%=calculateResult(number1,operator,number2)%></div>
        </section>
    </div>
</body>
</html>
