///|
test "Base64 carries partial groups across empty chunks and flushes once" {
  let chunks = [b"f", b"", b"oo", b"!"].iter()
  let encoded = @codec.base64_encode(chunks)
  assert_true(encoded.next() is Some('Z'))
  inspect(String::from_iter(encoded), content="m9vIQ==")
  assert_eq(
    Bytes::from_iter(@codec.base64_decode([|"Z", "m9", "", "vIQ"|])),
    b"foo!",
  )
  inspect(String::from_iter(@codec.base64_encode([|b""|])), content="")
}

///|
test "URL-safe alphabet with split padding" {
  inspect(
    String::from_iter(@codec.base64_encode([|b"\xfb\xff"|], url_safe=true)),
    content="-_8=",
  )
  assert_eq(
    Bytes::from_iter(@codec.base64_decode([|"-", "_8", "="|], url_safe=true)),
    b"\xfb\xff",
  )
}

///|
test "URI delimiters and incomplete escapes" {
  inspect(@codec.uri_encode("/a+b", skip_gen_delims=true), content="/a%2Bb")
  inspect(@codec.uri_encode("/a+b", skip_sub_delims=true), content="%2Fa+b")
  inspect(@codec.uri_decode("a%2fb%2", stream=true), content="a/b")
  try @codec.uri_decode("a%") catch {
    Failure(_) => ()
    e => raise e
  } noraise {
    _ => fail("expected an incomplete escape error")
  }
}
