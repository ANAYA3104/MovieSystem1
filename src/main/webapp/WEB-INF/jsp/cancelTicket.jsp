<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Cancel a ticket"/>
<c:set var="on" value="cancel"/>
<%@ include file="parts/header.jsp" %>
<div class="narrow"><div class="head"><div><h1>Cancel a ticket</h1><p>Your seats become free again for other people.</p></div></div>
<form class="panel pad" action="/aboutCancel">
  <label for="ticket">Ticket number</label><input id="ticket" name="ticket" type="number" min="1" required>
  <p class="hint">You can find it under <a href="/movieBookings">Bookings</a>.</p>
  <div class="form-end"><button class="btn main">Cancel ticket</button><a class="btn" href="/movieBookings">Back</a></div>
</form></div>
<%@ include file="parts/footer.jsp" %>
