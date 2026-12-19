// The little of Node the eval uses; the Worker's types don't include Node's.
declare const process: { env: Record<string, string | undefined> };

declare module "node:fs" {
  export function mkdirSync(path: string, options?: { recursive?: boolean }): void;
  export function writeFileSync(path: string, data: string): void;
}
