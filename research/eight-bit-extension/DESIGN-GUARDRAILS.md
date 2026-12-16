# Cryptographic design guardrails

**Luis Noguera.** I wrote this note to make clear what the test cases in this repository can verify and what they cannot. **The research tables are not for production encryption. Do not substitute them into AES or advertise a modified cipher as AES.** This note does not report a vulnerability in AES, a vendor library, or a deployed service.

## The concrete warning

| Object | Size | Differential uniformity | Vectorial nonlinearity | What was established |
|---|---:|---:|---:|---|
| [Research witness \(H\)](../../solutions/ours/CAR-13.6.19/README.md) | 6→4 | 6 | Not needed for the claim | Existence at the Nyberg bound for this size. The map is not balanced; output 11 never occurs. |
| [Constrained extension \(P\)](README.md) | 8→8 | 6 | 98 | A permutation with a prescribed four-bit projection on 64 inputs. |
| [AES SubBytes](https://doi.org/10.6028/NIST.FIPS.197-upd1) | 8→8 | 4 | 112 | The byte substitution fixed by FIPS 197, not a configurable table. |

The worst single-box differential probabilities are \(6/256\) for \(P\) and \(4/256\) for AES SubBytes on uniform byte inputs with fixed, nonzero input difference. These are **not** attack success probabilities against a complete cipher. For the 6→4 witness the denominator is 64, not 256. Differential uniformity, balance, and vectorial nonlinearity check different properties. A finite certificate for any of them says nothing by itself about the rounds, key schedule, mode, library behavior, or deployment.

## Rules for production

1. **Keep the primitive and algorithm identifier fixed.** AES is the algorithm in FIPS 197, including SubBytes. A substituted S-box, even a bijection of the correct size, defines a different algorithm. Do not ship custom tables, configurable S-boxes, or a fallback that silently selects an experimental primitive. Use a maintained, vetted cryptographic library through its high-level interface rather than implementing a cipher locally. See [FIPS 197](https://doi.org/10.6028/NIST.FIPS.197-upd1) and [OWASP's cryptographic storage guidance](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html).
2. **Make conformance a release gate.** Test the standard algorithm and the supported production paths with published known-answer vectors, with a fixed version and explicit algorithm and mode. Include key sizes and supported implementation paths in coverage. A conformance test checks expected outputs; it does not establish security on its own. Separate experimental fixtures from the release and do not export them as production providers. See [NIST's AES validation notes](https://csrc.nist.gov/Projects/Cryptographic-Algorithm-Validation-Program/Validation-Notes).
3. **Measure the property you actually need.** In a research design, separately report dimensions, output counts, invertibility when required, differential bounds, vectorial nonlinearity, and the exact imposed restrictions. Evaluate each new size and composition afresh. Do not infer whole-cipher security, implementation safety, or suitability for a protocol from any single number or from finite conformance checks.
4. **Use the right interface and manage the key lifecycle.** For application message encryption that needs confidentiality and integrity, prefer a vetted authenticated-encryption interface. Let the library manage nonces where possible, respect its per-key limits, do not reuse AES-GCM nonces under the same key, and never accept plaintext after failed authentication. A sound substitution box does not prevent a mode or API misuse. See [RFC 5116](https://datatracker.ietf.org/doc/html/rfc5116#section-5.1.1) and [Tink's AEAD guidance](https://developers.google.com/tink/aead).
5. **Treat observations and findings differently.** An unusual spectrum, a lower score, or a deliberately constrained research table is an observation. A reportable security finding requires a specific affected component and version, a real violated security property, and appropriate evidence gathered within the vendor's rules. Keep any real finding in the designated private disclosure channel. Do not file this repository's research tables as a vulnerability in products for which no impact has been established.

## Two algebraic checks that prevent common mistakes

**Re-encoding is not an improvement.** If \(G(x)=B(F(Ax+a))+b\) with \(A,B\) invertible binary linear maps, then
\[
\mathrm{DDT}_{G}(u,v)=\mathrm{DDT}_{F}(Au,B^{-1}v).
\]
The change of variables \(y=Ax+a\) is bijective, and the output translation cancels. This relabels the differential table; it does not improve the maximum. In particular, the two eight-bit tables in this note cannot be made the same just by invertible affine input and output relabeling, since their maxima are different.

**Adding independent coordinates does not preserve the bound.** For \(Q(x,t)=(H(x),J(t))\) with \(t\in\mathbb F_2^k\), take a nonzero input difference of the form \((a,0)\). For any output difference \((b,0)\) the number of solutions is exactly
\[
\mathrm{DDT}_{Q}((a,0),(b,0))=2^k\,\mathrm{DDT}_{H}(a,b).
\]
Indeed the second difference is always zero, and all \(2^k\) values of \(t\) are allowed. The actual extension in this repository avoids independent padding by choosing a jointly constrained permutation. It does not prove a general scaling rule.

## Release decision: when to reject a build

1. **An experimental table is wired into a release or an AES code path.** Block the release and restore the vetted, standard implementation. An independently confirmed substitution means the path is not implementing AES as specified. You do not need a demonstrated attack to reject that build. In this repository, keep both research tables confined to experiments.
2. **The suspected substitution is in a deployed build.** First establish the component, exact version, and whether the altered path is actually used on protected data. Preserve build and dependency evidence, contain the affected deployment, and let the incident-response team decide whether remediation also requires key rotation or re-encryption. A source listing, a vendor's generic algorithm name, or a component benchmark is not enough to establish exposure. Nothing in this repository establishes a substitution in a deployed product.
3. **The concern is a deliberately altered build.** Verify signatures and build provenance against the expected source revision, builder, dependencies, and released artifact. Where available, use independently reviewed source and reproducible builds or independently verified build attestations. Run conformance tests on the shipping artifact and on its supported paths. Signatures establish origin and integrity relative to the signing trust chain, and tests establish agreement on the checked cases; neither establishes by itself that the release is secure. See [CISA's software supply-chain guidance for suppliers](https://www.cisa.gov/sites/default/files/2024-08/SECURING_THE_SOFTWARE_SUPPLY_CHAIN_SUPPLIERS_508.pdf) and [NIST's validation notes](https://csrc.nist.gov/projects/cryptographic-algorithm-validation-program/cavp-testing-block-cipher-modes).

### Reproducible comparison, not a cryptanalytic finding

[The comparison script](compare-public-tables.js) reconstructs the public AES substitution from FIPS 197 and reads only the published research table. It does not run a cipher, query a service, or work with any key.

| Check on public byte mappings | AES SubBytes | Research permutation \(P\) |
|---|---:|---:|
| Maximum differential count among 65,280 entries at nonzero input differences | 4 | 6 |
| Entries attaining count 4 | 255 | 4,980 |
| Entries attaining count 6 | 0 | 772 |
| Maximum agreement of a nonzero Boolean output component with an affine function over all 256 inputs | 144/256 | 158/256 |
| Vectorial nonlinearity | 112 | 98 |

These agreement counts follow from \((256+\max |W|)/2\): the respective maximum absolute Walsh coefficients are 32 and 60. The two tables agree at just one of the 256 byte inputs. These are independently checkable differences in both **conformance** and **component metrics**. They are reasons to reject our table as a substitute for AES, but they do not show key recovery, message recovery, or tampering in any vendor's implementation. There is no basis here to recommend withdrawing standard AES.

For a local export of the logical substitution, the [AES S-box verifier](../../tools/aes-sbox-check/README.md) checks exact equality of all 256 entries. It rejects some altered tables even when their differential spectrum is unchanged.
