# sable-registry

The package registry of [Sable](https://nemodesm.github.io/sable-lang/):
one file per package, `packages/<name>`, giving the git repository it
comes from.

```yaml
# packages/json
Source: git@github.com:nemodesm/sable-json.git
Description: JSON values: parse, build, read and print
```

## Using a package

```sh
sable add json     # writes `json: ^0.3` (its newest version) into Dependencies
```

```yaml
Dependencies:
  json: ^0.3
```

Versions are the package repository's `vX.Y.Z` tags; the lock file records
the exact commit. `SABLE_REGISTRY` points `sable` at another registry.

## Adding a package

Open a pull request adding `packages/<name>`:

- `<name>` is the package project's `Name:` (what users `import`);
- `Source:` is a git URL (`https://...`, `git@...`); its tags must agree
  with the project's `Version:`;
- `Description:` is optional, one line.

`./check.sh` checks the entries (CI runs it).
