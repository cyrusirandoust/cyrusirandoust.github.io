Jekyll::Hooks.register :site, :post_read do |site|
  domains = site.data.fetch('domains')

  site.posts.docs.each do |post|
    categories = post.data.fetch('categories', [])
    next if categories.size == 1 && domains.key?(categories.first)

    raise Jekyll::Errors::FatalException, "#{post.relative_path}: choose one category from _data/domains.yml"
  end

  # Seed empty domains before jekyll-archives creates the category pages.
  domains.each_key { |name| site.categories[name] ||= [] }
end

class ArchiveRedirects < Jekyll::Generator
  # Let a real archive take precedence if a retired tag is used again.
  priority :low

  def generate(site)
    urls = site.pages.map(&:url)
    site.data.fetch('archive_redirects').each do |source, target|
      next if urls.include?(source)

      page = Jekyll::PageWithoutAFile.new(site, site.source, source, 'index.html')
      page.data.merge!('layout' => 'archive-redirect', 'target' => target, 'sitemap' => false)
      site.pages << page
    end
  end
end
