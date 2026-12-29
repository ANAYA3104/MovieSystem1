<%@ page pageEncoding="UTF-8"%>
<h2 class="section">Shows and seats</h2>
<p class="muted" style="margin-bottom:12px">Tick each show for this movie and enter its seats.</p>
<div class="rows">
  <div class="r h"><span>Show time</span><span>Royal seats</span><span>Premier seats</span></div>
  <c:forEach var="st" items="${showTimes}" varStatus="i">
    <c:set var="now" value="${currentShows[st.showTimeId]}"/>
    <div class="r">
      <label><input type="checkbox" ${empty now ? '' : 'checked'}><c:out value="${st.showTimeName}"/></label>
      <input type="hidden" name="show${i.count}" value="${st.showTimeId}">
      <input type="number" min="1" required name="royal${i.count}" value="${now.royalSeatNumber}" aria-label="Royal seats" ${empty now ? 'disabled' : ''}>
      <input type="number" min="1" required name="premier${i.count}" value="${now.premierSeatNumber}" aria-label="Premier seats" ${empty now ? 'disabled' : ''}>
    </div>
  </c:forEach>
</div>
<c:if test="${empty showTimes}"><p class="hint">Add a show time first, under Show times.</p></c:if>
<script>
  // seats of an unticked show are not sent
  document.querySelectorAll('.rows input[type=checkbox]').forEach(function (box) {
    box.addEventListener('change', function () {
      box.closest('.r').querySelectorAll('input[type=number]').forEach(function (n) { n.disabled = !box.checked; });
    });
  });
</script>
