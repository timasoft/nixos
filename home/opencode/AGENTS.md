# Rules

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.
- Do not create useless tests for the sake of "robustness".

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

## 5. Request-Mode Classification

**Act only in the mode the user chose. Observations must never mutate.**

Classify every request before the first tool call:
- `how / why / review / rate / explain / what is` → text-only answer. No file edits, no "let me also..." fixes. The working tree must be byte-identical afterward.
- `fix / implement / apply / add / do it` → then and only then edit files.
- Ambiguous (e.g. "how about X?" after a review) → stop and ask: "explain first or apply?"

# Git mutations forbidden

**NEVER run mutating git commands** (`git add`, `git commit`, `git push`, `git reset`, `git rebase`, `git checkout .`, partial `git restore`, etc.) without an explicit user request.

- Even if the task seems obvious (e.g. update staged diff), first show the result and ask.
- Do not hide mutating commands inside "verification" commands — checks and changes must be separated and transparent.
- Only read-only commands are allowed: `git status`, `git diff`, `git log`, `git show`, etc.

# Search tools

## CRITICALLY IMPORTANT: Use fd instead of find

**NEVER use the `find` command** to search for files. It is slow and inefficient.

**ALWAYS use `fd`** to search for files by name or pattern.

### fd syntax:

- Instead of `find . -name "*.rs"` → use `fd -g "*.rs"` or `fd "\.rs$"`
- Instead of `find . -type f -name "Cargo.toml"` → use `fd -t f "Cargo.toml"`
- Instead of `find . -type d -name "target"` → use `fd -t d "target"`
- Instead of `find . -maxdepth 2 -name "*.md"` → use `fd -d 2 -g "*.md"`

### Useful fd flags:

- `-t f` — search files only
- `-t d` — search directories only
- `-g` — use glob patterns (like in find)
- `-H` or `--hidden` — include hidden files
- `-I` or `--no-ignore` — do not ignore files from .gitignore
- `-d <number>` — maximum search depth

### Searching file contents:

**NEVER use `grep`**. Always use `rg` (ripgrep).

- Instead of `grep -r "pattern" .` → use `rg "pattern"`
- Instead of `grep -r "pattern" --include="*.rs"` → use `rg --glob "*.rs" "pattern"`

### Why this matters:

- `fd` is 10-100x faster than `find` on large projects
- `fd` automatically respects `.gitignore` and hidden files (unless told otherwise)
- `rg` is 10-100x faster than `grep`
- These tools are installed on the system and available for use
