---
name: after-task-learning
description: Learning review that turns code into a reusable lesson. Conversation mode (default): the work done in this conversation. Feature mode: an existing feature in the named repos. Writes a learning document next to the skills folder (flows, steps, decisions, principles review, better alternatives) and then answers questions. Use with "after task", "/after-task-learning" or "learning document".
---

# After task: learning review

Goal: turn code into a document the user can reuse on similar tasks (same solution, patterns, design).

## Modes

Pick the mode from the request:

- **Conversation mode (default).** The user asks for the review with no feature named: the subject is the work done in this conversation.
- **Feature mode.** The user names a feature and the repos where it lives (for example "analyze the X feature in repos A and B"): the subject is that feature as it exists in the code today, whether or not it was built in this conversation. If the feature name or the repos are unclear, ask before starting.

In feature mode:
- Explore the named repos yourself (search by feature name, follow routes, endpoints, services, entities, tables, events, env vars and the front-end screens end to end). Read the real code, do not guess. For a broad sweep across many files, an Explore subagent can help.
- Do not use the conversation as a source, only the code, SQL scripts, config and tests. Git history may be used to understand why something changed, but without writing branch names or ticket numbers into the document.
- Adapt the sections: "Step by step" becomes "How it works, step by step" (the full path through the feature, layer by layer, plus its setup: tables, env vars, dependencies); "Decisions taken" becomes "Design decisions visible in the code" (infer the decision from the code and say it is inferred when the reason is not written anywhere); "Tests" describes the tests that exist, or notes that there are none.
- Everything else (diagrams, similar tasks, conclusions, principles review, better alternatives, clarifications) stays the same.

The real purpose is learning: the user does these tasks in real projects, but the documents exist so they become a better programmer and software architect. The project itself matters little; what matters is the knowledge that transfers to any other project. Write every section with that in mind.

The document is created from the start and the user reads it there, not in the terminal: reading long analysis between conversation turns is hard. The terminal only carries short messages.

Work in three phases, in order.

## Phase 1: Analyze and create the document right away

In conversation mode, review the whole conversation, the real code changes and the commands run. In feature mode, explore the named repos as described above. Either way, verify in the code before claiming anything (do not rely on memory of the conversation alone). Then **write the document immediately**, with all the sections below, without printing them in the terminal first.

