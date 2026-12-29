# Storytelling ethics

Compact procedure restored from the retired standalone `storytelling-ethics-lifecycle` skill. Steward the **public story** of work — not product behavior, not a writing workshop. A story is any public narrative about *how and why* something was made: an article, talk, origin note, showcase, or README section. It may sit next to code, ethics, and decisions but must not replace them.

## 1. Decide whether a story should exist

Ask in order:

1. What public job does this narrative do (teach a process, disclose collaboration, show a test, record a refusal)?
2. Is the durable fact already an ADR, FAQ, test, or evidence record? If yes, the story links there.
3. Who is the audience (future maintainer, stranger, student, client)?
4. What must remain unpublished (private threads, unconsented names, secrets, unearned claims)?

Refuse a public story when the only motive is unearned credit, hiding model work, inflating a test into "production success", or paraphrasing code as SSOT. If the user wants a decision locked, route to the governance loop and an ADR.

Name four lines before prose: **purpose** (one sentence), **audience**, **vehicle** (what the work is vs what the story shows), and **non-claims** (what the story will not say).

## 2. Role ledger

Single vocabulary for public storytelling; do not invent synonyms in the story body.

| Role | Who acts | Public meaning | Must not be called |
|------|----------|----------------|--------------------|
| `authored` | Named human | These words are that person's own writing | "co-written by AI" unless a model also drafted |
| `drafted` | Named model | First text produced from sources and a brief | `authored` |
| `curated` | Named human | Reviewed, corrected, accepted, or refused the draft | silent; "lightly edited" that hides invention |
| `generated` | Named model or tool | A published artifact (prose, image, code, audio) produced by a generator | "stock", "original photo", `authored` |
| `transcribed` | Recorder | Existing speech or text captured without new claims | `authored` |
| `quoted` | Original speaker/writer | Their words, attributed, in context | paraphrased as the storyteller's insight |
| `refused` | Named human or gate | Asked for and not done, or withdrawn | omitted when the refusal matters |
| `unknown` | Nobody can honestly say | Gap is visible | guessed role |

Rules:

1. One artifact, one primary role. A second role is allowed only as a pair: `drafted` + `curated`.
2. Style transfer ("in the style of X") is never `authored` by X. It is `drafted` by the model, `curated` by the person who asked.
3. A locked product decision is not a model role. Record the human as the lock; the model may have drafted the ADR text.
4. `unknown` is more honest than a polite guess.
5. Update the ledger in the same change as the story.

Minimum rows: the story text itself, cover or figures, substantial quoted conversation, and code/config presented as "what we built".

Example:

| Artifact | Role | Who | Notes |
|----------|------|-----|-------|
| Article body | drafted + curated | Model drafted; named human curated | Style of the human's posts, by request |
| Cover still-life | generated | Image model | Not a photograph of a real event |
| Scaffold share | quoted | Public share | Linked, not pasted in full |
| ADR decision | authored (decision) | Named human, after argument | Story reports; ADR remains SSOT |

## 3. Creation-ethics gate

Run all of these before drafting. Fail any item → stop, ask, or omit; do not write around a failed gate.

1. **Consent to be named** — living people, teams, and clients appear only with permission or from already-public work they chose to publish.
2. **No invented biography** — do not give the human motives, feelings, or a childhood they did not state.
3. **Private threads stay private** unless the human points at a public share or asks to publish a specific excerpt.
4. **Voice** — writing "in someone's style" is allowed only when that person asked for it and the disclosure says so. It is not the same as them having written it.
5. **Others' work** — quotes and prior articles are `quoted`, with links; do not absorb them as the new story's original insight.
6. **Secrets** — no keys, private URLs, unreleased client names, or raw dumps of private chats.

## 4. Draft the story

Open with purpose and honesty, not suspense that hides authorship. Tell *how and why* in time order of decisions, not a feature tour. Prefer one concrete incident (a first real use, a refused feature, a changed ADR) over slogans. Link to behavior and decisions instead of re-implementing them in prose. Match the host form without changing the ledger. Banned tone: marketing hype ("unlock", "revolutionary", "ultimate", "supercharge"); follow the host's brand rules.

The art is restraint: enough scene to be human, not enough invention to become false.

## 5. Application-ethics gate

After a draft exists, ask what the story will *do* in the world:

1. **Use** — teaching, disclosure, and process-sharing are in scope; growth hacking, unearned authority, and "we are the future of X" are not.
2. **Test vs product** — if the work is a test, showcase, or dogfood, say so in the first screen.
3. **Credit** — human curation is credit; model draft is credit; neither may steal the other's.
4. **Decisions** — publishing ethics and ADRs is good; publishing them as universally proven law is not.
5. **Audience harm** — do not expose a person, community, or client to risk for a better anecdote.
6. **Host rules** — follow the publication platform's disclosure norms *and* this ledger; the stricter rule wins.

## 6. Disclosure block

Put this at the start (preferred) or end of every public story. Fill every field or delete it with a reason.

```markdown
## Disclosure

- **What this is:** {story of how/why the work was made — not product SSOT}
- **Drafted by:** {model or "not drafted by a model"}
- **Curated by:** {named human, or "not yet curated"}
- **Authored by:** {named human for sections they wrote themselves, or "none"}
- **Generated artifacts:** {images, audio, diagrams — or "none"}
- **Sources:** {public conversations, ADRs, articles, interviews — links}
- **Style:** {e.g. "drafted in the style of X's articles, by X's request"}
- **Not a claim:** {one sentence the story refuses}
```

Placement: before the narrative when the story will be read as a personal essay; after only when the host forbids a preamble, with one sentence at the top: "Authorship and generation notes are at the end." On DEV/blogs keep the block in the body (`canonical_url` does not replace it). In talks say the drafted/curated line aloud in the first minute; in READMEs use one sentence plus a link to the full story and disclosure; in video/image, machine provenance credentials are additional, never a substitute for a readable sentence. If any role changes, update the ledger and block in the same commit or publish.

## 7. Placement and maintenance

| Place | Allowed |
|-------|---------|
| `docs/articles/`, talks, DEV, showcase | Yes — mark as story, not SSOT |
| README / AGENTS map | One link, not the full narrative |
| ADR / FAQ | Only a pointer: "the public story is X" |
| Product behavior docs | No — those stay why/how/code |

Do not copy the article into an FAQ; add a short pointer when the host repo needs one. Stories are operational knowledge and rot. On any later pass (new fact, new publish, new language): walk the claims (every factual sentence stays true or becomes dated historical), walk the ledger (roles change when a human rewrites a section or a new image is generated), keep it from becoming a spec or diary, re-run both ethics gates when audience or use changes, and archive or unpublish when no longer honestly tellable.

## Anti-patterns

| Anti-pattern | Correction |
|--------------|------------|
| "I wrote this" when a model drafted it | `drafted` + `curated` |
| "The AI decided we refuse tenants" | Human lock; model executed |
| Story as second spec | Link ADR/FAQ/code |
| Private chat pasted as "transparency" | Consent + public share only |
| Style imitation presented as authorship | Disclose style + curator |
| Test project told as production triumph | Name the test in paragraph one |
| Hype words to carry a weak process | Cut the words; keep the incident |
| Disclosure once, then silent edits | Ledger and block update together |
