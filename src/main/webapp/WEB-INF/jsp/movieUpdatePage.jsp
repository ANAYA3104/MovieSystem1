<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="Edit movie"/>
<c:set var="on" value="movies"/>
<%@ include file="parts/header.jsp" %>
<div class="narrow"><div class="head"><div><h1>Edit <c:out value="${movie.movieName}"/></h1><p>${movie.movieId}, <c:out value="${movie.language}"/>, <c:out value="${movie.genre}"/></p></div></div>
<form:form class="panel pad" action="/updateMovie" method="post" modelAttribute="movie">
  <form:hidden path="movieId"/>
  <div class="grid2">
    <div><label for="duration">Length in minutes</label><form:input path="duration" id="duration" type="number" min="1" required="true"/></div>
    <div><label for="ratings">Rating out of 10</label><form:input path="ratings" id="ratings" type="number" min="0" max="10" step="0.1" required="true"/></div>
  </div>
  <div class="form-end"><button class="btn main">Save changes</button><a class="btn" href="/movieReport">Back</a></div>
</form:form></div>
<%@ include file="parts/footer.jsp" %>
