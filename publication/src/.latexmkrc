# Всегда собирать report.tex
@default_files = ('report.tex');

# XeLaTeX (в преамбуле fontspec)
$pdf_mode = 5;

# report.pdf на уровень выше (в report/), служебные файлы в .build/
$out_dir = '..';
$aux_dir = '.build';

# Список источников набран вручную по ГОСТ Р 7.0.100-2018 (parts/11-bibliography.tex),
# BibTeX не используется
$bibtex_use = 0;

set_tex_cmds('-interaction=nonstopmode -file-line-error %O %S');
