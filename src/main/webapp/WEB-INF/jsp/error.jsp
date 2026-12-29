<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Error"/>
<c:set var="on" value=""/>
<%@ include file="parts/header.jsp" %>
<section class="panel message">
  <div class="num">${status}</div>
  <c:choose>
    <c:when test="${status==403}"><h1>Admins only</h1><p>Your account does not have access to this page.</p></c:when>
    <c:when test="${status==404}"><h1>Page not found</h1><p>This page does not exist.</p></c:when>
    <c:otherwise><h1>Something went wrong</h1><p>Go back, check what you entered and try again.</p></c:otherwise>
  </c:choose>
  <div class="actions"><a class="btn main" href="/index">Home</a></div>
</section>
<%@ include file="parts/footer.jsp" %>
