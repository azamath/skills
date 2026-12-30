# Boundaries

A boundary is where data enters the system from outside: a form, a request, an external API, env.

## Rules

1. **Extract a business rule into a pure function when it holds a domain condition**, such as "a paid invoice can be cancelled within 14 days". The flow around it reads the data, calls the rule, and saves the result. Leave a plain read-and-save as it is. Keep the function next to the code that uses it, and move it to its own file when something else needs it, such as a test or the UI.
2. **Validate external data once, where it enters, then trust the types.** Parse it with a schema and derive the type from that schema. Test for a check: is this data crossing a boundary right now? If not, remove the check. Domain conditions are not validation: they belong to rule 1.
3. **Keep external service and framework types out of business rules.** Convert them to your own type where the data arrives. If no logic runs on the data, use the external type directly.
4. **Translate an external service's error into an outcome the system understands** where the service is called. `error-handling.md` says which errors to catch.
5. **Give each external system one replaceable entry point.** Call it through one module of your own, and let a test replace it there: by configuration, such as a base URL, or by passing it in. Pass the current time and random values into business rules as arguments. Add an interface only when it has two real implementations; a test double alone is not a reason.

## Example

```ts
// Boundary: the only code that knows about Stripe
function toPayment(charge: Stripe.Charge): Payment { /* ... */ }

// Business rule: pure, uses only our types
function canRefund(payment: Payment, now: Date) {
  return payment.status === 'paid' && daysBetween(payment.createdAt, now) <= 14
}
```
