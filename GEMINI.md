# Arigato Automation

Arigato Automation is a workflow app for Shopify. A workflow is a trigger, then steps: conditions, actions, waits, loops and parallel paths. The `arigato` MCP server reads and changes the workflows of one store: the store the person signed in to.

## How to work

- For a job that a skill of this extension covers, use the skill. For a build, read `build-optimized-workflows` first: it names the skills for the parts a job can have (`workflow-conflict-check`, `workflow-loops`, `workflow-custom-code`, `workflow-efficiency`), and you read one of those only when the job has that part. The other skills are: `debug-workflow-run`, `review-workflow`, `write-twig`, `schedules-and-bulk-runs`, `store-health-check`, `workflow-health-check`, `copy-and-reuse-workflows`, `variables-and-storage`.
- Read before you change. `workflows_list` says what exists, `workflows_get` gives one workflow, and `workflows_get_step` gives one step.
- Arigato uses Twig, not Liquid. Check code with `check_twig` before you give it to anyone.
- Do not guess a name or a value. The tools give them.

## What needs the person's yes

A run, a bulk run, a schedule that is turned on, changes that are published, a workflow that is deleted and a queue that is emptied each wait for the person's approval. The tool answers `needs_approval` with a link. Give the person the link, say what they will be asked, and wait. Never say such an action is done before a tool answer says so.

A run is real. There is no test run. Say which items a run is for and what its actions change before you start one.

## Secrets

Never ask for an API key, a token or a password. An integration's settings are on its page in the app: give the person the link the tool returns.
