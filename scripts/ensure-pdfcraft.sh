#!/usr/bin/env bash
#
# Fetch the PdfCraft bundle when it is missing or was built from another pin.
#
# `make build` goes through the Makefile target, but `pnpm run build` and
# `pnpm run dev` are documented entry points too, and the e2e workflow calls
# them directly. Both run this first so a fresh checkout still gets the editor.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
bundle="${repo_root}/pdfcraft"
version="$(sed -n 's/^PDFCRAFT_VERSION="\([^"]*\)"/\1/p' "${repo_root}/scripts/fetch-pdfcraft.sh" | head -1)"

if [[ -f "${bundle}/index.html" ]] \
    && compgen -G "${bundle}/*_bg.wasm" > /dev/null \
    && [[ "$(cat "${bundle}/.pdfcraft-version" 2>/dev/null)" == "${version}" ]]; then
    exit 0
fi

bash "${repo_root}/scripts/fetch-pdfcraft.sh"
