<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Edit shows"/>
<c:set var="on" value="movies"/>
<%@ include file="parts/header.jsp" %>
<div class="narrow"><div class="head"><div><h1>Shows for <c:out value="${movie.movieName}"/></h1><p>${movie.movieId}, <c:out value="${movie.language}"/></p></div></div>
<form class="panel pad" action="/updateMovieShow" method="post">
  <input type="hidden" name="movieId" value="${movie.movieId}">
  <%@ include file="parts/showRows.jsp" %>
  <div class="form-end"><button class="btn main">Save shows</button><a class="btn" href="/movieReport">Back</a></div>
</form></div>
<%@ include file="parts/footer.jsp" %>
