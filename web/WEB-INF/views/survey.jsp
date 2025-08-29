<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Lấy ngày hôm nay để đặt làm max cho ngày sinh
    String today = java.time.LocalDate.now().toString(); // yyyy-MM-dd
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Survey</title>
<style>
  body{font-family:Arial,Helvetica,sans-serif;margin:24px}
  .header{display:flex;align-items:center;gap:16px;margin-bottom:20px}
  .header img{height:56px}
  label{display:inline-block;width:140px;margin:6px 0}
  .row{margin:4px 0}
  .error{color:#b00020;margin:6px 0}
</style>
</head>
<body>
  <div class="header">
    <img src="<c:url value='/images/murach_logo.png'/>" alt="Murach Books">
    <h2 style="margin:0">Survey</h2>
  </div>

  <p>If you have a moment, we’d appreciate it if you would fill out this survey.</p>

  <form action="<c:url value='/survey'/>" method="post">
    <h3>Your information:</h3>

    <div class="row">
      <label>First Name</label>
      <input type="text" name="firstName" required>
    </div>
    <div class="row">
      <label>Last Name</label>
      <input type="text" name="lastName" required>
    </div>
    <div class="row">
      <label>Email</label>
      <input type="email" name="email" required>
    </div>
    <div class="row">
      <label>Date of Birth</label>
      <input id="dob"
             type="date"
             name="dob"
             min="1900-01-01"
             max="<%= today %>"
             required
             onkeydown="return false;"
             onpaste="return false;"
             onclick="this.showPicker && this.showPicker()"
             onfocus="this.showPicker && this.showPicker()">
    </div>

    <c:if test="${not empty dateError}">
      <div class="error">${dateError}</div>
    </c:if>

    <h3>How did you hear about us?</h3>
    <div class="row">
      <input type="radio" name="heardFrom" value="Search engine" checked> Search engine
      <input type="radio" name="heardFrom" value="Word of mouth"> Word of mouth
      <input type="radio" name="heardFrom" value="Social Media"> Social Media
      <input type="radio" name="heardFrom" value="Other"> Other
    </div>

    <h3>Would you like to receive announcements about new CDs and special offers?</h3>
    <div class="row">
      <input type="checkbox" name="likeNewReleases"> YES, I'd like that.
    </div>
    <div class="row">
      <input type="checkbox" name="likeEmailAnnouncements"> YES, please send me email announcements.
    </div>

    <div class="row">
      <label>Please contact me by:</label>
      <select name="contactMethod">
        <option>Email or postal mail</option>
        <option>Email only</option>
        <option>Postal mail only</option>
      </select>
    </div>

    <div class="row" style="margin-top:10px">
      <button type="submit">Submit</button>
    </div>
  </form>

  <script>
    (function () {
      const el = document.getElementById('dob');
      el.addEventListener('change', function () {
        if (!this.value) return;
        if (this.min && this.value < this.min) this.value = this.min;
        if (this.max && this.value > this.max) this.value = this.max;
      });
    })();
  </script>
</body>
</html>
