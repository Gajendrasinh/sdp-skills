# Test-driven development

Write a failing test, make it pass, improve the design.

## The cycle

1. **Red.** Write the smallest test for the next behaviour. Run it. It must fail because the behaviour is missing, not because of a typo or a missing import.
2. **Green.** Write just enough code to pass. Resist extras.
3. **Refactor.** Tidy code and tests while everything stays green. Add no behaviour here.

Then commit and repeat.

## Discipline

- No production code without a failing test that needs it
- No more test than is needed to fail
- No more code than is needed to pass

## Working this way with the AI assistant

- List the behaviours first and confirm the order, simplest first.
- Run the test in the red step and show the failure. Writing test and code together and running once skips the proof that the test works.
- Never weaken or delete a test to reach green. If the test is wrong, say why before changing it.
- If a step needs a lot of code, choose a smaller test.

## When it fits less well

For exploration, visual styling or a spike, try things freely, then discard the spike and build the real version test-first.
