# Han Zhe — Academic Homepage

韩喆（Han Zhe）的个人学术主页，基于 [al-folio](https://github.com/alshedivat/al-folio)（MIT）搭建。

- 线上地址：<https://hanzhe0302-cmyk.github.io>
- 论文列表：编辑 `_bibliography/papers.bib`；已发表用 `@article` + `journal`，预印本用 `@misc` + `note`，讲义用 `@unpublished` + `note`，页面自动分成 Published / Preprints / Lecture Notes 三组（内部按年份倒序）
- 个人简介：`_pages/about.md`
- 社交链接 / 邮箱：`_data/socials.yml`
- 站点配置：`_config.yml`
- 部署：GitHub Actions（`.github/workflows/deploy.yml`）构建后推送到 `gh-pages` 分支，GitHub Pages 从该分支发布

本仓库由 al-folio 模板裁剪而来，原模板的 MIT 许可证保留在 `LICENSE` 中。
- 首页 selected publications 也有 Published / Preprints 两组：本地 `_includes/selected_papers.liquid` 覆盖了主题的 include，分别用 `@article[selected=true]` 与 `@misc[selected=true]` 查询
- 邮箱保护：`_config.yml` 里 `protect_email: true` 会加载 al_email_protect 的 CSS/JS；本地 `_plugins/email_protect_hook.rb` 在渲染后把页面里所有 `mailto:` 锚点也一并改写（含 about.md 的联系方式和社交邮件图标），HTML 中不再出现完整地址
