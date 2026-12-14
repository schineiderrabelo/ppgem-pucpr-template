"""Geometry, footer, ToC and navigation regression checks (requires PyMuPDF)."""
from pathlib import Path
import fitz

for name, first, expected_pages in [('main', 18, 31), ('test_ppgem', 18, 24)]:
    doc = fitz.open(name + '.pdf')
    assert len(doc) == expected_pages, (name, len(doc))
    # The fixtures contain one cover and one uncounted catalog sheet.
    for i, page in enumerate(doc, start=1):
        assert abs(page.rect.width - 595.276) < 0.03
        assert abs(page.rect.height - 841.89) < 0.03
        words = page.get_text('words')
        footer = [w for w in words if w[1] > 790 and w[0] > 480 and w[4].isdigit()]
        if i >= first:
            assert len(footer) == 1 and int(footer[0][4]) == i-2, (name,i,footer)
            assert abs(footer[0][2] - 538.58) < 0.3, (name,i,footer)
        elif i not in (3,4):  # Imported official sheets are not class-generated text.
            assert not footer, (name,i,footer)
        assert page.get_text().strip(), (name,i,'blank page')
    # Institutional headings and prose use distinct display conventions.
    if name == 'main':
        uni = 'PONTIFICAL CATHOLIC UNIVERSITY OF PARANÁ - PUCPR'
        prog = 'GRADUATE PROGRAM IN MECHANICAL ENGINEERING - PPGEM'
        body = 'PhD Dissertation presented to the'
        plain_uni = 'Pontifical Catholic University of Paraná'
        plain_prog = 'Graduate Program in Mechanical Engineering'
    else:
        uni = 'PONTIFÍCIA UNIVERSIDADE CATÓLICA DO PARANÁ - PUCPR'
        prog = 'PROGRAMA DE PÓS-GRADUAÇÃO EM ENGENHARIA MECÂNICA - PPGEM'
        body = 'Dissertação de Mestrado apresentada'
        plain_uni = 'Pontifícia Universidade Católica do Paraná'
        plain_prog = 'Programa de Pós-Graduação em Engenharia Mecânica'
    for page in (doc[0], doc[1]):
        header = ' '.join(page.get_text().split())
        assert uni in header and prog in header, (name, header)
    prose = ' '.join(doc[1].get_text().replace('-\n', '').split()).split(body, 1)[1]
    assert plain_uni in prose and plain_prog in prose, (name, prose)
    assert 'PUCPR' not in prose and 'PPGEM' not in prose, (name, prose)
    toc = doc.get_toc()
    assert toc and toc[0][2] == first-1
    assert all(1 <= item[2] <= len(doc) for item in toc)
    links = doc[first-2].get_links()
    assert links and all(0 <= x['page'] < len(doc) for x in links if 'page' in x)
    assert doc.metadata.get('title') and doc.metadata.get('author')
    alltext = '\n'.join(p.get_text() for p in doc)
    assert '(Knuth, 1984' in alltext
    assert '??' not in alltext
    if name == 'test_ppgem':
        assert 'PONTIFÍCIA UNIVERSIDADE CATÓLICA DO PARANÁ' in doc[0].get_text()
        assert any('Apêndice A' in x[1] for x in toc)
        assert any('Anexo A' in x[1] for x in toc)
    print(f'{name}: {len(doc)} pages; A4, footer sequence/position, nonblank pages, ToC links, bookmarks and metadata PASS')
