#!/usr/bin/env node
'use strict';
// Installs, lists or removes the sdp-* skills. No dependencies.
const fs = require('fs');
const os = require('os');
const path = require('path');

const HELP = `Usage: sdp-skills <command> <where> [--force]

Commands
  install      Add the skills
  update       Replace installed skills with this version
  uninstall    Remove the skills
  list         Show which skills are installed

Where
  --user             For you, in every project
  --project [path]   For one project (default: current folder)

Options
  --force      Let install replace existing sdp-* skills
  --version    Show the version
  --help       Show this help`;

function fail(message) {
  console.error(message);
  process.exit(1);
}

const args = process.argv.slice(2);
if (args.length === 0 || args.includes('--help') || args.includes('-h')) {
  console.log(HELP);
  process.exit(0);
}
if (args.includes('--version') || args.includes('-v')) {
  console.log(require('../package.json').version);
  process.exit(0);
}

const command = args.shift();
if (!['install', 'update', 'uninstall', 'list'].includes(command)) {
  fail(`Unknown command: ${command}\n\n${HELP}`);
}

let user = false;
let project = null;
let force = command === 'update';
while (args.length > 0) {
  const arg = args.shift();
  if (arg === '--user') user = true;
  else if (arg === '--project') {
    project = args.length > 0 && !args[0].startsWith('--') ? args.shift() : '.';
  } else if (arg === '--force') force = true;
  else fail(`Unknown option: ${arg}\n\n${HELP}`);
}
if (user === (project !== null)) {
  fail(`Choose either --user or --project.\n\n${HELP}`);
}

const root = user ? os.homedir() : path.resolve(project);
if (!fs.existsSync(root) || !fs.statSync(root).isDirectory()) {
  fail(`Project folder not found: ${root}`);
}
const target = path.join(root, '.claude', 'skills');
const source = path.join(__dirname, '..', 'skills');
const names = fs.readdirSync(source).filter((name) => name.startsWith('sdp-'));
const installed = names.filter((name) => fs.existsSync(path.join(target, name)));

if (command === 'list') {
  for (const name of names) {
    console.log(`${installed.includes(name) ? 'installed    ' : 'not installed'}  ${name}`);
  }
  console.log(`Location: ${target}`);
} else if (command === 'uninstall') {
  for (const name of installed) {
    fs.rmSync(path.join(target, name), { recursive: true, force: true });
    console.log(`Removed ${name}`);
  }
  console.log(installed.length > 0 ? `Done: ${target}` : `Nothing to remove in ${target}`);
} else {
  if (installed.length > 0 && !force) {
    fail(`Already installed in ${target}. Nothing was changed.\nUse "update" to replace the sdp-* skills.`);
  }
  fs.mkdirSync(target, { recursive: true });
  for (const name of names) {
    const destination = path.join(target, name);
    fs.rmSync(destination, { recursive: true, force: true });
    fs.cpSync(path.join(source, name), destination, { recursive: true });
    console.log(`Installed ${name}`);
  }
  console.log(`Done: ${target}`);
}
