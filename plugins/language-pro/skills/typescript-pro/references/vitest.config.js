import { defineConfig } from 'vitest/config';

export default defineConfig({
  test: {
    include: ['src/**/*.{test,spec}.{ts,tsx,mts,cts}'],
    coverage: {
      provider: 'v8',
      include: ['src/**/*.{ts,tsx,mts,cts}'],
      exclude: ['src/**/*.d.ts', 'src/**/*.{test,spec}.{ts,tsx,mts,cts}'],
      thresholds: { lines: 70, functions: 70, branches: 70, statements: 70 },
    },
  },
});
