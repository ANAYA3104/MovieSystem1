<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="title" value="Book tickets"/>
<c:set var="on" value="movies"/>
<%@ include file="parts/header.jsp" %>
<div class="head"><div><h1>Book <c:out value="${movie.movieName}"/></h1><p><c:out value="${movie.language}"/>, <c:out value="${movie.genre}"/>, ${movie.duration} min</p></div></div>
<form class="book" id="book" action="/bookSeats" method="post">
  <input type="hidden" name="movieId" value="${movie.movieId}">
  <input type="hidden" name="movieName" value="<c:out value='${movie.movieName}'/>">
  <section class="panel pad">
    <h2>1. Choose a show</h2>
    <div class="pick">
      <c:forEach var="show" items="${movieShowList}" varStatus="i">
        <c:set var="price" value="${prices[show.showTimeName]}"/>
        <label><input type="radio" name="selectedShowTime" value="<c:out value='${show.showTimeName}'/>" ${i.first ? 'checked' : ''}
            data-royal="${show.royalSeatNumber - show.royalBooked}" data-premier="${show.premierSeatNumber - show.premierBooked}"
            data-royal-price="${price.showTimeRoyalPrice}" data-premier-price="${price.showTimePremierePrice}">
          <span><c:out value="${show.showTimeName}"/></span>
          <small>${show.royalSeatNumber - show.royalBooked + show.premierSeatNumber - show.premierBooked} seats left</small></label>
      </c:forEach>
    </div>
    <h2>2. Choose a seat type</h2>
    <div class="pick">
      <label><input type="radio" name="type" value="royal" checked><span>Royal</span><small id="royalInfo"></small></label>
      <label><input type="radio" name="type" value="premier"><span>Premier</span><small id="premierInfo"></small></label>
    </div>
    <h2>3. How many seats?</h2>
    <div class="step">
      <button class="btn" type="button" id="less" aria-label="One seat less">&minus;</button>
      <input id="count" type="number" min="1" value="1" required aria-label="Number of seats">
      <button class="btn" type="button" id="more" aria-label="One seat more">+</button>
    </div>
    <p class="error" id="full" role="alert"></p>
  </section>
  <aside class="panel sum">
    <div class="poster p0" data-letter="<c:out value='${fn:substring(movie.movieName,0,1)}'/>"><span><c:out value="${movie.movieName}"/></span></div>
    <div class="pad" aria-live="polite">
      <dl><div><dt>Show</dt><dd id="sShow"></dd></div><div><dt>Seats</dt><dd id="sSeats"></dd></div><div><dt>Price per seat</dt><dd id="sPrice"></dd></div></dl>
      <div class="total"><span>Total</span><span class="num" id="sTotal"></span></div>
      <button class="btn main wide" id="go">Confirm booking</button>
    </div>
  </aside>
  <input type="hidden" id="outType"><input type="hidden" id="outCount">
</form>
<script>
  var $ = function (id) { return document.getElementById(id); };
  var money = function (n) { return '\u20B9' + n.toLocaleString('en-IN', { maximumFractionDigits: 2 }); };
  function update() {
    var show = document.querySelector('[name=selectedShowTime]:checked'), type = document.querySelector('[name=type]:checked').value;
    if (!show) { $('go').disabled = true; $('full').textContent = 'This movie has no shows yet.'; return; }
    ['royal', 'premier'].forEach(function (t) {
      $(t + 'Info').textContent = money(+show.getAttribute('data-' + t + '-price')) + ' each, ' + show.getAttribute('data-' + t) + ' left';
    });
    var left = +show.getAttribute('data-' + type), price = +show.getAttribute('data-' + type + '-price'), n = Math.floor(+$('count').value) || 0;
    $('count').max = left;
    $('full').textContent = left < 1 ? 'This seat type is full. Choose another one.' : n > left ? 'Only ' + left + ' seats are left.' : '';
    $('go').disabled = n < 1 || n > left;
    $('sShow').textContent = show.value;
    $('sSeats').textContent = n + ' ' + (type === 'royal' ? 'Royal' : 'Premier');
    $('sPrice').textContent = money(price);
    $('sTotal').textContent = money(price * n);
    // the server reads the seat type and count under the name of the chosen show
    $('outType').name = 'seatType_' + show.value; $('outType').value = type;
    $('outCount').name = 'numberOfSeats_' + show.value; $('outCount').value = n;
  }
  $('book').addEventListener('input', update);
  $('less').onclick = function () { $('count').value = Math.max(1, (+$('count').value || 1) - 1); update(); };
  $('more').onclick = function () { $('count').value = Math.max(1, Math.min(+$('count').max || 1, (+$('count').value || 0) + 1)); update(); };
  update();
</script>
<%@ include file="parts/footer.jsp" %>
