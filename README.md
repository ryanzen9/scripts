# Scripts

## Example

```bash
curl -fsSL https://raw.githubusercontent.com/ryanzen9/scripts/refs/heads/main/bootstrap/create-ts-project.sh | bash -s -- my-app
```

**curl -fsSL [rawUrl]**: This command fetches the content of the script from the specified URL. The `-f` option makes `curl` fail silently on server errors, `-s` makes it silent, and `-L` follows redirects.
**bash -s -- [project-name]**: The name of the project to be created. If not provided, it defaults to "my-app".
