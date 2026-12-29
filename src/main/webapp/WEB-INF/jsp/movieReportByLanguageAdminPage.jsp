<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Movies"/>
<c:set var="on" value="movies"/>
<%@ include file="parts/header.jsp" %>
<div class="head"><h1><c:out value="${selectedLanguage}"/> movies</h1><a class="btn main" href="/addMovie">Add movie</a></div>
<%@ include file="parts/filter.jsp" %>
<%@ include file="parts/movieTable.jsp" %>
<%@ include file="parts/footer.jsp" %>
