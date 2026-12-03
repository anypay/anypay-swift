# Events

Anypay events are [CloudEvents 1.0](https://cloudevents.io). Every type is named
`com.anypayx.<resource>.<action>.v<N>` (for example `com.anypayx.invoice.paid.v1`) and has a JSON Schema in
[anypay-spec](https://github.com/anypay/anypay-spec/tree/main/events).

This SDK does not emit events of its own; it parses and validates the events Anypay sends. Today it only checks the
type name. When the generated client lands, this folder gets:

- `schemas/`: the event JSON Schemas copied from anypay-spec (never edited here),
- generated payload types for each event type,
- `CATALOG.md`: a generated list of every event type the SDK understands.
