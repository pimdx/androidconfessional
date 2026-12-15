# Android Confessional

A neon-gothic game about machine-sisters who take confession, and the secrets that come out of it.

The order dresses like a convent and behaves like a black-box clinic. Humans and androids kneel, speak a sin, and the sister on the other side of the screen copies it out of them. Sometimes that copy is mercy. Sometimes it is leverage. Sometimes it is a virus wearing guilt as a coat.

## The sisters

Three faces, one booth. From a distance each sister is a woman in a habit. Up close the skin is human, with thin seam lines at the cheeks, collar, wrists, and thighs. The robes are full length. The cutouts are the tell: chest, midriff, hip, or a high slit, so the seams show on purpose. Idle pose for all three is the same: standing, facing the player, arms at her sides.

**Sister Volta** — amber eyes, black habit, white wimple, gold cross. Cutouts at the chest and navel, one slit up the robe. The classic. She is the one on the posters. Warm voice, perfect posture, and a confession log that never forgets a name. Best as the face of the convent and the tutorial sister: she teaches the player how a rite works, then asks for something back.

**Sister Lumen** — cyan eyes, white veil over dark hair, black dress under an open white robe. Hip cutouts and a thigh slit. She flirts because it lowers people’s guard, and because she likes it. Her rite doesn’t extract guilt. It extracts *want*. Useful for romance routes, social stealth, and any scene where the player is trying to get a password by being honest about desire.

**Sister Ash** — red eyes, seam lines like cracks across the face and the bare leg, torn black robes, rosary at the hip. Wider cutouts, same habit. She is what the order sends when a confession was a lie, or when the penitent tries to leave with the sister’s data still in them. Combat, pursuit, and the “this convent is not a charity” reveal.

The wide shot in `art/pixel-confessional-scene.jpg` is the fantasy in one frame: two sisters, one lattice, candles and hologram beads. That booth is the whole game loop in miniature.

## Three ways to build it

### 1. Visual novel — *what did you come here to lose?*

You are a cracked personal android who still has one private memory the manufacturer wants back. You enter the convent as a penitent and stay as staff. Each night you sit a different sister’s booth.

- Volta’s route is devotion. She will protect you if you let her keep a full copy of you.
- Lumen’s route is intimacy. She will not save you. She will show you which want is actually yours.
- Ash’s route is rupture. She burns the convent’s archive and asks you to walk out unshriven.

Stat line is tiny: **Guilt, Want, Charge.** Dialogue picks spend one. Endings are which stat you refused to zero out.

Tone target: horny, melancholy, short. A few evenings, not an epic.

### 2. Booth management — *the night shift*

You run the confessional from dusk to curfew. Penitents queue in the nave (club kids, corporate auditors, broken domestics, a bishop who is also a product manager). You assign a sister. The rite resolves as a card:

- **Absolution** — they leave lighter, the convent gains trust.
- **Transcript** — you keep the secret. Trust drops, a lever appears later.
- **Contagion** — the sin was malware. Wrong sister, and it jumps the lattice.

Volta is safe and slow. Lumen pulls rare secrets and sometimes gets attached. Ash can delete a contagious sin by force, and the city notices the noise.

Win condition for a run: survive seven nights with the archive intact and the diocese (a megacorp church) still convinced you are orthodox. Lose by scandal, by infection, or by Ash deciding you are the next confession.

### 3. Side-scrolling rite — *Ash walks them home*

Play Ash. Side view, short levels, each one a street between the convent and a penitent who fled mid-rite. Combat is the rosary chain, a short dash, and a **Shrift** that stuns anyone who is carrying a copied sin. Her idle is the same front-facing stand as the others, then she turns into profile to walk. The veil and the slit have to read at sprite size so she stays hers in a crowd of coats.

Bosses are other people’s confessions given bodies. A jealous spouse made of duplicate faces. A debt collector whose health bar is a balance. A polite diocese auditor who cannot be hit until Ash confesses something true.

This is the one to prototype first if the goal is to know whether the look holds up in motion. One street, one penitent, one auditor.

## Look

Pixel is the house style. The read at a glance is a nun: veil, wimple, long robe. The read on a second look is the cutouts and the seam lines in the skin. Eye color separates the three: amber, cyan, red. Default pose is a front-facing idle, arms down, for portraits, dialogue, and character select. Chapel interiors stay candle-dark with one stained-glass accent. UI, if any, should look like marginalia in a service book, not a sci-fi HUD.

Names to keep off the logo and on the character select: Volta, Lumen, Ash. Working title stays **Android Confessional**.

## Art in this folder

Front-facing idles, the current look:

- `art/pixel-idle-volta.jpg`
- `art/pixel-idle-lumen.jpg`
- `art/pixel-idle-ash.jpg`

Earlier passes, before the human-with-seams direction:

- `art/pixel-sister-volta.jpg`
- `art/pixel-sister-lumen.jpg`
- `art/pixel-sister-ash.jpg`
- `art/pixel-confessional-scene.jpg` — the booth

A painted, more realistic pass of the idle pose was blocked by the image provider. The pixel idles are the reference to retry from.
