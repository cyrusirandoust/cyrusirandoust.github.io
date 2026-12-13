# Chirpy's home layout renders the post list but omits the body of index.html.
Jekyll::Hooks.register :site, :post_read do |site|
  site.layouts.fetch('home').content.prepend("{{ content }}\n")
end