- **Location:** the folder that contains `skills/` (create the folder if it does not exist; do not overwrite an existing file, check first).
- **File name:** `YYYY-MM-DD-<generic-feature-title-in-kebab-case>.md` using today's date. The name comes from the generic feature title of section 0 (the reusable pattern), not from the business or product names, so the user can find it by what it does (for example `2026-11-26-public-form-by-token-with-provisional-files-and-vault-transfer.md`).
- The document is always written in English, whatever language the user or the conversation uses. Clarifications added in phase 2 are also written in English in the document (the terminal answers can stay in the user's language).
- Diagrams stay as text (ASCII or Mermaid) so the file renders anywhere.
- Never include secrets, tokens or passwords.

Document structure, in this order:

0. **Feature title (before the first diagram).** A short generic title and one or two lines that summarize the feature as a reusable technical pattern, WITHOUT tying it to the project's business or domain names (for example "Public form by one-time token with provisional file storage and later move to a document vault", not "Customer onboarding in <product name>"). Its purpose is that the user can recognize quickly, in the future, when this knowledge applies. Add a line "Use this when:" with 2 or 3 situations in generic terms. Then the date, the repos involved and a one-paragraph summary.
1. **Business rules flow.** A simple diagram (ASCII or Mermaid) of the business rules we were asked to implement across the whole conversation: actors, triggers, states, conditions, outcomes.
2. **Technical flow.** A diagram of what was built: layers and repos touched (front, back, proxy, database, Kafka, external services), how data moves between them, and the order of calls.
3. **Step by step, in detail.** Everything done to complete the task, in order. Cover every item that applies:
   - Code written (show the key blocks, with file path and why each exists)
   - Files created, modified or deleted, per repo
   - Apps, packages and tools installed (name, version, why)
   - Environment variables added or changed (name, where, purpose, never real secret values)
   - Database tables, columns, indexes, scripts or data changes (and which SQL script was run)
   - Endpoints, DTOs, routes, guards, permissions, roles
   - Config, build, Docker, CI or deploy changes
   - Tests written or run, and how it was verified
   - Commands used, errors hit and how they were fixed
   - Anything else relevant (think of more: feature flags, migrations, mocks, seed data, logs, performance, security)
4. **Decisions taken.** A list of each decision, the alternatives that existed, and why the final one was chosen (trade-offs, constraints, project rules). Use a table: Decision | Alternatives | Why this one.
5. **Similar future tasks.** A list of other tasks the user could meet that need a similar solution, each with one line on what can be reused and what changes.
6. **General learning conclusions.** A list of lessons and patterns that apply to similar situations beyond this task (design patterns, pitfalls, checklists, rules of thumb).
7. **Design principles review.** How the code written in this task followed or broke each of these, with concrete examples from the code (file or function, what was done, why it respects or violates the principle):
   - SOLID, one by one: Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion.
   - Domain-Driven Design (entities, value objects, aggregates, domain services, bounded contexts, ubiquitous language), where it applies.
   - Clean Architecture / layering (dependency direction, business rules separated from frameworks, database and transport details), where it applies.
   Be honest: if a principle was not followed or did not apply, say so and explain why (for example because the existing codebase has its own conventions).
8. **How it could have been done differently and better.** Alternative designs or implementations that would be cleaner, simpler, safer, more scalable or easier to test, even if they were not possible in this project. For each one: what would change, what it would improve, and what it would cost. If the work was already a good solution, say so instead of inventing improvements.
9. **Clarifications.** Starts empty ("None yet"); phase 2 fills it.

Write for someone learning: explain the "why" behind each step, and name the pattern when there is one.

**Content filter.** The document exists to teach, not to manage the project. Do NOT include project-management content: branch names or git state, tickets, what is pending or not yet done, what could not be verified, open questions for the business, deploy status, or who needs to do what. Only include knowledge that stays valuable after this project is forgotten: patterns, design, technique, reasoning, pitfalls and lessons. If a problem teaches something (for example a bug that revealed a pitfall), include it as a lesson, not as a to-do.

**Gloss every technical keyword the first time it appears in each section.** Whenever you cite a code name (function, method, class, service, module, constant, variable, DTO, guard, endpoint, header, table, column, env var, file, package...), put right next to it, in parentheses, what it is and what it does or what it is for. Example: "I removed `sendInvitationEmail` (a method of the invitations service that built the email and sent it through the email provider, so the customer received the form link)". Do not assume the reader remembers it. The same applies to terms such as `x-api-key`, HMAC, presigned URL or DTO: explain them in one short clause at their first use.

When the file is written, tell the user in the terminal only: the full path of the file, and a two or three line summary of what it contains. Do not paste the document in the terminal.

## Phase 2: Questions

Ask the user to read the document and say which parts they do not understand. Answer each question in the terminal, clearly and with examples from this task, and **update the document right after each answer**:

- Add the clarification in the "Clarifications" section.
- Where it is relevant, also add it inside the section it belongs to, marked as "Clarification".
- If the question shows that something in the document was wrong or confusing, fix it there and say so.

Repeat until the user has no more questions. Do not push the user to finish.

## Phase 3: Close

When the user has no more questions, tell them whether the document is ready (say what is solid and what, if anything, still looks shaky). Make the last adjustments, then give the full path of the file once more.

## Rules

- Verify in the code first; if code and conversation disagree, trust the code and say so.
- Do not invent facts about what was done. If something is unknown, say so.
- Do not stage or commit anything.
- In code snippets, add short inline comments where they help the reader understand a step. Where a comment would not help, explain what the code does in the text next to the snippet instead.
