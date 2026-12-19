# AI evals

Measures how well a model does an AI task before the Worker is switched to it. Each eval calls the real providers through `src/ai/`, using the production prompt and parser, so a run costs money. The tests never run an eval.

## Journal review

`journal-cases.json` holds 34 short diary entries at A2–C1 levels, written for this eval. Each has the mistakes a Vietnamese learner typically makes (tense, agreement, articles, prepositions, word form, spelling, transfer from Vietnamese) and their accepted fixes. Six entries have no mistakes, to catch over-correction. Mistakes marked `optional` are debatable style: listing them counts neither way.

The public GEC benchmarks (BEA-2019 W&I+LOCNESS, JFLEG, CoNLL-2014/NUCLE) allow only non-commercial use, so they are not used here.

```sh
export ANTHROPIC_API_KEY=…                 # or the SDK's own credentials
export CLOUDFLARE_ACCOUNT_ID=… CLOUDFLARE_API_TOKEN=…   # optional: adds Llama 3.3 70B on Workers AI
export OPENAI_API_KEY=… OPENAI_MODEL=…    # optional: adds an OpenAI model
npm run eval:journal
EVAL_CONFIGS="anthropic:claude-haiku-5-5:low,workers-ai:@cf/meta/llama-3.3-70b-instruct-fp8-fast" npm run eval:journal
```

By default it compares Claude Haiku 5.5 (`low`, `medium`), Sonnet 5.5 and Opus 5.5 (`medium`), plus Workers AI and OpenAI when their keys are set. A run of all four Claude configurations costs about $1. The table goes to the terminal; the full report, with every false flag and miss, goes to `eval/results/` (ignored by git).

How it scores (`journal-score.ts`):

- A listed mistake **finds** a known one when the words it quotes overlap it in the entry. It **fixes** it when its fix contains one of the accepted fixes as whole words, or the other way round.
- A listed mistake that overlaps no known one is a **false flag**: either an over-correction, or a real mistake the case lacks. Read them in the report and add real ones to the case file.
- **Precision** is found ÷ (found + false flags), **recall** is found ÷ known, and **F0.5** weighs precision twice as much as recall, as GEC research does: a wrong correction hurts a learner more than a missed one.
- A reply that isn't the JSON asked for counts as **failed**; production answers it with a 502.
