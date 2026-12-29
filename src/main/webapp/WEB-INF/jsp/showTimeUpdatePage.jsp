<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="Edit show time"/>
<c:set var="on" value="shows"/>
<%@ include file="parts/header.jsp" %>
<div class="narrow"><div class="head"><h1>Edit <c:out value="${showTimeRecord.showTimeName}"/></h1></div>
<form:form class="panel pad" action="/updateShowTime" method="post" modelAttribute="showTimeRecord">
  <form:hidden path="showTimeId"/>
  <div class="grid2">
    <div class="full"><label for="showTimeName">Name</label><form:input path="showTimeName" id="showTimeName" required="true" maxlength="50"/></div>
    <div><label for="r">Royal price (&#8377;)</label><form:input path="showTimeRoyalPrice" id="r" type="number" min="1" step="0.01" required="true"/></div>
    <div><label for="p">Premier price (&#8377;)</label><form:input path="showTimePremierePrice" id="p" type="number" min="1" step="0.01" required="true"/></div>
  </div>
  <div class="form-end"><button class="btn main">Save changes</button><a class="btn" href="/showTimeReport">Back</a></div>
</form:form></div>
<%@ include file="parts/footer.jsp" %>
