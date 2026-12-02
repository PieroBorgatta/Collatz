#!/usr/bin/env python3
"""Convert the audited Markdown proof of the critical logarithmic bound to a
LaTeX section body.  The source already writes mathematics in LaTeX
delimiters; this script only maps headings, emphasis, inline code and links.
Usage: md_proof_to_tex.py SOURCE.md OUTPUT.tex
"""
import re
import sys

src, out = sys.argv[1], sys.argv[2]
lines = open(src, encoding="utf-8").read().split("\n")
# keep Statement .. end of section 4
start = next(i for i, l in enumerate(lines) if l.startswith("## Statement"))
stop = next(i for i, l in enumerate(lines) if l.startswith("## Evidence boundary"))
lines = lines[start:stop]
LABELS = {"Statement": "lf:statement", "1.": "lf:rows", "2.": "lf:tail",
          "3.": "lf:sufficiency", "4.": "lf:necessity"}


def inline(text: str) -> str:
    def code(m):
        s = m.group(1)
        for a, b in (("\\", r"\textbackslash{}"), ("_", r"\_"), ("^", r"\^{}"),
                     ("&", r"\&"), ("%", r"\%"), ("#", r"\#"), ("{", r"\{"), ("}", r"\}")):
            s = s.replace(a, b)
        return r"\texttt{" + s + "}"
    text = re.sub(r"`([^`]+)`", code, text)
    text = re.sub(r"\*\*([^*]+)\*\*", r"\\textbf{\1}", text)
    text = re.sub(r"\[([^\]]+)\]\((https?://[^)]+)\)", r"\\href{\2}{\1}", text)
    text = re.sub(r"\[([^\]]+)\]\((?!https?://)[^)]+\)", r"\1", text)
    return text


res, in_display = [], False
for line in lines:
    if line.startswith("## "):
        title = line[3:].strip()
        key = next((v for k, v in LABELS.items() if title.startswith(k)), None)
        title = re.sub(r"^\d+\.\s*", "", title)
        res.append(r"\subsection{" + inline(title) + "}" + (r"\label{" + key + "}" if key else ""))
        continue
    s = line.strip()
    if s.startswith("\\["):
        in_display = True
    if in_display:
        res.append(line)
        if s.endswith("\\]"):
            in_display = False
        continue
    res.append(inline(line).replace("\u2013", "--"))
open(out, "w", encoding="utf-8").write("\n".join(res) + "\n")
