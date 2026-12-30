# Automated environments

Create every environment from code, not by clicking in a console.

## Rules

- **One set of modules** with parameters for each environment. Separate copies drift apart.
- **Keep environments alike:** versions, configuration, network. Size may differ. Write down known differences.
- **Change through merge requests,** with the plan output attached for review.
- **Detect drift** by running a plan on a schedule.
- **Store state remotely,** encrypted and locked. State files can contain secrets.

## Local setup

One command after cloning, for example Docker Compose with seed data. Test it on a clean machine. If a newcomer needs help, fix the script or readme.

## Temporary environments

Create per merge request, remove on merge or after a time limit. Use for end-to-end tests, product manager previews and parallel work. Tag them and set a cost limit. Use synthetic data.

## Walking skeleton

The thinnest working version that touches every major part: pipeline, infrastructure, app, database, one real integration, logging and monitoring. Deploy it early to the highest environment allowed. It proves:

- infrastructure code and permissions work
- the network reaches external systems
- the pipeline can deploy
- monitoring receives data

It is real code to build on, not a prototype to discard.

## Moving an existing environment into code

1. List what exists.
2. Import it in small groups.
3. Continue until the plan shows no changes.
4. Remove console write access, except for emergencies.

## Safety

Run a plan and show it. Point out anything that will be destroyed or replaced. Apply only with approval, and never apply to production unasked.
