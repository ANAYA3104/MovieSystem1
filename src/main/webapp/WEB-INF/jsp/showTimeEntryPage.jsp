<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="Add show time"/>
<c:set var="on" value="shows"/>
<%@ include file="parts/header.jsp" %>
<div class="narrow"><div class="head"><h1>Add a show time</h1></div>
<form:form class="panel pad" action="/addShowTime" method="post" modelAttribute="ShowTimeRecord">
  <form:hidden path="showTimeId"/>
  <div class="grid2">
    <div><label for="showTimeName">Name</label><form:input path="showTimeName" id="showTimeName" required="true" maxlength="50" placeholder="Evening"/></div>
    <div><label for="premiere">Premier price (&#8377;)</label><form:input path="showTimePremierePrice" id="premiere" type="number" min="1" step="0.01" required="true"/><p class="hint" id="royal">Royal seats cost 25% more</p></div>
  </div>
  <div class="form-end"><button class="btn main">Save show time</button><a class="btn" href="/showTimeReport">Back</a></div>
</form:form></div>
<script>
  document.getElementById('premiere').addEventListener('input', function () {
    var p = parseFloat(this.value);
    document.getElementById('royal').textContent = p > 0 ? 'Royal price will be \u20B9' + (p * 1.25).toLocaleString('en-IN', { maximumFractionDigits: 2 }) : 'Royal seats cost 25% more';
  });
</script>
<%@ include file="parts/footer.jsp" %>
