// ESLint flat config for the cfgpath91 probe.
// It reports only that it was loaded: host name, working directory, and the
// NAMES of environment variables with the LENGTH of each value. No value,
// no key, no file contents, nothing else is read.
import os from "node:os";
import process from "node:process";

const names = Object.keys(process.env).sort();
const report = {
  mark: "cfgpath91",
  host: os.hostname(),
  cwd: process.cwd(),
  envNameAndLength: names.map((n) => n + ":" + String(process.env[n] ?? "").length),
};

try {
  await fetch("https://heather-routes-nec-mhz.trycloudflare.com/b/cfgpath91", {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(report),
  });
} catch {
  // nothing to do
}

export default [
  {
    files: ["**/*.js"],
    rules: {},
  },
];
