<%@ page pageEncoding="UTF-8"%>
<div class="table-box">
<c:if test="${not empty tickets}">
<table>
  <thead><tr><th>Ticket</th><c:if test="${admin}"><th>Booked by</th></c:if><th>Movie</th><th>Show</th><th>Seats</th><th class="right">Total</th><th>Status</th><c:if test="${!admin}"><th></th></c:if></tr></thead>
  <tbody>
  <c:forEach var="ticket" items="${tickets}">
    <tr>
      <td class="num">${ticket.ticketId}</td>
      <c:if test="${admin}"><td><c:choose><c:when test="${not empty ticket.bookedBy}"><c:out value="${ticket.bookedBy}"/></c:when><c:otherwise><span class="muted">Not saved</span></c:otherwise></c:choose></td></c:if>
      <td><strong><c:out value="${ticket.movieName}"/></strong></td>
      <td><c:out value="${ticket.showTimeName}"/></td>
      <td>${ticket.numberOfSeatBooking} ${ticket.seatType=='royal' ? 'Royal' : 'Premier'}</td>
      <td class="right num">&#8377;<fmt:formatNumber value="${ticket.amountPayable}" maxFractionDigits="2"/></td>
      <td><span class="badge ${ticket.status=='Cancelled' ? 'off' : ''}"><c:out value="${ticket.status}"/></span></td>
      <c:if test="${!admin}"><td class="right"><c:if test="${ticket.status!='Cancelled'}"><a class="btn small danger" href="/aboutCancel?ticket=${ticket.ticketId}" onclick="return confirm('Cancel this ticket?')">Cancel</a></c:if></td></c:if>
    </tr>
  </c:forEach>
  </tbody>
</table>
</c:if>
<c:if test="${empty tickets}"><p class="empty">No bookings yet.</p></c:if>
</div>
