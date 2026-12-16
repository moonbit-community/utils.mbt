///|
test "pull one X.690 value at a time and ignore an incomplete tail" {
  let records = @crypto.X690::from_iter(b"\x04\x01a\x04\x01b\x04\x02c".iter())
  guard records.next() is Some(first) else { fail("missing first value") }
  debug_inspect(
    first,
    content=(
      #|{
      #|  tag: OctetString,
      #|  construction: Primitive,
      #|  class: Universal,
      #|  content: <Bytes: [0x61]>,
      #|}
    ),
  )
  guard records.next() is Some(second) else { fail("missing second value") }
  assert_eq(second.to_bytes(), b"\x04\x01b")
  assert_true(records.next() is None)
}
