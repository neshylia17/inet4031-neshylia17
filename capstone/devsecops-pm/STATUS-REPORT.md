# Status Report for Dana Okafor

**Overall: on track.** Every change now goes through four extra automatic safety checks, and we can undo a bad release in about a minute and a half.

## Done since the last report
- Added four automatic checks that look over every change before it goes live. We tested them with deliberately bad changes, and they stopped most of them.
- Made two numbered releases, 1.0.0 and 1.1.0, so we can say exactly which version is running and what changed between them.
- Practiced going back from 1.1.0 to 1.0.0. It took about a minute and a half, well under our five-minute goal.
- Fixed one real security gap: the app no longer runs with administrator-level access inside its container.

## Next
- Decide which of the new checks should become mandatory once they have proven reliable.
- Rebuild everything on a fresh computer from the written instructions, to prove nothing lives in only one place.
- Finish the architecture diagram and the setup instructions.

## Biggest risks, in plain words
1. A new mandatory check could stop everyone from saving changes. We reduce this by trying each check as advisory first.
2. Scope could grow and push work past the business review. We have fixed dates and a freeze on new features.
3. A bad release could be hard to undo. We have practiced it and kept every old version.

## What I need from you
Nothing right now. Please tell me if the review date moves.

## Next milestone
Reversible releases and the stakeholder pack, by January 4.
