# Arigato Automation for Gemini CLI

An extension that connects [Gemini CLI](https://geminicli.com) to [Arigato Automation](https://apps.shopify.com/mr-arigato-task-automator), the workflow app for Shopify. With it installed, you can ask Gemini to work on your store's workflows in your own words.

You need a Shopify store with Arigato Automation installed.

## Install

```
gemini extensions install https://github.com/Bonify/arigato-automation-gemini-plugin
```

Start `gemini` again after the install. Then sign in:

```
/mcp auth arigato
```

A page opens in Arigato Automation in your Shopify admin. It names the store, and you choose what Gemini can do.

## What you get

- **The connection** to the Arigato Automation server, which gives Gemini its tools. There is no key to copy: you sign in with Shopify.
- **Thirteen skills.** A skill is a set of instructions that tells Gemini how to do a job with the tools.

| Skill | What it does |
|---|---|
| `build-optimized-workflows` | Make a workflow, or add steps to one, in a way that fits the workflows you have |
| `workflow-conflict-check` | Check a new or changed workflow against your other workflows |
| `workflow-loops` | Add a loop that runs steps for each item of a list |
| `workflow-custom-code` | Decide when a part needs custom code, and use it within its limits |
| `workflow-efficiency` | Make a workflow run only when it has work to do |
| `debug-workflow-run` | Find out why a run failed, was skipped, or did not start |
| `review-workflow` | Explain a workflow and check it before you turn it on |
| `write-twig` | Write and check Twig and Custom Action code |
| `schedules-and-bulk-runs` | Run a workflow on many objects: schedules, bulk runs, filters |
| `store-health-check` | Check the whole account: usage, failures, queues, integrations |
| `workflow-health-check` | Check every workflow together: conflicts, waste, copies, steps that can only fail |
| `copy-and-reuse-workflows` | Use the Library, and export and import to copy a workflow |
| `variables-and-storage` | Work with workflow variables, global variables and the Arigato Database |

## What Gemini can do

When you sign in, you choose:

- **See your workflows.** Always included.
- **Change and run workflows.** You are asked each time before it runs a workflow, starts a bulk run, turns a schedule on, publishes changes, deletes a workflow or empties a queue.
- **Read store data.** Products, collections, store settings and stored values. Never customers or orders.

A connection works for one store: the store you are in when you sign in. To disconnect, open Arigato Automation and go to My Account, Connected apps.

## Update

```
gemini extensions update arigato-automation
```

## Files

| File | What it is |
|---|---|
| `gemini-extension.json` | The extension: its name, its version and the server address |
| `GEMINI.md` | What Gemini reads about Arigato at the start of each session |
| `skills/` | The thirteen skills. They are copies of the skills in `Bonify/arigato-automation-plugins`: change them there |
| `oauth-client.json` | What the Arigato server reads to know that the sign-in comes from this extension. Do not move or rename it: its address is the extension's client id |

## Help

- The AI Agents page in Arigato Automation lists every tool.
- Documentation: https://arigato.docs.bonify.io
- Support: support@bonify.io
