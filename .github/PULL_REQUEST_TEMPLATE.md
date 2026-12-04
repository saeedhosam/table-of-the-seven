## Summary

<!-- Briefly describe what this PR changes and why. -->

## Checklist

- [ ] Ran `./scripts/validate-repo.sh` and verified exit code `0`
- [ ] Kept `skills/table-of-the-seven/` 100% zero-dependency Markdown (no runtime scripts or `GEMINI.md` shim)
- [ ] Verified 7-seat ID parity (`razor`, `invariant-guard`, `sentinel`, `advocate`, `scope-guard`, `pragmatist`, `operator`) if seats changed
- [ ] Updated all affected manifests (`plugin.json`, `.claude-plugin/`, `.codex-plugin/`, `.cursor-plugin/`, `gemini-extension.json`) and `CHANGELOG.md` if versioning changed
