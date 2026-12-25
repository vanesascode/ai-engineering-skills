English | [Español](README.md)

<p align="center">
  <img src="docs/assets/banner_en.svg" width="100%" alt="AI Engineering Skills: from idea to delivery, with a person in command. A ship visits eight planets, Discover, Roadmap, Brief, Specify, Backlog, Build, Review and Pilot, and goes through two decision gates.">
</p>

Ten skills for Claude Code that take a software project **from idea to delivery**. The agent proposes and builds; **the person decides** at every point that is hard to undo.

> The skills and their guides are written in Spanish.

## Before and after

**Before:** I would ask an AI agent for something and it would start coding without having understood the problem. It skipped rules, took for granted things it hadn't checked, and decisions got lost in the chat.

**Now:** each phase has its skill, leaves a document behind and doesn't move on without my approval. And when something fails, the missing rule is added to the skill.

## The route

<p align="center">
  <img src="docs/assets/route_en.svg" width="100%" alt="The route in three rows. 1, decide what to build: Discover, Roadmap, Brief and gate 1. 2, build story by story: Specify, Backlog, Build and Review, which goes back to Build with the next story. 3, try it in real use: Pilot and gate 2, which decides Go, Revise or Stop.">
</p>

- **Gate 1:** is it worth building? A hypothesis, a metric and its threshold are set **before** starting.
- **Gate 2:** did it work? **Go, Revise or Stop** is decided with the pilot's data, without moving the threshold.

## The skills

| Phase | Skill | What it is for |
|---|---|---|
| Understand | [`discover-problem-definition`](discover-problem-definition/) | The real problem, the scope and the metrics, before designing |
| Understand | [`plan-project-roadmap`](plan-project-roadmap/) | The project's rules, the roadmap and replanning |
| Agree | [`plan-pilot-brief`](plan-pilot-brief/) | What is tested, within which limits and how it is decided |
| Design | [`specify-functional-architecture`](specify-functional-architecture/) | Specification, architecture, user experience and decision records (ADRs) |
| Build | [`plan-backlog`](plan-backlog/) | Vertical stories, ordering by risk, capacity and sprints |
| Build | [`build-implementation`](build-implementation/) | One story at a time: approved plan, small steps, tests and PR |
| Review | [`review-and-qa`](review-and-qa/) | Every story, before merging it: two fresh agents judge it and a person tries it |
| Decide | [`run-pilot`](run-pilot/) | The pilot with everything checked, its log and the data to decide |
| Learn | [`after-task-learning`](after-task-learning/) | Turn what was built into a learning document |
| Learn | [`maintain-skills`](maintain-skills/) | Change these skills without patches: each rule in a single place |

## Every failure improves the process

These rules came from mistakes that really happened:

| What happened | What changed |
|---|---|
| The agent pushed a commit to a branch whose PR was already merged, and it never reached `main` | Check the state of the PR before and after every push |
| It said a PR was still open because a document said so | A status document is a hint: look at GitHub before reporting |
| The roadmap fell behind | An automatic check fails if the PR doesn't update it |
| The skills were growing by patches | A skill to maintain them and a hook that blocks inconsistencies |

The full story is in [how the skills evolve](CICLO-DE-VIDA-DE-SKILLS.md) (in Spanish).

## Use them

With Git Bash, macOS or Linux:

```bash
git clone <address of this repository>
cd ai-engineering-skills
mkdir -p ~/.claude/skills
cp -r *-*/ AGENT-PROCESS-GUIDE.md CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md ~/.claude/skills/
```

If you already have skills with the same name, the last command replaces their files. Then open Claude Code in your project and tell it your idea, or type `/discover-problem-definition`.

