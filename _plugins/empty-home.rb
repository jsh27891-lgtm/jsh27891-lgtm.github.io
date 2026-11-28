# Chirpy's home layout renders only the post list. Until the first publication,
# use the introduction from index.html inside the same theme shell.
Jekyll::Hooks.register :site, :post_read do |site|
  site.layouts.fetch("home").content = "{{ content }}" if site.posts.docs.empty?
end
