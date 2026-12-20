<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>NCART | Logout</title>
</head>

<body>

<center>
    <h1>
        <%
            String data = (String) request.getAttribute("msg");

            if (data != null) {
                out.println(data);
            }
        %>
    </h1>
</center>

<jsp:include page="index.html" />

</body>
</html>
