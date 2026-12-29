<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Movies by language"/>
<c:set var="on" value="movies"/>
<%@ include file="parts/header.jsp" %>
<div class="narrow"><div class="head"><h1>Movies by language</h1></div>
<form class="panel pad" action="/movieReportLanguage" method="post">
  <label for="languages">Language</label>
  <select id="languages" name="languages"><c:forEach var="language" items="${languageSet}"><option><c:out value="${language}"/></option></c:forEach></select>
  <div class="form-end"><button class="btn main">Show movies</button><a class="btn" href="/movieReport">All movies</a></div>
</form></div>
<%@ include file="parts/footer.jsp" %>
