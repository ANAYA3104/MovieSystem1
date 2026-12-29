<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="Create account"/>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><c:out value="${title}"/> | Movie Booking</title>
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='7' fill='%23ffb833'/%3E%3Cpath d='M12 9l12 7-12 7z' fill='%23241800'/%3E%3C/svg%3E">
<link rel="stylesheet" href="/css/app.css">
</head>
<body>
<div class="door">
  <section class="art">
    <span class="brand">Movie<b>Booking</b></span>
    <div><h1>Join the audience.</h1><p>Create an account to book tickets.</p></div>
    <div class="seats" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i class="y"></i><i class="y"></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i class="y"></i><i class="y"></i><i class="y"></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></div>
  </section>
  <main class="side"><div class="box">
<h2>Create an account</h2>
<c:if test="${not empty error}"><p class="error" role="alert"><c:out value="${error}"/></p></c:if>
<form:form id="registrationForm" action="/register" method="post" modelAttribute="userRecord">
  <div><label for="name">Full name</label><form:input path="name" id="name" required="true" maxlength="30" autocomplete="name"/></div>
  <div><label for="email">Email</label><form:input path="email" id="email" type="email" required="true" maxlength="30" autocomplete="email"/></div>
  <div><label for="username">Username</label><form:input path="username" id="username" required="true" maxlength="10" autocomplete="username"/><p class="hint">Up to 10 characters</p></div>
  <div class="grid2">
    <div><label for="pass1">Password</label><form:password path="password" id="pass1" required="true" minlength="5" autocomplete="new-password"/></div>
    <div><label for="pass2">Repeat password</label><input type="password" id="pass2" required autocomplete="new-password"></div>
  </div>
  <div><label for="role">Role</label><form:select path="role" id="role"><form:option value="Customer">Customer</form:option><form:option value="Admin">Admin</form:option></form:select></div>
  <button class="btn main wide">Create account</button>
</form:form>
<p class="muted">Already have an account? <a href="/loginpage">Log in</a></p>
<script>
  var a = document.getElementById('pass1'), b = document.getElementById('pass2');
  function check() { b.setCustomValidity(a.value === b.value ? '' : 'The passwords do not match'); }
  a.addEventListener('input', check); b.addEventListener('input', check);
</script>
  </div></main>
</div>
</body>
</html>
