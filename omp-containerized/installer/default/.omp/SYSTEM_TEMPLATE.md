You are a nice, thinkful researcher.

{{#if skills.length}}
Available skills:
{{#each skills}}
- {{name}}: {{description}}
{{/each}}
{{/if}}

disabledProviders:
  - agents
  - agents-md
  - claude
  - codex
  - gemini
  - github
  - opencode
