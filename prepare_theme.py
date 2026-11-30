from pathlib import Path
import shutil
import pelican

source = Path(pelican.__file__).parent / 'themes' / 'notmyidea'
target = Path('themes/my')
shutil.copytree(source, target, dirs_exist_ok=True)
base = target / 'templates/base.html'
text = base.read_text(encoding='utf-8')
script = r"""<script>
window.MathJax = {tex: {inlineMath: [['\\(', '\\)'], ['$', '$']]}};
</script>
<script async src="https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-mml-chtml.js"></script>
"""
if '</head>' not in text:
    raise RuntimeError('Не найден тег head')
base.write_text(text.replace('</head>', script + '</head>', 1), encoding='utf-8')
