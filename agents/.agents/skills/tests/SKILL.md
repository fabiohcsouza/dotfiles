---
name: tests
description: Add meaningful tests for a behavior using the repository's existing test setup.
argument-hint: [behavior]
---

Add tests for: $ARGUMENTS

- Use the repo's existing test runner, layout, fixtures and naming.
- Test intent and failure modes, not just a shallow return value.
- Test only what the behavior needs. Skip asserts on exact wording, copy, or whether
  a string is written a certain way unless that text is the requirement; no trivial
  tests for constants or obvious wiring.
- Mock external boundaries, not the logic under test.
- Shape: Arrange, Act, Assert. Name each test for the behavior
  (e.g. `test_returns_empty_list_when_no_market_matches`,
  `test_raises_when_api_key_is_missing`).
- On a failing test: check isolation → check mocks → fix the implementation,
  not the test (unless the test is wrong).
- For a bug, write a failing test first and confirm the fix turns it green.
- Never weaken an existing test to make a suite pass.
- Report real pass/fail counts.
