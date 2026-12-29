<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Booking confirmed"/>
<c:set var="on" value="bookings"/>
<%@ include file="parts/header.jsp" %>
<div class="head center" style="justify-content:center"><div><h1>Booking confirmed</h1><p>Enjoy the movie!</p></div></div>
<div class="ticket">
  <div class="left"><h2><c:out value="${ticket.movieName}"/></h2>
    <dl>
      <div><dt>Show</dt><dd><c:out value="${ticket.showTimeName}"/></dd></div>
      <div><dt>Seats</dt><dd>${ticket.numberOfSeatBooking} ${ticket.seatType=='royal' ? 'Royal' : 'Premier'}</dd></div>
      <div><dt>Status</dt><dd><c:out value="${ticket.status}"/></dd></div>
      <div><dt>Transaction ID</dt><dd>${ticket.transactionId}</dd></div>
    </dl></div>
  <div class="stub"><div>Ticket number<div class="num">${ticket.ticketId}</div></div><div>Total<div class="num">&#8377;<fmt:formatNumber value="${ticket.amountPayable}" maxFractionDigits="2"/></div></div></div>
</div>
<div class="actions" style="justify-content:center;margin-top:24px"><a class="btn main" href="/movieBookings">See bookings</a><a class="btn" href="/movieReport">Book another movie</a></div>
<%@ include file="parts/footer.jsp" %>
