<div align="center">

<img src="https://img.shields.io/badge/VS%20Code%20Copilot%20Agent-UX%20Tester-A177FE?style=for-the-badge&logo=github-copilot&logoColor=white" />

# copilot-ux-testing

*Validates implemented frontend against UX specifications with automated testing.*

[![Part of SDD Agent Suite](https://img.shields.io/badge/Part%20of-SDD%20Agent%20Suite-A177FE?style=flat-square)](https://github.com/SufficientDaikon/sdd-vscode-agents)

</div>

---

## What It Does

The **UX Testing** agent validates that the implemented frontend faithfully reproduces the UX specifications. It runs end-to-end flow tests, accessibility audits, responsive checks, interaction state verification, and performance assessments.

It goes beyond traditional testing by checking UX-specific criteria: Are transitions smooth? Do loading states appear correctly? Does form validation match the spec? Are all keyboard navigation paths working? Is the responsive behavior correct at every breakpoint?

The test results map directly back to UX specification requirements, making it easy to identify exactly which interaction behaviors, accessibility requirements, or responsive rules need attention.

## Features

- ✅ End-to-end user flow testing against UX specs
- ✅ Automated accessibility audits (WCAG compliance)
- ✅ Responsive behavior verification across breakpoints
- ✅ Interaction state and transition testing

## Installation

1. Install the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) extension
2. Open VS Code Copilot Chat
3. Use `@ux-testing` to invoke this agent

## Usage

```
@ux-testing Test the dashboard implementation against the UX specification
```

## Part of the SDD Agent Suite

This agent is one of 13 specialized Copilot Chat participants in the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) ecosystem.

| Agent | Role |
|---|---|
| **spec-writer** | Specification Architect |
| **implementer** | Implementation Engineer |
| **reviewer** | Compliance Reviewer |
| **packager** | Package Engineer |
| **ui-lifecycle-master** | UI Lifecycle Orchestrator |
| **ux-research** | UX Researcher |
| **info-arch** | Information Architect |
| **wireframe** | Wireframe Designer |
| **ui-design** | Visual Designer |
| **ux-design** | UX Designer |
| **frontend-impl** | Frontend Engineer |
| **design-reviewer** | Design Reviewer |
| **ux-testing** | UX Tester |

## License

MIT
