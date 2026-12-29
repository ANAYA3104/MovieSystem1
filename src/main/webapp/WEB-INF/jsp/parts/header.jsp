<%@ page pageEncoding="UTF-8"%>
<c:set var="admin" value="${pageContext.request.isUserInRole('ADMIN')}"/>
<c:set var="user" value="${pageContext.request.userPrincipal.name}"/>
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
<header class="top">
  <div class="wrap">
    <a class="brand" href="/index">Movie<b>Booking</b></a>
    <c:if test="${not empty user}">
    <nav aria-label="Main">
      <c:choose>
        <c:when test="${admin}">
          <a href="/index" class="${on=='home' ? 'on' : ''}">Dashboard</a>
          <a href="/movieReport" class="${on=='movies' ? 'on' : ''}">Movies</a>
          <a href="/showTimeReport" class="${on=='shows' ? 'on' : ''}">Show times</a>
          <a href="/movieBookings" class="${on=='bookings' ? 'on' : ''}">Bookings</a>
        </c:when>
        <c:otherwise>
          <a href="/movieReport" class="${on=='movies' ? 'on' : ''}">Movies</a>
          <a href="/showTimeReport" class="${on=='shows' ? 'on' : ''}">Show times</a>
          <a href="/movieBookings" class="${on=='bookings' ? 'on' : ''}">Bookings</a>
          <a href="/cancelTicket" class="${on=='cancel' ? 'on' : ''}">Cancel a ticket</a>
        </c:otherwise>
      </c:choose>
    </nav>
    <div class="who">
      <span class="name"><c:out value="${user}"/></span>
      <span class="role">${admin ? 'Admin' : 'Customer'}</span>
      <a class="btn small" href="/logout">Log out</a>
    </div>
    </c:if>
  </div>
</header>
<main class="wrap">
