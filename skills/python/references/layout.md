# Layout

For a Django project, follow the layout in the `django` skill instead. For a plain Python package
or service, use the src layout, so tests run against the installed package and not against files
that only happen to sit next to them.

```text
pyproject.toml              dependencies, ruff, mypy and pytest config
uv.lock
src/
  <package>/
    __init__.py
    __main__.py             entry point: parse arguments, call one function, exit with its code
    config.py               every setting, read from the environment once at startup
    <domain>/               one package per domain: types, rules and errors that belong together
      __init__.py
      models.py             dataclasses and enums of this domain
      errors.py             the domain's base exception and its subclasses
      service.py            operations on the domain
    storage/                database access, one module per domain
    clients/                code that talks to external services
tests/
  conftest.py               shared fixtures only
  <domain>/                 tests mirror the source packages
```

## Rules

- Name packages and modules after what they provide: `billing`, `amount`, `storage`. Never
  `utils`, `helpers`, `common`, `misc` or `types`.
- Keep configuration in one module and read it once at startup. No module reads `os.environ` on
  its own.
- Keep `__main__.py` and command modules small: they build what the program needs and call it.
- `__init__.py` files stay empty or list the package's public names. No logic in them, so importing
  a package never has side effects.
- Add a module when code has its own reason to change, not to reach a file count.
