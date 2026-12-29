<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Dashboard"/>
<c:set var="on" value="home"/>
<%@ include file="parts/header.jsp" %>
<div class="head"><div><h1>Dashboard</h1></div>
  <div class="actions"><a class="btn" href="/addShowTime">Add show time</a><a class="btn main" href="/addMovie">Add movie</a></div></div>
<div class="stats">
  <div class="panel stat"><p>Movies</p><div class="num">${movieCount}</div></div>
  <div class="panel stat"><p>Show times</p><div class="num">${showTimeCount}</div></div>
  <div class="panel stat"><p>Seats sold</p><div class="num">${seatsSold}</div></div>
  <div class="panel stat"><p>Ticket sales</p><div class="num">&#8377;<fmt:formatNumber value="${sales}" maxFractionDigits="2"/></div></div>
</div>
<section class="panel">
  <div class="bar"><h2>Latest bookings</h2><a href="/movieBookings">See all bookings</a></div>
  <%@ include file="parts/ticketTable.jsp" %>
</section>
<%@ include file="parts/footer.jsp" %>
