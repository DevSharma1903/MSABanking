import { spawnSync } from 'node:child_process';
import { readFile, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const frontendDirectory = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const angularConfigPath = path.join(frontendDirectory, 'angular.json');
const angularConfigOriginal = await readFile(angularConfigPath);
const angularConfig = JSON.parse(angularConfigOriginal.toString('utf8'));
const productionBuild = angularConfig.projects?.frontend?.architect?.build?.configurations?.production;

if (!productionBuild) {
  throw new Error('The frontend production build configuration is missing.');
}

productionBuild.define ??= {};
productionBuild.define.API_BASE_URL = JSON.stringify(process.env.API_BASE_URL ?? '');
productionBuild.define.EMAIL_VERIFICATION_BYPASS = process.env.EMAIL_VERIFICATION_BYPASS === 'true' ? 'true' : 'false';

try {
  await writeFile(angularConfigPath, `${JSON.stringify(angularConfig, null, 2)}\n`);

  const angularCliPath = path.join(frontendDirectory, 'node_modules', '@angular', 'cli', 'bin', 'ng.js');
  const result = spawnSync(process.execPath, [angularCliPath, 'build', ...process.argv.slice(2)], {
    cwd: frontendDirectory,
    env: process.env,
    stdio: 'inherit',
  });

  if (result.error) {
    throw result.error;
  }

  process.exitCode = result.status ?? 1;
} finally {
  await writeFile(angularConfigPath, angularConfigOriginal);
}
