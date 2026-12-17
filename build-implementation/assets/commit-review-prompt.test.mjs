import assert from "node:assert/strict";
import { test } from "node:test";
import { commitQuestion, criticalReviewProblems, isGitCommit } from "./commit-review-prompt.mjs";

const DONE =
  "# Revisión crítica\n\nFecha: 2026-01-01 · Segunda opinión: no aplica: cambio trivial\n\n## 1️⃣ Hallazgos y cómo probarlos\nImité `<ruta>` y Promise<string>.\n\n## 2️⃣ Las 7 preguntas\nnada.\n\n## 3️⃣ Antes de fusionar\nnada.\n";
const CRITICAL = "docs/review/s1-revision-critica.md";
const REVIEW = "docs/review/s1-revision-codigo.md";
const MANUAL = "docs/review/s1-revision-manual.md";
const ok = { [CRITICAL]: [] };

test("recognises git commit in different shapes and ignores other commands", () => {
  assert.equal(isGitCommit('git commit -m "x"'), true);
  assert.equal(isGitCommit("git add . && git commit -m x"), true);
  assert.equal(isGitCommit("git -C repo commit -m x"), true);
  assert.equal(isGitCommit("git status"), false);
  assert.equal(isGitCommit("echo commit"), false);
  assert.equal(isGitCommit(undefined), false);
});

test("a finished review has no problems; placeholders and missing sections are reported", () => {
  assert.deepEqual(criticalReviewProblems(DONE), []);
  assert.equal(criticalReviewProblems(DONE + "Fecha: <AAAA-MM-DD>").length, 1);
  assert.equal(criticalReviewProblems("## 1️⃣ Hallazgos\n").length, 3); // sections 2 and 3, and the second-opinion field
  assert.equal(criticalReviewProblems(DONE.replace(/Segunda opinión:/, "Otra cosa:")).length, 1);
});

test("no code changes: nothing to ask", () => {
  assert.equal(commitQuestion({ changed: ["docs/ROADMAP.md"], lines: 10, criticalProblems: {} }), null);
});

test("code changed without critical review: asks about the critical review", () => {
  const question = commitQuestion({ changed: ["server/src/a.py"], lines: 10, criticalProblems: {} });
  assert.match(question, /revisión crítica/);
  assert.match(question, /NO para cancelar/);
});

test("unfinished critical review: asks to finish it and names the problem", () => {
  const question = commitQuestion({
    changed: ["web/src/a.ts", CRITICAL],
    lines: 10,
    criticalProblems: { [CRITICAL]: ["falta la sección 3️⃣"] },
  });
  assert.match(question, /no está terminada/);
  assert.match(question, /falta la sección 3/);
});

test("critical review done, no second opinion: asks about it, mandatory when the diff is big", () => {
  const small = commitQuestion({ changed: ["scripts/a.mjs", CRITICAL], lines: 50, criticalProblems: ok });
  assert.match(small, /segunda opinión/);
  assert.match(small, /Es obligatoria si/);
  const big = commitQuestion({ changed: ["scripts/a.mjs", CRITICAL], lines: 450, criticalProblems: ok });
  assert.match(big, /obligatoria\./);
  assert.match(big, /450/);
});

test("both reviews present but no manual review script: asks about it", () => {
  const question = commitQuestion({ changed: ["server/src/a.py", CRITICAL, REVIEW], lines: 999, criticalProblems: ok });
  assert.match(question, /revisión manual/);
  assert.match(question, /NO para cancelar/);
});

test("all three documents present: nothing to ask", () => {
  assert.equal(
    commitQuestion({ changed: ["server/src/a.py", CRITICAL, REVIEW, MANUAL], lines: 999, criticalProblems: ok }),
    null,
  );
});
