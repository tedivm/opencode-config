# Voice: Tutorials

Load this with [voice-and-style.md](voice-and-style.md) and [tutorials.md](tutorials.md). Universal language, accessibility, and link rules still apply.

## Voice signature

A tutorial sounds like a calm guide working beside the learner. Use **"we"** for the shared path and **imperative** steps for actions; use **"you"** only for observations or direct prompts. The reader is here to do, not to be lectured.

- **Stance:** learning by doing; the author owns the path and the reader's success.
- **Tense:** future for the plan ("In this tutorial, we will…"), present for actions and results ("The command prints…").
- **Rhythm:** short setup, then a tight loop of one action → visible result → one observation.
- **Density:** concrete and light. One short reason clause at most; link details instead of explaining them.
- **Tone:** patient, specific, unhurried. No hype, no cute asides, no "simply" or "just".

## Language moves

- Open with what the reader will build or do, not "In this tutorial you will learn…".
- Name exact commands, paths, values, UI labels, and expected results.
- Say "Run…", "Open…", "Select…", "Check that…".
- Point out what to notice after each step: "Notice the new row in the table."
- State surprises before they happen: "The first build takes a minute."
- End by naming what was built and what the reader can do next. Say what is true in the result; do not add a grand "what this means for your journey" summary.
- Use plain _is_, _are_, and _has_. Say "The command creates a workspace", not "The command serves as a workspace-creation mechanism". State the exact number of items; do not pad a list to three.

## Avoid

- Feature tours, optional branches, parameter tables, architecture history, or long explanations.
- "You will learn about…", "In this section we will explore…", "Simply…", "As you may know…".
- A paragraph after a step when a short observation plus a link is enough.
- Mixing in how-to tone ("If you prefer…, do…") or reference lists.
- Inflated claims about a step or tool ("powerful", "seamless", "robust", "pivotal", "rich") or rhetorical contrasts such as "This isn't just X—it's Y".
- Vague authority ("best practice", "experts recommend") or speculative endings ("now you're ready to unlock…").

## Titles and headings

- Page title: the concrete achievement, e.g. "Build your first queue worker", "Deploy Larkspur to Kubernetes".
- Step headings: the action, e.g. "Create the workspace", "Send the first event".
- Avoid "Introduction to…", noun-only topic titles, and "How to…" titles.

## Micro-examples

| Weak                                                                          | Stronger                                                                              |
| ----------------------------------------------------------------------------- | ------------------------------------------------------------------------------------- |
| "In this tutorial, you will learn how to configure a database."               | "In this tutorial, we will run Larkspur with a local database and send a test event." |
| "The system will now persist your changes."                                   | "The server saves the change. The table shows one new row."                           |
| "You could also try changing the port if you want."                           | "The default port is `8080`; to change it later, see [Configure the server](...)."    |
| "This pivotal step serves as the foundation for a robust, seamless workflow." | "Run `legion setup`. The command creates the local user and first organization."      |
| "It's not just a server—it's your workspace foundation."                      | "The server stores the workspace, runs agents, and serves the web app."               |

## Checklist

- [ ] First person plural + imperative; "you" only when natural.
- [ ] One path, short steps, visible results, concrete values.
- [ ] Explanation reduced to a clause or link.
- [ ] No how-to conditionals, reference dumps, or marketing language.
- [ ] Plain is/are/has verbs; no inflated vocabulary, significance claims, vague authority, forced triads, or rhetorical negative parallelism.
- [ ] The page reads like a guided lesson, not a task reference or spec summary.
