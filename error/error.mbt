// Copyright 2025 International Digital Economy Academy
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

///|
#derive(Debug)
priv suberror Reraise {
  Reraise((String, Error?))
}

///|
#callsite(autofill(loc))
pub fn[A] reraise(e : Error, loc~ : SourceLoc) -> A raise {
  match e {
    Reraise((msg, cause)) =>
      raise Reraise(
        (
          (
            $|\{msg}
            $|  at \{loc}
          ),
          cause,
        ),
      )
    Failure(msg) =>
      match msg.split_once("FAILED") {
        Some((prefix, rest)) =>
          raise Reraise(
            (
              (
                $|Failed\{rest}
                $|  at \{prefix}
                $|  at \{loc}
              ),
              None,
            ),
          )
        _ => panic()
      }
    e => raise Reraise((e.to_string() + "\n  at \{loc}", None))
  }
}

///|
#callsite(autofill(loc))
pub fn[A] fail_with(
  message : String,
  cause : Error,
  loc~ : SourceLoc,
) -> A raise {
  raise Reraise(
    (
      (
        $|FAILED: \{message}
        $|  at \{loc}
      ),
      Some(cause),
    ),
  )
}

///|
#callsite(autofill(loc))
pub fn[A] fail(message : String, loc~ : SourceLoc) -> A raise {
  raise Reraise(
    (
      (
        $|FAILED: \{message}
        $|  at \{loc}
      ),
      None,
    ),
  )
}

///|
test "reraising adds locations and preserves the cause" {
  try {
    let _ : Unit = fail("inner") catch {
      e => fail_with("outer", e) catch { e => reraise(e) }
    }
  } catch {
    Reraise((outer, Some(Reraise((inner, None))))) => {
      assert_true(outer.contains("FAILED: outer"))
      assert_true(inner.contains("FAILED: inner"))
      assert_eq(outer.split("  at ").count(), 3)
      assert_eq(inner.split("  at ").count(), 2)
    }
    _ => fail("expected nested causes")
  } noraise {
    _ => fail("expected an error")
  }
}
