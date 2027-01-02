"""Writes QUESTIONS.md and questions.json from README.md and the site's list of claims.
Usage: python3 tools/make_questions.py <claims.md> <sources.json>
The fields "repo" and "evidence" of questions.json, and the reports of other repositories at its end, are kept as they are;
see EVIDENCE.md. A report that is new has no "evidence" until those fields are made again."""
import json, re, sys
S = "https://jacksundaynature.github.io/discrete/papers/"
HOME = "jacksundaynature/discrete-notes"
KIND = {"answers": "answered", "counterexample": "answered (counterexample)", "partial": "partial result",
        "theorem": "theorem", "computation": "computation", "exposition": "exposition"}
claims = open(sys.argv[1]).read()
kinds = {p["number"]: p.get("kind") for p in json.load(open(sys.argv[2]))["projects"]["discrete"]["papers"]} \
    if "projects" in json.load(open(sys.argv[2])) else \
    {p["number"]: p.get("kind") for p in json.load(open(sys.argv[2]))["discrete"]["papers"]}
out = []
for row in open("README.md"):
    if not row.startswith("| AMR-"):
        continue
    c = [x.strip() for x in row.strip().strip("|").split(" | ")]
    num = c[0].strip("| ")
    folder = re.search(r"papers/([\w-]+)/", row)[1]
    m = re.search(r"\*\*" + num + r"\.?\*\*(.*)", claims)
    claim = m[1] if m else ""
    ids = list(dict.fromkeys(re.findall(r"\b(\d{4}\.\d{5})(?:v\d+)?", claim + " " + row)))
    title = open("papers/%s/paper.md" % folder).readline().lstrip("# ").strip()
    out.append({"report": num, "title": title, "status": KIND.get(kinds.get(num), "see report"), "arxiv": ids,
                "result": c[2], "page": S + folder + "/", "source": "papers/%s/paper.md" % folder})
out.reverse()
here = {r["report"] for r in out}
kept = {q["report"]: q for q in json.load(open("questions.json"))}
full = [dict(r, **{k: kept[r["report"]][k] for k in ("repo", "evidence") if k in kept.get(r["report"], {})}) for r in out]
full += [q for n, q in kept.items() if n not in here and q.get("repo", HOME) != HOME]
with open("questions.json", "w") as h:
    json.dump(full, h, ensure_ascii=False, indent=1)
    h.write("\n")
w = ["# Questions treated in this repository", "",
     "One line for each report, newest first. The purpose is to let others find work that exists already, by arXiv number or by keyword, before they start on the same question. The same data are in [questions.json](questions.json), together with what each result rests on (Lean, computation or written proof); see [EVIDENCE.md](EVIDENCE.md).", "",
     "All reports were produced by AI systems and are not peer reviewed. No human has checked the proofs. No novelty is claimed. The word \"answered\" is the claim of the report. Independent checks and corrections are welcome as issues.", "",
     "The column arXiv lists the papers named in the summary of the report. The first is usually the source of the question.", "",
     "| Report | Status | arXiv | Result |", "|---|---|---|---|"]
for r in out:
    w.append("| [%s](%s) | %s | %s | **%s.** %s |" % (r["report"], r["source"], r["status"],
             ", ".join("[%s](https://arxiv.org/abs/%s)" % (i, i) for i in r["arxiv"]) or "–", r["title"].rstrip("."), r["result"]))
open("QUESTIONS.md", "w").write("\n".join(w) + "\n")
