<%@ page pageEncoding="UTF-8"%>
<div class="cards">
  <c:forEach var="movie" items="${movieList}" varStatus="i">
  <article class="panel card" data-movie="<c:out value='${movie.movieName}'/>">
    <div class="poster p${i.index % 6}" data-letter="<c:out value='${fn:substring(movie.movieName,0,1)}'/>"><span><c:out value="${movie.movieName}"/></span></div>
    <div class="body">
      <div class="facts"><b>&#9733; ${movie.ratings}</b><span><c:out value="${movie.language}"/></span><span><c:out value="${movie.genre}"/></span><span>${movie.duration} min</span></div>
      <c:set var="shows" value="${movieMap[movie.movieId]}"/>
      <div class="mini">
        <c:forEach var="show" items="${shows}">
          <div><strong><c:out value="${show.showTimeName}"/></strong><span class="muted">${show.royalSeatNumber - show.royalBooked + show.premierSeatNumber - show.premierBooked} seats left</span></div>
        </c:forEach>
        <c:if test="${empty shows}"><span class="muted">No shows yet</span></c:if>
      </div>
      <c:if test="${not empty shows}"><a class="btn main wide" href="/bookMovie/${movie.movieId}">Book tickets</a></c:if>
    </div>
  </article>
  </c:forEach>
</div>
<p class="panel empty" id="nothing" ${empty movieList ? '' : 'hidden'}>No movies found.</p>
