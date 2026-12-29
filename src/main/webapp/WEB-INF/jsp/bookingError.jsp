<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Not possible"/>
<c:set var="on" value="bookings"/>
<%@ include file="parts/header.jsp" %>
<section class="panel message"><h1>That did not work</h1><p><c:out value="${errorMessage}"/></p><div class="actions"><a class="btn main" href="/movieReport">Movies</a><a class="btn" href="/movieBookings">See bookings</a></div></section>
<%@ include file="parts/footer.jsp" %>
