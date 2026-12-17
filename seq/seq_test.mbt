// Copyright (c) 2025 peter-jerry-ye, International Digital Economy Academy
// utils is licensed under Mulan PSL v2.
// You can use this software according to the terms and conditions of the Mulan PSL v2.
// You may obtain a copy of Mulan PSL v2 at:
//     http://license.coscl.org.cn/MulanPSL2
// THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
// EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
// MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
// See the Mulan PSL v2 for more details.

///|
test "lookahead preserves the next element" {
  let a = @seq.T::from_array([1, 2, 3])
  assert_true(a.next() is Some(1))
  assert_true(a.has_next() && a.has_next())
  assert_true(a.next() is Some(2))
  assert_true(a.next() is Some(3))
  assert_false(a.has_next())
  assert_true(a.next() is None)
  let b = @seq.Immut::from_array([1, 2, 3])
  assert_true(b.next() is Some(1))
  assert_true(b.has_next())
  assert_true(b.next() is Some(1))
  let c = b.step()
  assert_true(c.next() is Some(2))
  assert_true(b.next() is Some(1))
}

///|
test "only mutable sequences share iterator progress" {
  let a = @seq.T::from_array([1, 2, 3])
  debug_inspect(a.iter().collect(), content="[1, 2, 3]")
  assert_true(a.next() is None)
  let b = @seq.Immut::from_array([1, 2, 3])
  debug_inspect(b.iter().collect(), content="[1, 2, 3]")
  assert_true(b.next() is Some(1))
  assert_false(b.step().step().step().step().has_next())
}
