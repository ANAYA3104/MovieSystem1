<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Log in"/>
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
    <div><h1>Your seat is waiting.</h1><p>Choose a movie, pick a show and book your seats.</p></div>
    <div class="seats" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i class="y"></i><i class="y"></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i class="y"></i><i class="y"></i><i class="y"></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></div>
  </section>
  <main class="side"><div class="box">
<h2>Log in</h2>
<p class="error" role="alert">Wrong username or password. Please try again.</p>
<form action="/login" method="post">
  <div><label for="username">Username</label><input id="username" name="username" autocomplete="username" required autofocus></div>
  <div><label for="password">Password</label><input id="password" type="password" name="password" autocomplete="current-password" required></div>
  <button class="btn main wide">Log in</button>
</form>
<p class="muted">New here? <a href="/register">Create an account</a></p>
  </div></main>
</div>
</body>
</html>
