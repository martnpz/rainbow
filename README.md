# Rainbow

Tasty rainbows for your terminal like these:

![Screenshot](/docs/rainbow.png?raw=true "Rainbow")

This app was inspired by lolcats, but written in Blood.

### Table of Contents

1. [Installation](#installation)
2. [Usage](#usage)
3. [As library](#as-library)
4. [See Also](#see-also)
5. [License](#license)

## Installation

You can download the latest binary from
[here](https://github.com/arsham/rainbow/releases), or you can compile from
source with the Blood 0.0.24 toolchain:

```bash
blood build -o rainbow
```

Run it directly from source with:

```bash
blood run . -- hello
```

Verify the package with:

```bash
scripts/verify.sh
```

### Building a release

Build a versioned, optimized release archive with:

```bash
scripts/release.sh v1.0.0
```

This runs `scripts/verify.sh`, builds `deploy/rainbow` with
`blood build --release`, creates
`deploy/rainbow_<version>_<os>_<arch>.tar.gz` and writes its checksum to
`deploy/SHA256SUMS`. With no argument, the version is taken from the exact Git
tag at `HEAD`. Binaries are built natively for the host platform; Blood 0.0.24
supports Linux x86-64-v3, Linux arm64, and macOS 15+ arm64, with Windows support
experimental. Pushing a `v*` tag runs `.github/workflows/release.yml`, which
builds Linux x86-64, Linux arm64, and macOS arm64 archives and publishes a
GitHub release.

## Usage

You can pipe the text into the app in many ways. Choose one that is suitable for
you:

```bash
# File contents:
rainbow < filename.txt

# Echo a string:
echo "Any quotes" | rainbow

# Here string:
rainbow <<END
Consectetur aliqua do quis sed
proident enim fugiat occaecat nisi
in deserunt culpa aliquip do excepteur.
END

# Output of a program:
ls -l | rainbow
```

## As library

Blood exposes two functions in package `rainbow`:

```blood
// Paint returns the painted text, allocating a new string.
pub fn paint(input: str, seed: u64) -> str

// PaintInto appends painted text to an existing Bytes buffer.
pub fn paint_into(input: str, seed: u64, mut out: std.bytes.Bytes)
```

The Go `Light` struct, `io.Reader`/`io.Writer` integration and `ErrNilWriter`
are removed; `paint_into` is the reusable-buffer replacement.

## See Also

See also [Figurine][figurine]. It prints beautiful ASCII arts in FIGlet.

## License

Use of this source code is governed by the Apache 2.0 license. License that can
be found in the [LICENSE](./LICENSE) file.

[go-rainbow]: https://github.com/arsham/rainbow
[figurine]: https://github.com/arsham/figurine
[glolcat]: https://github.com/cezarsa/glolcat
