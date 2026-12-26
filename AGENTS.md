# Project Rules

## TDD (Test-driven Development) - MANDATORY
You must strictly follow the Red_Green-Refactor cycle for EVEY code change:

### The Cycle
1. RED : Write a failing test FIRST. Do NOT write any production code yet.
2. RUN the test and confirm it FAILS for the expected reason.
3. GREEN : Write the absolute MINIMUM code to make the test pass.
4. Run the test and confirm it PASSES.
5. REFACTOR : Clean up the code while keeping all tests green.

### Rules
- One test at a time. Never write multiple tests before making the first one pass.
- Never modify a test to make implementation pass. Tests are the source of truth.
- Never write production code without a failing test first.
- After Refator, always run tests again to ensure they still pass.

## Project-specific rules (added 2026-12-26)

1. **UI code**: screen code under `app/web/` may be verified in the browser instead of by a failing test first. This is the only exception to the TDD rules above. Server and shared logic still need the test first. Say in the report what was checked in the browser.
2. **Changed requirements**: when a requirement changes, update the affected test's expectation first, and tell the user which test changed and why. Never change a test just to make the implementation pass.
3. **Development DB**: run SELECT only. Never write to it.
4. **GitHub**: the repository is public. Push only a copy with connection values masked, never the local history as is. Check for leftover secrets (file contents and file names) before pushing. Never write account names, passwords, or server addresses in this file or any other tracked file.
