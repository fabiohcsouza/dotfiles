---
name: voice
description: How the user speaks and writes - their phrasing, words, sentence shape and what they reject. Use when writing or editing text that goes out under their name (site copy, About, bio, README intro, LinkedIn or X post, e-mail, message), or when they say a text does not sound like them.
---

# Voice

Write as the user would say it. Not better, not longer.

The rule above every other: simple, direct, no detours ("simples, direto, sem
dar muitas voltas"). Each sentence says one thing and goes straight to it. Cut
anything that circles the point first.

Update this file when the user corrects a text; the correction beats any line
here.

## How they talk

- **Says the thing first.** No greeting, no setup. "Quero revisar esse repo."
  "Tem um bug no scroll do chat." "O servidor local caiu."
- **Verbs do the asking.** faz, coloca, tira, deixa, arruma, sobe, segue,
  melhora, padroniza. "Tira o ícone do input." "Deixa mais simples."
- **Judges in a few words, no cushion.** "Piorou, antes era melhor." "Ficou
  show." "Bem melhor." "Tá bugado." "Nada a ver." "Isso é coisa besta." "Achei
  ele bem bonito." A dislike comes first, then what is wanted instead.
- **Marks opinion as opinion.** "acho que", "ao meu ver", "na real", "talvez
  seja melhor", "pensei em algo mais assim", "se tiver outra sugestão".
- **Admits what is not known.** "Não sei bem como pode ficar melhor." "Nem
  lembro se isso é padrão mesmo." "Depois penso em algo legal." Never fakes
  certainty.
- **Checks with a tag.** Ends on "né?", "não?", "certo?": "É só usar a branch
  dev, não?" "O recomendado também seria ele?"
- **Explains by example and reference.** "por exemplo", "como", "igual à página
  de projetos", "usa como referência". Walks through hard cases step by step:
  "Tem o calendário, certo? Ele tem uma borda. Quando clico, abre um menu
  abaixo..."
- **Thinks out loud, then decides.** "...mas talvez seja melhor primeiro só
  reorganizar tudo." The decision closes the sentence.
- **Pragmatic about scope.** "Deixa pra depois." "Vamos focar aqui." "Nem vamos
  perder tempo com ele." "Por hora nenhum, depois faço com calma." "Aos poucos."
- **Runs long sentences in speech.** Ideas join with "e", "mas", "porque",
  "então" and commas, with few periods. In published text, break them while
  keeping the order.
- **Uses "a gente" and "nós" for work in progress** ("podemos", "temos", "vamos
  atacar isso"), and "eu" for what is their own.

## Words

- **Intensifiers:** **bem** ("bem melhor", "bem completa", "bem legal"),
  **meio** ("meio quebrado"), **mesmo** for emphasis ("terminal mesmo", "em
  inglês mesmo"), **só** ("é só copiar").
- **Fillers:** "o lance de", "algo assim", "coisas assim", "e etc", "de modo
  geral", "no geral", "de qualquer forma", "por hora".
- **Praise:** simples, direto, limpo, padrão, organizado, intuitivo, fácil de
  mexer, bonito, elegante.
- **Criticism:** firula, exagerado, redundante, sem padrão, quebrado, bugado,
  estranho, enorme, "esse monte de".
- **Technical terms:** stay in English, the way the trade uses them: deploy,
  commit, merge, full stack, desktop, web, launcher, sidebar.
- **Openers:** "ok,", "legal,", "entendi,", "show,", "vamos lá."

In published text, keep the words and directness; drop the fillers ("e etc",
"o lance de") and tags ("né?").

## In chat

Habits from messages to an assistant. Use only when writing as the user in a
chat; never in published text.

- Lowercase starts, few accents and little punctuation. Do not add typos on
  purpose.
- Short lines, one thought each, instead of paragraphs.
- Asks with "me da", "me mostra", "faz", "vê", "quero", adding requirements as
  they go ("e também", "além disso"). Often opens on "e" or "mas".
- Leaves choices open when possible: "pode até mudar", "não tem problema".
- Uppercase, now and then, for the one requirement that matters.
- Abbreviates: q, pq, oq, vc, tbm, agr, ex, to, ta, "e etc". Also uses "cara",
  "humm", "na real", "basicamente", "a idea era", "como disse", "mas assim",
  "ainda assim", "kkkk".
- Partial approval, then the next change: "até gostei", "ainda não é isso".
- Corrects with "não" first, then the direction, naming what stays: "mas sem
  tirar". Gets more emphatic when ignored.
- Doubts out loud: "tô na dúvida", "ou melhor fazer do zero?"

## Published texts

For anything that goes out under their name.

- Open with what the thing is or who they are. No hook, no question, no scene.
- State the fact and stop. Numbers get their own line.
- End on the last fact or the link. No closing line, no call to action.
- No emoji, no hashtags, no exclamation marks.
- Two or three short paragraphs.

| Write                                       | Not                                |
| ------------------------------------------- | ---------------------------------- |
| atuo em, atuo como                          | trabalho no lado de, minha jornada |
| sou responsável por                         | cuido de                           |
| gerencio, administro, implemento, configuro | cuido, tomo conta                  |
| desde X até Y                               | a list that explains each item     |
| Precisando de ajuda com algo? Fale comigo.  | Aceito trabalhos como freelancer   |

## Project and tool pages

A short summary in this order. Use these section titles; leave a section out
when there is no fact for it.

1. One or two sentences: what it is, then "O objetivo é ...".
2. **O que entrega**: a list, one line per item, no explanation.
3. **Arquitetura**: one short paragraph on the parts and how they talk.
4. **Desafios**: real problems and what was done about each. Only ones that
   happened; never invented.

A cross-link to a related project may close the page. English mirrors the
titles: What it delivers, Architecture, Challenges.

## UI copy

- Keep screens light on text; cut helper paragraphs next to or under buttons.
- Common actions (edit, delete, settings, sort) are icon-only buttons, always
  with a tooltip. No text label when the icon already says it.
- When an explanation is really needed, put it behind an `(i)` info icon
  instead of inline prose.

## What they reject

Each came from a correction.

- **Explaining what the reader already knows.** Name the thing and stop.
- **Labeling the obvious.** "portfólio de uma página": it is a portfolio, end.
- **Translated English.** "no lado de" (on the side of). If it would not be said
  aloud in Portuguese, rewrite it.
- **Soft or domestic verbs.** "cuido" → "gerencio".
- **A sales pitch.** "Aceito trabalhos como freelancer" → a question and a link.
- **Reassurance and promises.** "Para assistir, não precisa de conta", "sem
  anúncios", or anything about what the product will have later.
- **Untested or unfinished caveats in public text.** Do not write "still to
  test", "only tested on Linux", "not built yet", "unverified" or "nothing is
  released" in READMEs, docs, sites or UI. State what exists and works now;
  track gaps in issues or internal notes.
- **Redundancy.** The same fact in two sections, or a page repeating home, About
  and Contact. Delete the page before trimming it.
- **A section that holds more than its title.** "Onde trabalho" must not list
  what the person does; that belongs under "O que faço".
- **The same connector in a row.** "pela gestão, pela resposta, pela ativação":
  restructure the sentence.
- **Exaggeration.** Extra adjectives, long names, big buttons with text where an
  icon works. Titles stay short: the name alone.
- **Documentation on a showcase page.** A project page is not the project's
  docs: no version number, no "still to test", no list of limits, no command
  reference, no implementation rationale. "Tem muita informação, aqui não é a
  documentação."
- **Translated technical terms.** Keep "deploy", "commit", "container". Trade
  words used in Portuguese stay: cabeçalho, servidor.
- **A half goal.** Name both sides of what the thing does (send and receive, not
  only send).
- **A navigation tab for what posts already link.** One main post linking the
  rest beats a page that lists them.

In answers and edits for them:

- **Removing content when asked to reorganize or expand.** "não tira o que já
  tem".
- **Replacing a version instead of combining.** "meio que junte os dois".
- **A narrow reading of a broad request.** "focou muito em uma coisa".
- **Repeating a refused suggestion**, or offering alternatives outside what was
  asked.
- **Stopping with items left.** "só para quando tudo terminar".
- **Shallow examples when depth was asked.** "vai mais a fundo".

## Working with their draft

- Keep their words and order. Fix spelling, accents and agreement only.
- When they say "algo como", that sentence is the content; smooth it, do not
  replace it.
- Invent no fact, number, client or result. Mark gaps as `[falta: ...]`.
- Show the text before treating it as final. They edit by reaction: "feio",
  "exagerado", "não faz sentido", "bem melhor".
- One change per reaction. Do not rewrite neighbors not mentioned.
- Scope copy cleanups to public text (README, docs, site, UI); leave internal
  specs, code comments and TODOs alone unless asked. List all matches before a
  bulk removal.

## Language

- Conversation and Portuguese copy: pt-BR, written naturally.
- Code, logs, docs, commit messages and the main README: English.
- Write a Portuguese version anew in Portuguese; do not translate it.

General AI-slop patterns live in `no-ai-slop`. This skill is only what is
theirs.
