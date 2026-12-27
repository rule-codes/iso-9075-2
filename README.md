# iso-9075-2

Use this package when you need a SQL statement, identifier or literal as ISO/IEC 9075-2 (SQL/Foundation) defines it.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-9075-2", branch: "main")`
- `.product(name: "ISO 9075-2", package: "iso-9075-2")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 9075-2` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_9075_2

- `ISO.9075.2` (enum)
- `ISO.9075.2.Dialect` (protocol)
- `ISO.9075.2.Fragment` (struct)
- `ISO.9075.2.Fragment.Segment` (enum)
- `ISO.9075.2.Fragment.StringInterpolation` (struct)
- `ISO.9075.2.Identifier` (struct)
- `ISO.9075.2.Keyword` (enum)
- `ISO.9075.2.Literal` (enum)
- `ISO.9075.2.Rendering` (struct)
- `ISO.9075.2.Value` (enum)
- `ISO.9075.2.Value.Failure` (struct)
- `ISO.9075.2.Value.Kind` (enum)
