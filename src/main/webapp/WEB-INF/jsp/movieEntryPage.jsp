<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="Add movie"/>
<c:set var="on" value="movies"/>
<%@ include file="parts/header.jsp" %>
<div class="narrow"><div class="head"><h1>Add a movie</h1></div>
<form:form id="movieForm" class="panel pad" action="/addMovie" method="post" modelAttribute="movieRecord">
  <div class="grid2">
    <div class="full"><label for="movieName">Movie name</label><form:input path="movieName" id="movieName" required="true"/></div>
    <div><label for="language">Language</label><form:input path="language" id="language" required="true"/></div>
    <div><label for="genre">Genre</label><form:input path="genre" id="genre" required="true"/></div>
    <div><label for="duration">Length in minutes</label><form:input path="duration" id="duration" type="number" min="1" required="true"/></div>
    <div><label for="ratings">Rating out of 10</label><form:input path="ratings" id="ratings" type="number" min="0" max="10" step="0.1" required="true"/></div>
    <div class="full"><label for="movieId">Movie number</label><form:input path="movieId" id="movieId" readonly="true"/><p class="hint">Created automatically</p></div>
  </div>
  <%@ include file="parts/showRows.jsp" %>
  <div class="form-end"><button class="btn main">Save movie</button><a class="btn" href="/movieReport">Back</a></div>
</form:form></div>
<%@ include file="parts/footer.jsp" %>
