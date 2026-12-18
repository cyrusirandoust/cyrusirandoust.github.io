---
layout: page
icon: fas fa-stream
order: 2
---

<table id="domain-index">
  <thead>
    <tr>
      <th scope="col">Category</th>
      <th scope="col">Topics</th>
    </tr>
  </thead>
  <tbody>
    {% for domain in site.data.domains %}
      {% assign name = domain[0] %}
      {% assign count = site.categories[name] | size %}
      {% assign slug = name | slugify %}
      <tr>
        <th scope="row">
          <a href="{{ '/categories/' | append: slug | append: '/' | relative_url }}">{{ name | escape }}</a>
          <small class="d-block text-muted fw-normal">{{ count }} article{% if count != 1 %}s{% endif %}</small>
        </th>
        <td>{{ domain[1].topics | escape }}</td>
      </tr>
    {% endfor %}
  </tbody>
</table>

Looking for a specific technology? [Browse by tag]({{ '/tags/' | relative_url }}).
