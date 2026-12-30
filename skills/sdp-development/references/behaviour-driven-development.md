# Behaviour-driven development

Start from what the user does, then work inwards.

| Acceptance criterion | Test phase |
|---|---|
| Given | Arrange |
| When | Act |
| Then | Assert |

## Outside in

1. Turn one criterion into a test at the user's level, such as a browser or API test. It fails.
2. Find the first missing piece, often the screen. Drive it with smaller tests.
3. Move to the next layer: API, logic, data.
4. When the inner tests pass and the parts are connected, the outer test passes.
5. Take the next criterion.

The outer test tells you when to stop. The story is implemented when all its criteria pass.

## Example

```gherkin
Scenario: Member renews before expiry
  Given a membership that expires in 30 days
  And the member is logged in
  When they submit a valid renewal
  Then a reference number is shown
  And the membership status is "Renewal in progress"
```

- Describe behaviour, not clicks. "Submits a valid renewal" survives a redesign.
- One action per scenario.
- A Gherkin tool is optional. Plain tests named after the criteria work as well. Use what the project has.
- Not every criterion needs a browser. Push edge cases to faster tests.
