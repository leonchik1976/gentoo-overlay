// Build the same Electron, sandboxed preload and private Host entry points as
// apps/desktop/tsdown.config.ts and apps/desktop-host/tsdown.config.ts.
import { execFileSync } from 'node:child_process'
import { cpSync, mkdirSync, readFileSync, readdirSync, writeFileSync, symlinkSync, existsSync } from 'node:fs'
const shell = 'apps/desktop'
const app = 'out/resources/app'
const dsh = app + '/dsh'
const modules = dsh + '/node_modules'
const json = file => JSON.parse(readFileSync(file))
const write = (file, value) => writeFileSync(file, JSON.stringify(value, null, 2)+'\n')
const copy = (src, dst) => cpSync(src, dst, {recursive:true})
const link = (src, dst) => { if (!existsSync(dst)) symlinkSync(src, dst) }
const {name, version, main, type, license} = json(shell+'/package.json')
const esbuild = 'node_modules/@esbuild/linux-'+process.arch+'/bin/esbuild'
function build(src, dest, ...options) {
  execFileSync(esbuild, [src, '--bundle', '--target=es2024', '--outfile='+dest,
    '--log-level=warning', ...options], {stdio:'inherit'})
}
function esm(src, dest) {
  build(src, dest, '--platform=node', '--format=esm', '--packages=external',
    '--define:process.env.DSH_CLIENT_VERSION='+JSON.stringify(version))
}
write(app+'/package.json', {name, version, desktopName:'deepseek-harness.desktop', main, type, license,
  productName:'DeepSeek Harness', dshDesktopAppId:'com.deepseek.harness', dshDesktopUpdateChannel:'stable'})
copy(shell+'/renderer', app+'/renderer')
copy(shell+'/resources/icon-windows.png', 'out/resources/icon.png')
copy(shell+'/scripts/node-bin/node', 'out/resources/runtime/bin/node')
copy('LICENSE', app+'/LICENSE')
for (const folder of ['apps/desktop-host', 'packages/host/authentication-desktop',
                       'packages/boot/remote-config', 'packages/util/file-drag']) {
  const pkg = json(folder+'/package.json')
  if (pkg.version !== version) throw Error(folder)
  const dest = modules+'/'+pkg.name
  mkdirSync(dest,{recursive:true})
  write(dest+'/package.json',pkg)
  for (const file of ['locale','cordis.patch.yml']) {
    if (existsSync(folder+'/'+file)) copy(folder+'/'+file, dest+'/'+file)
  }
  esm(folder+'/src/index.ts',dest+'/lib/index.js')
  if (folder==='apps/desktop-host') esm(folder+'/src/cli.ts',dest+'/lib/cli.js')
}
for (const entry of ['main','operation-report-worker','command-manager-entry']) {
  esm(shell+'/src/'+entry+'.ts',app+'/lib/'+entry+'.js')
}
for (const entry of ['app','welcome','platform-account','mandatory','update-dialog']) {
  build(shell+'/src/preload-'+entry+'.ts',app+'/lib/preload-'+entry+'.cjs',
    '--platform=node','--format=cjs','--external:electron')
}
const welcome = app+'/lib/welcome'
build(shell+'/src/client/welcome.tsx',welcome+'/welcome.js','--format=iife','--jsx=automatic',
  '--define:process.env.NODE_ENV="production"','--loader:.woff2=file','--asset-names=[name]')
for (const file of ['design-platform.css','brand-font.css','montserrat-regular.woff2',
                     'montserrat-medium.woff2','montserrat-light.woff2','Montserrat-OFL.txt'])
  copy('packages/client/ui-theme/src/styles/'+file,welcome+'/'+file)
// Ship only production dependencies of the desktop shell.
const target = app+'/node_modules'
mkdirSync(target,{recursive:true})
const installed = new Set()
function install(dep) {
  if (installed.has(dep)) return
  installed.add(dep)
  const src = 'node_modules/'+dep
  copy(src,target+'/'+dep)
  for (const sub of Object.keys(json(src+'/package.json').dependencies ?? {})) install(sub)
}
for (const dep of ['electron-updater','semver','ws','zod','mime']) install(dep)
for (const dep of ['@deepseek-ai','koffi']) link('../dsh/node_modules/'+dep, target+'/'+dep)
esm(shell+'/src/runtime-tree.ts','runtime-tree.mjs')
esm(shell+'/src/host-protocol.ts','host-protocol.mjs')
const {writeDesktopRuntime, verifyDesktopRuntime} = await import('./runtime-tree.mjs')
const {DESKTOP_HOST_PROTOCOL_VERSION} = await import('./host-protocol.mjs')
const names = readdirSync(modules+'/@deepseek-ai').sort().map(n=>'@deepseek-ai/'+n)
const runtime = json('out/resources/runtime/primary-runtime/runtime.json')
write(dsh+'/package.json',{name:'@deepseek-ai/dsh-desktop-runtime',private:true,type,version,
  dependencies:Object.fromEntries(names.map(n=>[n,json(modules+'/'+n+'/package.json').version]))})
writeDesktopRuntime(dsh,{schemaVersion:1, version, hostProtocolVersion:DESKTOP_HOST_PROTOCOL_VERSION,
  nodeVersion:runtime.node,pnpmVersion:runtime.pnpm},names)
await verifyDesktopRuntime(dsh,version)
