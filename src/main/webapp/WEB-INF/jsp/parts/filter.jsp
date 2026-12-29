<%@ page pageEncoding="UTF-8"%>
<div class="filter">
  <form action="/movieReportLanguage" method="post" aria-label="Filter by language">
    <a class="chip ${empty selectedLanguage ? 'on' : ''}" href="/movieReport">All languages</a>
    <c:forEach var="language" items="${languageSet}">
      <button class="chip ${language==selectedLanguage ? 'on' : ''}" name="languages" value="<c:out value='${language}'/>"><c:out value="${language}"/></button>
    </c:forEach>
  </form>
  <input class="search" id="search" type="search" placeholder="Search by movie name" aria-label="Search by movie name">
</div>
<script>
  document.getElementById('search').addEventListener('input', function () {
    var text = this.value.trim().toLowerCase(), found = 0;
    document.querySelectorAll('[data-movie]').forEach(function (el) {
      el.hidden = !el.dataset.movie.toLowerCase().includes(text);
      if (!el.hidden) found++;
    });
    document.getElementById('nothing').hidden = found > 0;
  });
</script>
