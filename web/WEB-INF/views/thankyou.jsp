<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.murach.survey.model.Survey"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
  Survey s = (Survey) request.getAttribute("data");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thank You</title>
<style>
  body{font-family:Arial,Helvetica,sans-serif;margin:24px}
  .header{display:flex;align-items:center;gap:16px;margin-bottom:20px}
  .header img{height:56px}
  .box{border:1px solid #ddd;padding:12px;border-radius:6px;max-width:540px}
</style>
</head>
<body>
  <div class="header">
    <img src="<c:url value='/images/murach_logo.png'/>" alt="Murach Books">
    <h2 style="margin:0">Thanks for taking our survey!</h2>
  </div>

  <div class="box">
    <p><b>Name:</b> <%= s.getFirstName() %> <%= s.getLastName() %></p>
    <p><b>Email:</b> <%= s.getEmail() %></p>
    <p><b>Date of Birth:</b> <%= s.getDob()==null ? "" : s.getDob() %></p>
    <p><b>Heard from:</b> <%= s.getHeardFrom() %></p>
    <p><b>New CDs & offers:</b> <%= s.isLikeNewReleases() ? "Yes" : "No" %></p>
    <p><b>Email announcements:</b> <%= s.isLikeEmailAnnouncements() ? "Yes" : "No" %></p>
    <p><b>Contact by:</b> <%= s.getContactMethod() %></p>
  </div>
  
  <p style="margin-top:12px">
    <a href="<c:url value='/survey'/>">Back</a>
  </p>
</body>
</html>
