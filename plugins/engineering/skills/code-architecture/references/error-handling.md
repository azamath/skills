# Error Handling

## Rules

1. **Catch an error only when there is another scenario to follow**, one that continues the work differently. A specific answer the user can act on, such as "card declined, try another", is a scenario. Logging the error or showing "something went wrong" is not.
2. **The boundary translates, the flow decides.** The code that calls an external service turns its error into an outcome the system understands. The flow that called it picks the next scenario.
3. **Let every other error through.** Logging and monitoring live in the service layer integrated with the infrastructure, which receives uncaught errors.
4. **Report a failure that a fallback hides.** When the flow continues after a failure, such as using yesterday's exchange rate because the service is down, the service layer never sees the error. Pass it there through one shared function, such as `reportError(e)`. An expected refusal, such as a declined card, is not a failure and needs no report.

## Example

```ts
async function getRate(currency: string) {
  const latest = await fetchRate(currency) // boundary: returns an outcome
  if (latest.ok) return latest.rate

  reportError(latest.error) // the fallback would hide the outage
  return getLastSavedRate(currency) // if this throws, let it through
}
```
