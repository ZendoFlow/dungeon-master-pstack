---
name: detect-magic
description: >-
  Use when the owner invokes /Detect-Magic, or before stating any cause,
  answer, number or status you haven't tested: prove it first, and only if
  you truly can't, label it with this skill's hunch format.
---
# Detect Magic

Confirm first. A hunch is the last resort, never the default.

## Steps
1. **Try to prove it now.** Before saying any cause, answer, number or status, run the test that would prove it: read the code (file and line plus commit), query the data (counts plus ids), or read the live state (run id, readback, short hash).
2. **If proven:** state it plainly and cite the proof (file and line, counts, run id, hash). No hedging.
3. **Only if you can't test it right now** (no access, data doesn't exist yet, test still running), write it in this exact form:
   `I have a hunch that <claim>. Missing proof: <the exact test or read that would settle it>. Owner and ETA: <who runs it, by when>.`
   For numbers, write UNVERIFIED next to the number. Never write 0 for an unknown.
4. **Never** offer a hunch as a cause when the proof is one read away. Go get the proof instead.
5. **Blocking:** an unproven hunch blocks irreversible or high-risk actions (delete, merge, production deploy, payment, outside send, calling something done) until it is proven or the responsible owner approves. It does not block ordinary reversible work.
6. **Close the loop:** when the proof comes in, replace the hunch with the proven statement, or retract it plainly if it was wrong.
