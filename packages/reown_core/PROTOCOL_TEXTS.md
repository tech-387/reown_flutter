# Protocol texts

The names, method names and addresses of the protocol are not string literals
in `reown_core` / `reown_sign`. The host app supplies them at runtime:

```dart
ProtocolTexts.install(texts); // once, before any core / sign client exists
```

`protocol_texts.json` (next to this file, not under `lib/`, never compiled) is
the reference table: one flat JSON object with the original value of every
key (lists are JSON arrays). Keys `cN` belong to `reown_core`, `sN` to
`reown_sign`. The host copies the table into its own bundle; the tests install
it from `test/flutter_test_config.dart`.

## Adding a key

1. Add `"cN": "<value>"` (or `"sN"`) to `protocol_texts.json`.
2. Add the key to `ProtocolTexts.requiredKeys`
   (`lib/utils/protocol_texts.dart`).
3. Read it with `ProtocolTexts.text('cN')` / `ProtocolTexts.list('cN')`.
   Values are not const: use getters, `static final` or nullable parameters
   with `?? ReownConstants.X` instead of const values and default values.

`test/protocol_texts_test.dart` fails when the keys of the JSON and of
`requiredKeys` differ.

## Literals must not come back

Do not write protocol names, method names or chain names as literals. Texts
that only humans read (logs, exception messages, `toString()`) are reworded
instead so that they hold none of those words. Check with:

```
python3 /tmp/valua_fork/scan_fork.py packages/reown_core/lib packages/reown_sign/lib
```

(expected: `fork scan: 0 literals in 0 files`), and with the guard test in
`test/protocol_texts_test.dart`.

## Hand-edited generated files

These generated files were edited by hand. After a `build_runner` run, redo
the edits (use `git diff` of the file as the reference):

- `reown_sign/lib/models/json_rpc_models.g.dart`: the JSON key
  `proposalRequestsResponses` of `WcSessionSettleRequest` is read / written
  with `ProtocolTexts.text('s3')` in `fromJson` / `toJson`.
- `reown_sign/lib/models/json_rpc_models.freezed.dart`: `toString()` texts
  without the `Wc` prefix; in `SessionSettleRequest` the field label is
  `offerRequestsResponses` and the value is read through a local variable.
- `reown_sign/lib/models/proposal_models.freezed.dart`: `toString()` texts
  `SessionOffer`, `OfferData`, `OfferRequests`, `OfferRequestsResponses`.
- `reown_sign/lib/models/basic_models.freezed.dart` and
  `reown_core/lib/models/basic_models.freezed.dart`: `toString()` texts
  `SignError` / `CoreError`.

## Signature verification

`reown_sign` has no built-in verification of authenticated-session signatures
(it pulled the Keccak digest and the secp256k1 curve in). The host supplies it
with `AuthSignature.verifier`; without it `AuthSignature.verifySignature`
throws an `UnsupportedError`.

## Attestation verification

`Verify` validates a v2 attestation JWT only when the host installs a
verifier:

```dart
Verify.attestationVerifier = JWTValidator.verifyAttestation;
```

`JWTValidator` (ES256 over the P-256 verify key, pointycastle) is still in
`verify/jwt_validation.dart`, but nothing in the package calls it. An app that
only connects to a wallet never receives a request to verify, and without the
call the compiler drops the elliptic-curve code. That matters because
pointycastle's EC code looks its random source up by name
(`SecureRandom()`), which keeps the library's whole algorithm registry, and
with it every curve and digest name, in the app.

Without a verifier a v2 attestation resolves to null and the verify context
of the request is unknown. A host that acts as a wallet must install one.

## pointycastle

Never construct an algorithm by name (`ECDomainParameters('prime256v1')`,
`Digest('SHA-256')`, `SecureRandom()`): use the class
(`ECCurve_prime256v1()`, `SHA256Digest()`, `FortunaRandom()`), and import the
narrow library, not `export.dart`.
