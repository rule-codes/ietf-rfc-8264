# ietf-rfc-8264

An independent implementation of IETF RFC 8264. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you check that a string belongs to the PRECIS FreeformClass of RFC 8264, or need the PRECIS derived property value of a code point.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-8264", branch: "main")`
- `.product(name: "IETF RFC 8264", package: "ietf-rfc-8264")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 8264` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_8264

- `IETF.RFC.8264` (enum)
- `IETF.RFC.8264.Error` (enum)
- `IETF.RFC.8264.Freeform` (struct)
- `IETF.RFC.8264.Value` (enum)
