<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Bookings"/>
<c:set var="on" value="bookings"/>
<%@ include file="parts/header.jsp" %>
<div class="head"><h1>Bookings</h1><c:if test="${!admin}"><a class="btn main" href="/movieReport">Book tickets</a></c:if></div>
<section class="panel"><%@ include file="parts/ticketTable.jsp" %></section>
<%@ include file="parts/footer.jsp" %>
