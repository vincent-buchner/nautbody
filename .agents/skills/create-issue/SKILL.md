---
name: Create Issue
description: Draft a Nautbody GitHub issue for a feature, bug/fix, revert, docs, or maintenance request, using the matching issue template and the output shape of that template.
---

# Create Issue

Use this skill when the user wants to create, draft, or prepare an issue for
Nautbody. The skill produces a draft only. It does not create the GitHub issue, commit files, or push changes unless the user explicitly asks for that as a separate step.

## 1. Identify the issue type

Determine which kind of issue the user is creating. Supported types and their
templates:

| User may say                                  | Template                                      | GitHub issue type       |
| --------------------------------------------- | --------------------------------------------- | ----------------------- |
| `feat`, `feature`                             | `.github/ISSUE_TEMPLATE/feature-request.yaml` | `Feature`               |
| `bug`, `fix`                                  | `.github/ISSUE_TEMPLATE/bug-report.yaml`      | `Fix`                   |
| `revert`                                      | `.github/ISSUE_TEMPLATE/bug-report.yaml`      | `Revert`                |
| `docs`, `documentation`                       | `.github/ISSUE_TEMPLATE/docs.yaml`            | Use the template or ask |
| `maintenance`, `refactor`, `testing`, `build` | `.github/ISSUE_TEMPLATE/maintenance.yaml`     | Use the template or ask |

If the type is ambiguous, ask the user and show this list. If the user gives a
type that is not listed, ask which supported type fits best.

## 2. Read the template and build its output shape

Read the matching template before asking for details or drafting. Never assume
the feature request sections apply to every issue.

Build the output shape from the template's form fields:

- Ignore `markdown` blocks; they are instructions, not issue sections.
- Use each field's `attributes.label` as the section heading.
- Preserve the field order from the template.
- Include dropdown and checkbox options, since the user needs to choose from
  them.
- Note which fields are required under `validations.required`.
- Use the template's top-level `type` as the suggested GitHub issue type when
  present.
- Ignore YAML metadata such as `name`, `description`, `body`, `id`, and
  `attributes` in the final draft.

If the template is empty or missing, say so. Ask the user whether to use a
generic issue shape or stop. Do not silently substitute the feature request
shape.

## 3. Show the output shape before collecting details

Present the shape to the user so they know exactly what the finished issue will
contain. For example:

```text
This is the shape I will use for a maintenance issue:

1. Type (required) - Refactoring | Testing | Build tooling | General maintenance
2. Affected Pieces (required) - Backend | Frontend | Test suite | CI
3. Reason (required)
4. Scope / Acceptance Criteria (required)
5. End Users (required)
6. Risks and Rollout (required)
7. Links and Sources (optional)
```

Use the actual labels and options from the selected template, not the example
above. If the user has already provided some details, mark those as received and
ask only for what is missing.

## 4. Choose the output destination

Default to **chat**. If the user wants a file, ask for the exact path before
writing anything. Do not choose a path on the user's behalf when they have not
specified one. Do not overwrite an existing file without confirmation.

## 5. Collect the details

Ask concise follow-up questions for missing information. Group related
questions where possible instead of asking one field at a time.

Do not invent facts, versions, reproduction steps, links, acceptance criteria,
risk assessments, or rollout plans. If the user does not know something, record
it as open or unknown rather than filling it in.

Use clear, light language so developers from different backgrounds can follow
the issue. Explain project-specific terms when they are necessary.

Follow the template's own field descriptions and quality bars, including the
guidance for useful links and specific sources in the `Links and Sources`
section.

## 6. Draft and preview

Draft a short, descriptive title and a body that follows the template's output
shape exactly. Show the draft to the user and ask for corrections before
finalizing it.

For a feature, that means using the feature template's sections. For a bug, a
revert, docs, or maintenance, use that template's sections instead. The shape is
determined by the template, not by this skill.

## 7. Output the final draft

For chat output, return a fenced Markdown block with the title and body:

```md
# <issue title>

**Suggested issue type:** <type from the template, if known>

<template-shaped body>
```

For file output, write the same Markdown content to the exact path the user
provided.

After producing the draft, stop. Do not create the GitHub issue, add labels,
commit the file, or push unless the user explicitly asks for that as a separate
step.
