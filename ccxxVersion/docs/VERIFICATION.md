# Verification

Environment used for the checks below:

| Item | Value |
|---|---|
| OS | Linux 7.2.11-arch1-1 x86_64 |
| Compiler | g++ 16.2.1 |
| CMake | 4.4.4 |
| Ninja | 1.13.2 |
| BlueZ headers | 5.87 |
| Python | not used by the build, tests or examples |

## Commands and results

Normal build and tests:

```sh
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build -j 4
ctest --test-dir build --output-on-failure
```

Result: **pass** (all test groups).

AddressSanitizer + UndefinedBehaviorSanitizer:

```sh
cmake -S . -B build-asan -G Ninja \
  -DCMAKE_BUILD_TYPE=Debug -DXBOOM_SANITIZE=ON
cmake --build build-asan -j 4
ASAN_OPTIONS=detect_leaks=1 ctest --test-dir build-asan --output-on-failure
```

Result: **pass**.

ThreadSanitizer:

```sh
cmake -S . -B build-tsan -G Ninja -DCMAKE_BUILD_TYPE=Debug \
  -DCMAKE_CXX_FLAGS='-fsanitize=thread -fno-omit-frame-pointer -g' \
  -DCMAKE_EXE_LINKER_FLAGS='-fsanitize=thread'
cmake --build build-tsan -j 4
TSAN_OPTIONS=halt_on_error=1 ctest --test-dir build-tsan --output-on-failure
```

Result: **pass**.

Repeated runner test, to catch shutdown races:

```sh
for i in $(seq 1 200); do ./build/xboom_tests >/dev/null || exit 1; done
```

Result: **pass**, no run above 1 s (max observed 109 ms after the
`SessionRunner::stop()` wakeup fix).

Shared-library build:

```sh
cmake -S . -B build-shared -G Ninja -DCMAKE_BUILD_TYPE=Debug \
  -DBUILD_SHARED_LIBS=ON
cmake --build build-shared -j 4
ctest --test-dir build-shared --output-on-failure
```

Result: **pass**.

No-platform build (simulates a system without BlueZ headers):

```sh
cmake -S . -B build-noplat -G Ninja -DCMAKE_BUILD_TYPE=Debug \
  -DXBOOM_PLATFORM_LINUX=OFF -DXBOOM_BUILD_EXAMPLES=OFF
cmake --build build-noplat -j 4
ctest --test-dir build-noplat --output-on-failure
```

Result: **pass**.

Install and external consumer:

```sh
cmake --install build --prefix /tmp/opencode/xboom-install
# a separate CMake project:
find_package(xboom CONFIG REQUIRED)
target_link_libraries(consumer PRIVATE xboom::core xboom::platform_linux)
```

Result: **pass**; the consumer compiled and printed the expected volume frame
`41 54 07 02 02 1e 0f d1`.

Formatting:

```sh
clang-format --dry-run --Werror include/xboom/*.hpp src/*.cpp \
  platform/linux/include/xboom/platform/linux/*.hpp \
  platform/linux/src/*.cpp tests/*.hpp tests/*.cpp examples/*.cpp
```

Result: **pass**.

## Not executed

- No frame was sent to a real LG-PL7 during this port. The example is
  read-only after the handshake and was compiled, not run against hardware.
- No firmware transfer, factory reset, lighting write, volume write or other
  state-changing frame was exercised.
- The 38-byte EQ block, 101/16-byte capability blobs and incomplete inbound
  map remain undecoded; tests cover only the modeled fields, not invented
  meanings.
