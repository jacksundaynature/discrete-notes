#!/usr/bin/env python3
"""The form of the formulas in papers/*/paper.md.  Python 3, standard library only.

On 2026-12-25 the formulas were written in another form, so that GitHub displays more of them.  The content is the same.
The files in the old form are those of commit 2cba872.  All changes:
  $...$                  ->  $`...`$                         (formulas in the running text)
  \\operatorname{name}    ->  \\mathop{\\mathrm{name}}\\nolimits   (GitHub does not allow the first command; the two are displayed alike;
                                                              before a letter \\nolimits{}, since 2026-12-26)
  $...$* and $...$](     ->  $`...`$&#8203;* and $`...`$&#8203;](   (a space of width zero; without it GitHub shows the source)
  <x                     ->  <{}x                            (in ```math blocks, before a letter; GitHub reads <x as an HTML tag and drops the rest of the formula)
  \\tag{X}               ->  \\qquad\\text{(X)}              (at the end of a ```math block, since 2026-12-26; GitHub writes the first
                                                              form so that Chrome shows the parts of the formula below each other)
Formulas $$...$$ are not changed.
Some formulas had the form $`...`$ before.  formulas.json lists them (by their numbers in the paper, from 0), and the
SHA-256 value of each paper.md before and after the change.  The number of lines is the same.
tags.json has the SHA-256 value of each paper.md with a \\tag before and after the change in the last line of the table.

  python3 tools/formulas.py check                check that the inverse change gives back every paper.md as it was, byte by byte
  python3 tools/formulas.py original NAME        print papers/NAME/paper.md in the old form
A paper that has a newer version than the list is reported and left out by "check".
"""
import hashlib, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CODE = r'(`+)(?!`)(?:.*?[^`])\1(?!`)'                     # `code` in the running text
NEW = re.compile(r'\$`([^`]+)`\$(?:&#8203;)?|' + CODE)
OLD = re.compile(r'\$`([^`]+)`\$|' + CODE + r'|\$\$[^$]+\$\$|(?<!\\)\$([^$`]+)\$')    # $$...$$ is not changed
OP, MATHOP = re.compile(r'\\operatorname\{([A-Za-z]+)\}'), re.compile(r'\\mathop\{\\mathrm\{([A-Za-z]+)\}\}\\nolimits(?:\{\}(?=[A-Za-z]))?')


LT, LTB = re.compile(r'<(?=[A-Za-z])'), re.compile(r'<\{\}(?=[A-Za-z])')
TAG, TEXT = re.compile(r'\\tag\{([^{}]*)\}$'), re.compile(r'\\qquad\\text\{\(([^{}]*)\)\}$')
END = re.compile(r'(\$`[^`]+`\$)(?=\*(?!\*)|\]\()')        # a formula at the end of *...* or of the text of a link


def op(l):
    return re.sub(r'(\\nolimits)(?=[A-Za-z])', r'\1{}', OP.sub(r'\\mathop{\\mathrm{\1}}\\nolimits', l))


def lines(text):
    """The lines, each with its kind: 't' running text, 'm' inside of a ```math block, 'c' other."""
    kind = 't'
    for l in text.split('\n'):
        if l.lstrip(' >').startswith('```'):
            yield 'c', l
            kind = 't' if kind != 't' else 'm' if l.lstrip(' >').startswith('```math') else 'c'
        else:
            yield kind, l


def last(text, a, b):
    """Replaces a by b at the end of the last line of every ```math block."""
    x = list(lines(text))
    return '\n'.join(a.sub(b, l) if k == 'm' and i + 1 < len(x) and x[i + 1][0] == 'c' else l for i, (k, l) in enumerate(x))


def tag(text):
    return last(text, TAG, r'\\qquad\\text{(\1)}')


def untag(text):
    return last(text, TEXT, r'\\tag{\1}')


def forward(text):
    """Old form -> new form; also the numbers of the formulas that had the form $`...`$ already."""
    out, kept, n = [], [], 0
    for kind, l in lines(tag(text)):
        if kind == 'm':
            l = LT.sub('<{}', op(l))
        if kind == 't':
            def sub(m):
                nonlocal n
                if m[1] is None and m[3] is None:
                    return m[0]                           # code, or $$...$$
                if m[1] is not None:
                    kept.append(n)
                n += 1
                return '$`' + op(m[1] or m[3]) + '`$'
            l = END.sub(r'\1&#8203;', OLD.sub(sub, l))
        out.append(l)
    return '\n'.join(out), kept


def backward(text, kept):
    """New form -> old form."""
    out, n = [], 0
    for kind, l in lines(untag(text)):
        if kind == 'm':
            l = LTB.sub('<', MATHOP.sub(r'\\operatorname{\1}', l))
        if kind == 't':
            def sub(m):
                nonlocal n
                if m[1] is None:
                    return m[0]
                x = MATHOP.sub(r'\\operatorname{\1}', m[1])
                n += 1
                return '$`' + x + '`$' if n - 1 in kept else '$' + x + '$'
            l = NEW.sub(sub, l)
        out.append(l)
    return '\n'.join(out)


def sha(text):
    return hashlib.sha256(text.encode('utf-8')).hexdigest()


def read(name):
    with open(os.path.join(ROOT, 'papers', name, 'paper.md'), encoding='utf-8', newline='') as f:
        return f.read()


if __name__ == '__main__':
    with open(os.path.join(ROOT, 'tools', 'formulas.json'), encoding='utf-8') as f:
        LIST = json.load(f)
    if len(sys.argv) == 3 and sys.argv[1] == 'original':
        sys.stdout.reconfigure(encoding='utf-8', newline='')
        sys.stdout.write(backward(read(sys.argv[2]), set(LIST[sys.argv[2]]['kept'])))
    elif sys.argv[1:] == ['check']:
        bad = same = 0
        for name, x in LIST.items():
            t = read(name)
            if sha(t) != x['after']:
                print(name, 'is newer than the list')
            elif sha(backward(t, set(x['kept']))) != x['before']:
                print(name, 'DIFFERENT')
                bad += 1
            else:
                same += 1
        print('papers', len(LIST), 'as before', same, 'different', bad)
        with open(os.path.join(ROOT, 'tools', 'tags.json'), encoding='utf-8') as f:
            LIST = json.load(f)
        same = wrong = 0
        for name, x in LIST.items():
            t = read(name)
            if sha(t) != x['after']:
                print(name, 'is newer than the list of tags')
            elif sha(untag(t)) != x['before']:
                print(name, 'DIFFERENT (tags)')
                wrong += 1
            else:
                same += 1
        print('papers with tags', len(LIST), 'as before', same, 'different', wrong)
        bad += wrong
        sys.exit(bad > 0)
    else:
        sys.exit(__doc__)
