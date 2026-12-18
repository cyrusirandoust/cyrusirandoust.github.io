# Add slots to Chirpy's shared layout without copying its navigation or post templates.
Jekyll::Hooks.register :site, :post_read do |site|
  layout = site.layouts.fetch('default').content
  unless layout.sub!('{% include sidebar.html lang=lang %}', '{% include profile-sidebar.html %}') &&
         layout.sub!(/<main\b[^>]*>/, '\0{% include mvp-link.html %}')
    raise Jekyll::Errors::FatalException, 'Cannot locate the sidebar and main content in the Chirpy layout'
  end
end