| To… | Read |
|---|---|
| Know which skill comes next and which document it creates | [`AGENT-PROCESS-GUIDE.md`](AGENT-PROCESS-GUIDE.md) (in Spanish) |
| Understand the whole method, step by step | [`CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md`](CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md) (in Spanish) |
| See a project built with them | <!-- Ejemplo: --> [Ready Room](https://github.com/vanesascode/ready-room), an app for studying and preparing interviews |

## Learn more

<details>
<summary><b>How they were created</b></summary>

- **Origin.** The skills were written with an AI assistant (Claude Code) while taking a real personal project from idea to construction: understanding the problem, agreeing on a pilot, specifying, splitting into stories and starting to build. Each skill came from a phase that needed to be done well, not from an existing template.
- **Sources.** The phases follow known practices (requirements and discovery, pilots with decision gates, spec-driven development, architecture decision records, vertical stories and lightweight Scrum, clean code). `build-implementation/references/clean-code-heuristics.md` summarises chapter 17 of *Clean Code* (Robert C. Martin). The pilot guides consulted for `plan-pilot-brief` come from vendors and consultancies, and their figures are treated as examples, not as standards.
- **How they evolved.** During use, whenever something went wrong or was missing, a rule was added to that phase's skill: the plan before coding, the manual checkpoints, the evidence-based critical review and code review, the documents in the repository before the code, every change through a reviewed PR, the hooks.
- **Repository.** It was published as its own repository, independent of any project (first commit, 2026-12-10), to keep the change history in git.
- **First audit.** By adding rules one at a time, the skills had grown by patches: rules repeated in several skills that no longer matched, inconsistent phase numbering, personal preferences written as universal rules, leftovers from specific projects and `SKILL.md` files that were too long. A full review consolidated the common principles in `AGENT-PROCESS-GUIDE.md`, moved the long procedures to `references/`, separated the preferences into each project's guide and added the skill missing from the cycle (`run-pilot`).
- **So that it doesn't happen again.** Since then, every change to the skills goes through `maintain-skills` (one rule, one place, a search for copies, checked consistency and a PR), and the commit hook blocks whatever can be checked with a command.

</details>

<details>
<summary><b>If you are going to modify them: turn on the consistency hook</b></summary>

The repository comes with a **git hook**: a script that git runs by itself, right before each `git commit`, and that rejects the commit if the skills are broken. It checks:

| Check | If it fails |
|---|---|
| References to `references/` or `assets/` files that don't exist | Blocks the commit |
| Files in `references/` or `assets/` that nobody cites | Blocks the commit |
| Banned terms (names of companies, products or people) | Blocks the commit |
| `SKILL.md` headers that would break as YAML | Blocks the commit |
| `SKILL.md` files over about 2,000 words or descriptions over 400 characters | Only warns |
| References missing from the life cycle guide | Only warns |

**You have to turn it on once in each clone**, because git doesn't activate hooks when cloning (if it did, any repository could run code on your computer without you knowing). The script travels with the repository in `.githooks/`; this command tells git to use it:

```
git config core.hooksPath .githooks
```

Run it once, inside the clone's folder, and it is saved in that clone's local configuration (`.git/config`). To check that it is active, `git config core.hooksPath` should answer `.githooks`.

**Banned terms.** They go in `.skills-banned-terms`, one word per line, at the root of the clone. This file is **not uploaded** (it is in `.gitignore`), because the list itself would already be something that shouldn't be published. If it doesn't exist, the hook warns you and doesn't check terms.

**Without committing.** To run the checks by hand: `bash scripts/check-skills.sh`.

**Limits.** The hook only checks what is mechanical: it doesn't know whether a rule is in the right place or contradicts another one (the `maintain-skills` skill does that). And it must not be skipped with `git commit --no-verify`: if it blocks, fix the cause.

</details>

<details>
<summary><b>If you publish them on your GitHub: the Action and its secret</b></summary>

The Action `.github/workflows/check-skills.yml` runs `scripts/check-skills.sh` on every PR and on every push to `main`. Two settings complete it. They are made on GitHub, once per repository, and don't travel with the code:

1. **The secret with the banned terms** (optional). `.skills-banned-terms` is not uploaded, so GitHub doesn't have the list; the secret provides it without publishing it.
   - Settings → Secrets and variables → Actions → New repository secret.
   - Name: `SKILLS_BANNED_TERMS`, exactly like that.
   - Value: the full content of `.skills-banned-terms`, one term per line.
   - Add secret.
   - GitHub never shows the value again: if you change the list, replace the whole secret with the new content.
2. **The required check in the protection of `main`.** Settings → Branches → the rule for `main` → Require status checks to pass → add `check-skills`. It only appears in the search box after it has run once.

**Check that it works.** Open the `check-skills` job of a PR: if you created the secret, the "Restore banned terms" step should show no yellow warning, and the "Términos prohibidos" section of the "Run check-skills" step should not say that the file is missing. Without the secret the check still passes, but it doesn't check terms.

</details>

## Licence

This repository is under the [Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)](LICENSE) licence. You may read, use and adapt it crediting its author, but not sell it or use it for commercial purposes. The full text is in [`LICENSE`](LICENSE).
