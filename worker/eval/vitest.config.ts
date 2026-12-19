import { defineConfig } from "vitest/config";

// The model comparison runs in Node, not workerd: it calls the providers'
// real APIs and writes its report to eval/results/ (eval/README.md).
export default defineConfig({
  test: { include: ["eval/**/*.eval.ts"], environment: "node", silent: false },
});
