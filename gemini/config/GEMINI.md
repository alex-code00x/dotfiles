## Git Commit Rules (CRITICAL)
- Apply this rule **ONLY when creating a new git commit**. Never rewrite, amend, or rebase existing commit history unless explicitly instructed by the user.
- When creating a commit, always append a blank line followed by the exact `Co-authored-by` trailer matching **your own agent identity**:
  - **If you are Gemini CLI or Antigravity:**
    `Co-authored-by: gemini-code-assist <200291788+gemini-code-assist@users.noreply.github.com>`
  - **If you are OpenAI Codex CLI:**
    `Co-authored-by: codex <codex@openai.com>`
  - **If you are Claude Code:**
    `Co-authored-by: claude <81847+claude@users.noreply.github.com>`
- Use two `-m` flags in `git commit` so Git automatically inserts the required blank line before the trailer:
  `git commit -m "<commit summary>" -m "Co-authored-by: <your-matching-trailer>"`
