# Observations — 907423 (2026-12-21)

- **QA entry:** Partner **portal** URLs redirect to Unqork OIDC; deep **istfundlineupopenarc** / **loadingpage** URLs on `retsupport-qax` worked without portal SSO. See `00-qa-link-matrix.md`.
- **Under 2 characters:** Typed `VF` in ticker mode — dropdown stayed empty (expected).
- **3-character ticker:** `VFI` returned VFIAX and related tickers; `VTS` returned VTSAX on fresh investment `c193c07d-…`.
- **3-character fund name:** `500` returned S&P 500–related names including Vanguard S&P 500 ETF.
- **Available funds parity:** Search `VFI` in Available funds modal listed VFIDX, VFICX, VFIAX (page 2), matching inline hits for VFIAX from `VFI`.
- **Performance:** Results appeared within ~2 seconds after the third character; subjectively same as longer queries.
- **Not tested:** Exact 2-character tickers (story notes may still need Available funds); clipboard paste into search.