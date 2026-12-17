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
pub(open) trait ByteSequence {
  fn iter(Self) -> Iter[Byte]
}

///|
pub impl ByteSequence for Bytes with fn iter(self) {
  self.iter()
}

///|
pub impl ByteSequence for @buffer.Buffer with fn iter(self) {
  self.to_bytes().iter()
}

///|
pub impl ByteSequence for Array[Byte] with fn iter(self) {
  self.iter()
}

///|
pub impl ByteSequence for FixedArray[Byte] with fn iter(self) {
  self.iter()
}

///|
pub impl ByteSequence for Iter[Byte] with fn iter(self) {
  self
}

///|
pub(open) trait CharSequence {
  fn iter(Self) -> Iter[Char]
}

///|
pub impl CharSequence for StringView with fn iter(self) {
  self.iter()
}

///|
pub impl CharSequence for String with fn iter(self) {
  self.iter()
}

///|
pub impl CharSequence for Iter[Char] with fn iter(self) {
  self
}
