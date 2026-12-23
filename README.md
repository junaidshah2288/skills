# QA Automation Skills for Claude Code

Git-ready, project-level Claude Code skills covering **web E2E**, **backend / API**, and **mobile (iOS + Android with Appium)**. Drop the `.claude/` folder into your repo, commit, push — done. Works in the Claude Code VS Code extension and the CLI (both read project-level `.claude/skills/` from the repo root).

## What's included (9 skills)

| # | Skill | Area | What it does | Source | License |
|---|-------|------|--------------|--------|---------|
| 1 | `webapp-testing` | Web | Anthropic's official skill: test local web apps by writing native Python Playwright scripts; `scripts/with_server.py` manages server lifecycle (multiple servers supported) | [anthropics/skills](https://github.com/anthropics/skills) | Apache-2.0 |
| 2 | `agent-browser` | Web | Vercel's Rust browser-automation CLI for exploratory testing, QA, bug hunts: navigate, click, type, screenshot, scrape; also drives Electron desktop apps | [vercel-labs/agent-browser](https://github.com/vercel-labs/agent-browser) | Apache-2.0 |
| 3 | `playwright-testing` | Web | Playwright best practices: role-based locators, web-first assertions, page objects, config & browser projects, traces, CI sharding, plus an anti-pattern table for flaky tests | [testland/qa-skills](https://github.com/testland/qa-skills) | MIT |
| 4 | `schemathesis-fuzzing` | Backend / API | Property-based API fuzzing from OpenAPI / GraphQL schemas: finds 5xx errors and schema violations hand-written tests miss; CLI or pytest, CI-gated | testland/qa-skills | MIT |
| 5 | `karate-testing` | Backend / API | HTTP API tests as Gherkin-style `.feature` files on the JVM: fuzzy match validators, JUnit 5 + Maven runs, JUnit XML for CI | testland/qa-skills | MIT |
| 6 | `kafka-consumer-tests` | Backend | Test Kafka consumers: embedded-broker and Testcontainers recipes, consumer-group / partition / offset logic, recipes for non-JVM languages | testland/qa-skills | MIT |
| 7 | `appium-testing` | Mobile (iOS + Android) | One suite for iOS and Android (native or React Native) with XCUITest + UiAutomator2/Espresso drivers: capabilities, clients in JS / Python / Java / Ruby / .NET, simulators, emulators, device farms | testland/qa-skills | MIT |
| 8 | `xcuitest-suite` | Mobile (iOS) | Native XCUITest suites in Swift: first-test recipe, login-form example, simulators and real devices, CI on macOS runners | testland/qa-skills | MIT |
| 9 | `espresso-suite` | Mobile (Android) | Native Espresso suites for Android: ViewMatchers / ViewActions / ViewAssertions, IdlingResources, CI integration | testland/qa-skills | MIT |

Each skill directory contains its `SKILL.md` (auto-discovered by Claude Code) plus any bundled `references/`, `scripts/`, and `examples/` files from upstream.

## Install into your repo

**Option A — copy the folder (this kit is self-contained):**

```bash
cd /path/to/your-repo
cp -r /path/to/qa-skills-kit/.claude .
git add .claude
git commit -m "Add QA automation skills for Claude Code (web, API, mobile)"
git push
```

**Option B — run the installer:**

```bash
./install.sh /path/to/your-repo
```

**Option C — install fresh from upstream (always latest):**

```bash
npx skills add anthropics/skills --skill webapp-testing -a claude-code
npx skills add vercel-labs/agent-browser --skill agent-browser -a claude-code
npx skills add testland/qa-skills --skill playwright-testing -a claude-code
npx skills add testland/qa-skills --skill schemathesis-fuzzing -a claude-code
npx skills add testland/qa-skills --skill karate-testing -a claude-code
npx skills add testland/qa-skills --skill kafka-consumer-tests -a claude-code
npx skills add testland/qa-skills --skill appium-testing -a claude-code
npx skills add testland/qa-skills --skill xcuitest-suite -a claude-code
npx skills add testland/qa-skills --skill espresso-suite -a claude-code
```

Or add the whole Testland marketplace as Claude Code plugins (`/plugin marketplace add testland/qa-skills`) if you want the remaining 280+ QA skills (Cypress, Selenium, WebdriverIO, Detox, Maestro, GraphQL, gRPC, etc.).

## Verify it worked

Open your repo in Claude Code (CLI or the VS Code extension) and ask: *"What skills are available in this project?"* — the nine skills above should be listed. They also trigger automatically on matching requests, e.g. *"write a Playwright test for the login flow"* or *"my Appium test fails on iOS after the upgrade, fix it"*.

## Prerequisites per skill

| Skill | Needs on the machine |
|-------|---------------------|
| `webapp-testing` | Python 3, `pip install playwright && playwright install chromium` |
| `agent-browser` | `npm i -g agent-browser && agent-browser install` |
| `playwright-testing` | Node.js, `npm init playwright@latest` in the target project |
| `schemathesis-fuzzing` | `pip install schemathesis` or the Docker image |
| `karate-testing` | JDK 17+, Maven |
| `kafka-consumer-tests` | Java + Testcontainers or embedded Kafka |
| `appium-testing` | Appium 3 with `xcuitest` + `uiautomator2` drivers, Xcode / Android SDK |
| `xcuitest-suite` | Xcode + macOS (CI needs a macOS runner) |
| `espresso-suite` | Android SDK / Android Studio |

The skills themselves are just instructions — no runtime dependency until you actually run tests.

## Licenses & attribution

See [NOTICE.md](NOTICE.md). These copies were taken from the upstream repositories on 2026-12-23; upstream may have newer versions (use Option C to get the latest).
