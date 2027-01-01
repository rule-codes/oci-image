# oci-image

An independent implementation of OCI Image. Not affiliated with, endorsed by or certified by the Open Container Initiative.

Use this package when you need values from the OCI Image Format Specification as types: an image digest and a platform.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/oci-image", branch: "main")`
- `.product(name: "OCI Image", package: "oci-image")`

## Products

- `OCI Image` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### OCI_Image

- `OCI.Image` (enum)
- `OCI.Image.Digest` (struct)
- `OCI.Image.Digest.Error` (enum)
- `OCI.Image.Platform` (struct)
- `OCI.Image.Platform.Architecture` (struct)
- `OCI.Image.Platform.Component` (enum)
- `OCI.Image.Platform.Component.Error` (enum)
- `OCI.Image.Platform.Error` (enum)
- `OCI.Image.Platform.OS` (struct)
