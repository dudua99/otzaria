claim: 2026-12-26T21:02:04Z worker 00-A
task: 7036 fix per FIX.md + notes/in/7036.md (HTTPS trust / missing intermediate)
next: read notes, reproduce
wip: wip/fix-7036 98e751f5477f88652c6bf64178db2d1a841c98d4
instructions: FIX.md + notes/in/7036.md
done so far:
- repro (Dart fa8c1270c3 = Flutter 3.50.1): root trusted + server leaf only -> CERTIFICATE_VERIFY_FAILED unable to get local issuer certificate; + intermediate -> OK; intermediate alone -> OK (partial chain); edit PEM w/o new isolate -> still fails
- Dart Windows: snapshot of ROOT/CA/TRUST/MY at defaultContext creation, no AIA
next: write prbody/7036-fix NOT READY (maintainer decision), done
done: prbody/7036-fix 295bf1589edd5c3bc3858c5ab00f62946147e88b
