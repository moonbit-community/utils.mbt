# Utility library for MoonBit (work in progress)

After publication, add `moonbit-community/utils` with `moon add`, then import the packages you need
in `moon.pkg`. There is no root package.

| Package | Purpose |
| --- | --- |
| `moonbit-community/utils/codec` | Chunked Base64 and URI escaping |
| `moonbit-community/utils/seq` | Mutable and immutable sequences |
| `moonbit-community/utils/error` | Add source locations and causes to errors |
| `moonbit-community/utils/crypto` | Hashes, HMAC, RSA and X.690 utilities |
| `moonbit-community/utils/jwt` | RS256 signing |

For example, with `moonbit-community/utils/codec` imported:

```mbt
test {
  let chunks = [b"f", b"oo", b"!"].iter()
  inspect(String::from_iter(@codec.base64_encode(chunks)), content="Zm9vIQ==")
}
```

`base64_encode` pads at the end of the stream, including in URL-safe mode.
`base64_decode` accepts unpadded input and does not validate the alphabet.
The URI helpers work on single-byte character values, not UTF-8 sequences.
The cryptographic and JWT helpers are experimental, not audited, and assume
well-formed inputs.

## Development

Tested with MoonBit 1.0.0-rc2 nightly (2026-12-13).

```sh
moon fmt --check
moon check --target all --deny-warn
moon test --target all --deny-warn
```
