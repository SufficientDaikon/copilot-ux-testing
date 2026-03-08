# copilot-ux-testing

> **Part of [sdd-vscode-agents](https://github.com/SufficientDaikon/sdd-vscode-agents)** — install the full collection for the complete SDD pipeline + UI/UX lifecycle.

A VS Code Copilot agent plugin that validates implemented frontend against UX specifications with E2E testing, accessibility audits, and usability scoring.

## What it does

The **ux-testing** agent runs comprehensive UX validation:
- E2E flow testing against user journey maps
- Accessibility audits (WCAG 2.1 AA compliance)
- Responsive testing at all breakpoints from wireframes
- Interaction state verification against UX spec
- Performance assessment (Core Web Vitals)
- Cognitive load and usability scoring

## Hooks included

| Hook | Event | What it does |
|------|-------|-------------|
| **Spec detection** | `SessionStart` | Auto-detects package.json (frontend), UX spec, and IA document for test planning |
| **Test report** | `Stop` | Surfaces the test report summary with critical, major, and minor issues |

## Install

### Via Copilot CLI
```bash
copilot plugin install SufficientDaikon/copilot-ux-testing
```

### Via VS Code settings

Clone the repo and add to your `settings.json`:
```json
"chat.plugins.paths": {
    "/path/to/copilot-ux-testing": true
}
```

### Via local path
```bash
git clone https://github.com/SufficientDaikon/copilot-ux-testing.git
copilot plugin install ./copilot-ux-testing
```

## Usage

Switch to the **ux-testing** agent in VS Code chat, then:
```
Run UX testing against the ux-spec.md
```
**Expected output**: A ux-test-report.md with test results, accessibility audit, and usability scores.

## Pipeline position

```
frontend-impl -> **ux-testing** (final phase)
```

## Full collection

This agent works best as part of the full SDD + UI/UX pipeline. Install all 13 agents:

```bash
copilot plugin install SufficientDaikon/sdd-vscode-agents
```

See the [full collection](https://github.com/SufficientDaikon/sdd-vscode-agents) for documentation and the complete agent list.

## License

MIT
