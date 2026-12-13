# Mathematical Notes

An English mathematics blog using [Poole](https://github.com/poole/poole/tree/v1.0.0), Jekyll, and GitHub Pages. The homepage lists five posts per page, newest first. The archive, categories, and Atom feed update automatically.

## Publish on Windows

With Git and GitHub CLI installed, sign in to GitHub as `killerfirst` with `gh auth login` if needed. Run `Publish.cmd` from the extracted site folder. It creates the public repository if missing, pushes to `main`, and requests GitHub Pages from the root of that branch. The script never force-pushes. Keep using this same folder for future updates.

## Write a post

1. Copy [the post template](_templates/post.md) to `_posts/YYYY-MM-DD-short-title.md`. Use the actual publication date and an English filename with hyphens.
2. Set the title and categories. Put the body below the second `---`. No author or personal details are required.
3. Run `Publish.cmd` again, or commit and push the post to `main`.

For inline math use `$$x^2$$` within a sentence. Put `$$` on separate lines around displayed equations. Use a Markdown blockquote for a boxed theorem. The template itself is excluded from the website. Keep unpublished work in `_drafts/`, which is ignored by Git. The repository is public, including the source of future-dated posts.

## Optional local server

With Ruby and Bundler installed, run `bundle install` and then `bundle exec jekyll serve`. Open http://localhost:4000/.

Poole is used under its [MIT license](LICENSE-Poole.md). Math is typeset locally with [KaTeX](assets/katex/LICENSE) 0.16.22. No analytics or external fonts are loaded.
