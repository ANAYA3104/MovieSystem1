<%@ page pageEncoding="UTF-8"%>
<div class="panel table-box">
<table>
  <thead><tr><th>Movie</th><th>Language</th><th>Genre</th><th>Length</th><th>Rating</th><th>Seats booked in each show</th><th class="right">Actions</th></tr></thead>
  <tbody>
  <c:forEach var="movie" items="${movieList}">
    <tr data-movie="<c:out value='${movie.movieName}'/>">
      <td><strong><c:out value="${movie.movieName}"/></strong><span class="muted">${movie.movieId}</span></td>
      <td><c:out value="${movie.language}"/></td>
      <td><c:out value="${movie.genre}"/></td>
      <td class="num">${movie.duration} min</td>
      <td class="num">${movie.ratings}</td>
      <td><div class="shows">
        <c:forEach var="show" items="${movieMap[movie.movieId]}">
          <div><b><c:out value="${show.showTimeName}"/></b><span>Royal ${show.royalBooked} of ${show.royalSeatNumber}</span><span>Premier ${show.premierBooked} of ${show.premierSeatNumber}</span></div>
        </c:forEach>
        <c:if test="${empty movieMap[movie.movieId]}"><span class="muted">No shows yet</span></c:if>
      </div></td>
      <td><div class="actions">
        <a class="btn small" href="/updateMovie/${movie.movieId}">Edit</a>
        <a class="btn small" href="/updateMovieShow/${movie.movieId}">Shows</a>
        <a class="btn small danger" href="/movieDeletion/${movie.movieId}" onclick="return confirm('Delete this movie and its shows?')">Delete</a>
      </div></td>
    </tr>
  </c:forEach>
  </tbody>
</table>
<p class="empty" id="nothing" ${empty movieList ? '' : 'hidden'}>No movies found.</p>
</div>
