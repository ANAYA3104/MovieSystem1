<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Show times"/>
<c:set var="on" value="shows"/>
<%@ include file="parts/header.jsp" %>
<div class="head"><h1>Show times and prices</h1><a class="btn main" href="/movieReport">Choose a movie</a></div>
<div class="panel table-box">
<table>
  <thead><tr><th>Show</th><th class="right">Royal seat</th><th class="right">Premier seat</th></tr></thead>
  <tbody><c:forEach items="${showTimeList}" var="s">
    <tr><td><strong><c:out value="${s.showTimeName}"/></strong></td><td class="right num">&#8377;<fmt:formatNumber value="${s.showTimeRoyalPrice}" maxFractionDigits="2"/></td><td class="right num">&#8377;<fmt:formatNumber value="${s.showTimePremierePrice}" maxFractionDigits="2"/></td></tr>
  </c:forEach></tbody>
</table>
<c:if test="${empty showTimeList}"><p class="empty">No show times yet.</p></c:if>
</div>
<%@ include file="parts/footer.jsp" %>
