# build-fileurl.ps1 — 从开发版生成「双击即开」的 index.html
# 浏览器禁止 file:// 页面加载本地 ES 模块（CORS），部分环境还禁止 blob: 动态 import。
# 因此把 vendor/three.module.js 与 vendor/controls/OrbitControls.js 直接拼进同一个内联
# module 脚本：three 的单一 `export { ... };` 行改写为 `const THREE = { ... };` 命名空间，
# OrbitControls 的 import 行删除（名字已在同一作用域）。双击 HTML 即可运行，无需服务器；
# 经 http(s)（如 GitHub Pages）访问走同一份代码，行为一致。
# 用法：powershell -ExecutionPolicy Bypass -File build-fileurl.ps1
$ErrorActionPreference = 'Stop'
$root     = $PSScriptRoot
$devPath  = Join-Path $root 'solar-system.html'
if (-not (Test-Path $devPath)) { $devPath = 'C:\workspace\test\solar-system.html' }
$three    = Join-Path $root 'vendor\three.module.js'
$controls = Join-Path $root 'vendor\controls\OrbitControls.js'
$out      = Join-Path $root 'index.html'

$utf8NoBom = [System.Text.UTF8Encoding]::new($false)
$read = { param($p) [System.IO.File]::ReadAllText($p, [System.Text.Encoding]::UTF8) }
$html = & $read $devPath

# 1) 去掉 importmap（内联方案不需要）
$mapPat = '(?s)[ \t]*<script type="importmap">.*?</script>\s*'
if ($html -notmatch $mapPat) { throw 'importmap block not found' }
$html = [regex]::Replace($html, $mapPat, '')

# 2) 地球贴图 CDN → 本地 textures/
$texPat = "(?m)// 真实地球贴图（three\.js 官方示例资源，经 jsDelivr CDN）\r?\nconst EARTH_TEX_BASE = 'https://cdn\.jsdelivr\.net/gh/mrdoob/three\.js@r170/examples/textures/planets/';"
$texNew = "// 真实地球贴图（three.js 官方示例资源，已下载到本地 textures/ 目录）`nconst EARTH_TEX_BASE = './textures/';"
if ($html -notmatch $texPat) { throw 'EARTH_TEX_BASE lines not found' }
$html = [regex]::Replace($html, $texPat, $texNew)

# 3) 取出内联 module 脚本（开发版恰好一个）
$mStart = '<script type="module">'
$i0 = $html.IndexOf($mStart)
if ($i0 -lt 0) { throw 'module script start not found' }
$body0 = $i0 + $mStart.Length
$i1 = $html.IndexOf('</script>', $body0)
if ($i1 -lt 0) { throw 'module script end not found' }
$demo = $html.Substring($body0, $i1 - $body0)

# 4) 删除 demo 顶部的两条静态 import
$impPat = "(?m)^import \* as THREE from 'three';\r?\nimport \{ OrbitControls \} from 'three/addons/controls/OrbitControls\.js';\r?\n?"
if ($demo -notmatch $impPat) { throw 'static import lines not found' }
$demo = [regex]::Replace($demo, $impPat, '')

# 5) three：单一 export 行 → THREE 命名空间对象（内联后导出无意义，名字留在作用域）
$threeSrc = & $read $three
if (([regex]::Matches($threeSrc, '(?m)^export')).Count -ne 1) { throw 'three.module.js: expected exactly one export statement' }
$threeSrc = [regex]::Replace($threeSrc, '(?m)^export \{', 'const THREE = {')

# 6) OrbitControls：删除 import 与 export，用 IIFE 隔离作用域
#    （OrbitControls 的模块级 scratch 变量如 _ray 与 three 顶层同名，必须隔离；
#     内层作用域可正常读取外层 three 的 Controls/Ray 等名字）
$ctrlSrc = & $read $controls
$ctrlImp = "(?s)^import \{.*?\} from 'three';"
if ($ctrlSrc -notmatch $ctrlImp) { throw 'OrbitControls import block not found' }
$ctrlSrc = [regex]::Replace($ctrlSrc, $ctrlImp, '')
$ctrlExp = "(?m)^export \{ OrbitControls \};?\s*"
if ($ctrlSrc -notmatch $ctrlExp) { throw 'OrbitControls export statement not found' }
$ctrlSrc = [regex]::Replace($ctrlSrc, $ctrlExp, '')

# 7) 拼接：three + THREE 命名空间 + OrbitControls(IIFE) + demo(IIFE)
$header = @'

/* ================= three.js r170（内联） =================
   file:// 页面无法加载本地 ES 模块、部分环境禁止 blob: 动态 import，
   故将 vendor 源码直接拼入本模块；末尾 export 已改写为 const THREE 命名空间。 */
'@
$sepCtl = @'

/* ============ OrbitControls（内联；IIFE 隔离，其 _ray 等 scratch 变量与 three 顶层同名） ============ */
const { OrbitControls } = (() => {
'@
$endCtl = @'
return { OrbitControls };
})();

/* ================= 演示代码（IIFE 隔离，避免与 three 顶层名字冲突） ================= */
(() => {
'@
$endDemo = @'
})();
'@
$module = $mStart + $header + "`n" + $threeSrc.TrimEnd() + "`n" + $sepCtl + "`n" + $ctrlSrc.TrimEnd() + "`n" + $endCtl + $demo + $endDemo + '</script>'
$html = $html.Substring(0, $i0) + $module + $html.Substring($i1 + '</script>'.Length)

# 8) 写回（UTF-8 无 BOM）
[System.IO.File]::WriteAllText($out, $html, $utf8NoBom)
Write-Output ("built {0} ({1:N0} KB)" -f $out, ((Get-Item $out).Length / 1KB))
