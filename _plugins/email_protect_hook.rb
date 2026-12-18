# frozen_string_literal: true

# 主题只在保护开启时加载 al_email_protect 的 CSS/JS，但不会自动改写
# 用户自己写的 mailto: 链接（如 _pages/about.md 里的联系方式），
# 也不会改写 jekyll-socials 生成的邮件图标。
#
# 这个本地插件在站点渲染完成后，统一用 al_email_protect 自带的
# rewrite_html 把所有 mailto: 锚点改写成点击复制、HTML 中不出现
# 完整邮箱地址的形式。

Jekyll::Hooks.register :site, :post_render do |site|
  next unless site.config['protect_email'] == true
  next unless defined?(AlEmailProtect)

  (site.pages + site.documents).each do |item|
    next if item.output.nil? || item.output.empty?

    item.output = AlEmailProtect.rewrite_html(item.output)
  end
end
