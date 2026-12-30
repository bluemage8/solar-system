# 太阳系 · Three.js 演示 | Solar System · Three.js Demo

**中文** · [English](#english)

一个基于 [Three.js](https://threejs.org/) r170 的交互式太阳系演示，纯前端、无需构建、完全离线可用。

<p align="center">
  <a href="https://bluemage8.github.io/solar-system/">
    <img src="https://img.shields.io/badge/▶%20在浏览器中运行-立即体验-2ea44f?style=for-the-badge&logo=googlechrome&logoColor=white" alt="在浏览器中运行" height="52">
  </a>
</p>

<p align="center">
  <a href="https://bluemage8.github.io/solar-system/"><b>👉 点击这里在线运行（GitHub Pages）</b></a>
</p>

> **注意**：GitHub 代码页本身不能直接运行 HTML，请点击上方按钮或访问
> **https://bluemage8.github.io/solar-system/** 在浏览器中打开。

## 本地运行

所有依赖（Three.js、地球贴图）都在仓库内，无需联网。

- **双击 `index.html` 即可在浏览器中打开运行**——Three.js 与 OrbitControls 源码已内联进
  单个 HTML，绕开了浏览器对 `file://` 页面加载本地 ES 模块的同源限制，无需任何服务器
  （请连同 `textures/` 目录放在一起）
- 也可用任意静态服务器打开，例如在本目录执行 `python -m http.server` 后访问 `http://localhost:8000`
- 修改后重新生成：`powershell -ExecutionPolicy Bypass -File build-fileurl.ps1`
  （从开发版 HTML + `vendor/` 源码重建内联版；`vendor/` 保留作为构建输入）

## 特性

- **真实轨道比例**：行星轨道按真实天文单位（AU）排布，从水星 0.387 AU 到海王星 30.07 AU
- **真实历元位置**：轨道角由 J2000.0 历元平黄经 + 真实平均角速度推算，任意日期（含页面打开当天）行星/卫星都显示那天的（平）真实位置；右上角日期面板可跳转并定格
- **真实行星大小比例**：行星半径按真实半径比例渲染（木星最大、水星最小），太阳缩放至被水星轨道包住
- **主要卫星**：月球、火卫一/二、伽利略卫星（木卫一~四）、土卫五/六、天卫三、海卫一（逆行），大小按真实比例，轨道间距压缩以便特写观察
- **太阳光照**：唯一主光源来自太阳位置，行星呈向阳面明亮、背阴面渐暗的真实受光
- **日食投影（真实比例）**：影子按太阳与卫星的真实角直径计算——月球的本影扫过地表只有一条窄带，周围是渐暗的半影，与真实日食一致；月球轨道保留 5.15° 真实倾角，只有黄白交点对准太阳的「交点季」才会发生日食，其余时间即使满月也没有影子；伽利略卫星则在木星表面投下 transit 影子
- **大气辉光**：行星边缘的 Fresnel 边缘光，模拟大气散射
- **自转轴可视化**：每颗行星显示穿过两极的自转轴与极帽，倾角取自真实数据（地球 23.5°、天王星 97° 等），方向在空间中固定、不随公转变化
- **地球细节**：真实地球贴图 + 法线 + 高光 + 独立云层
- **小行星带**：真实位置（2.1~3.3 AU）的细密尘粒
- **程序化纹理**：其余行星与卫星的条纹/斑驳纹理由 Canvas 程序化生成
- **聚焦查看**：点击面板按钮把相机飞到任意行星/太阳，双击画面退出聚焦
- **中/英标签**：一键切换画面中星球名称的语言

## 交互

| 操作 | 效果 |
| --- | --- |
| 鼠标拖拽 | 旋转视角 |
| 滚轮缩放 | 拉近 / 拉远 |
| 双击画面 | 退出聚焦、回到俯视全景 |
| 左侧「聚焦行星」按钮 | 相机飞向指定目标 |
| 左侧滑块/开关 | 公转速度、行星大小、轨道线、星球名称、自转轴、卫星、日食投影 |
| 右上角日期面板 | 设定任意日期（1900–2199），行星/卫星立即显示那天的（平）真实位置并暂停公转；调高公转速度即从该日期继续流动，日期实时显示 |
| 行星大小滑块 | 9 个档位：1×（= **1:1 真实比例**）、100× … 800×，默认 300×（≈真实比例放大 300 倍） |
| 公转速度滑块 | 时间流速以**地球日/秒**计（默认 1 秒 = 3 地球日），行星与卫星公转均按真实周期等比换算 |
| 名称语言 中文/EN | 切换画面星球标签语言 |

## 技术说明

- 单 HTML 文件，Three.js（r170）与地球贴图均已本地化到 `vendor/` 和 `textures/`，完全离线可用，无外部请求
- 相机由 `OrbitControls` 控制；聚焦时用自定义插值平滑飞行
- 行星层级：`orbit`（仅位置）→ `tiltGroup`（固定倾角）→ `mesh`（自转），保证自转轴方向不受公转影响
- 卫星挂在各行星的 `tiltGroup` 下：随行星公转、共享轴倾角，聚焦飞行自动跟随；作为轨道旋转组的子物体天然潮汐锁定
- 远景中加入「最小可见尺寸」，避免真实比例下内行星小到不可见（大小滑杆低于 300× 档时自动取消该放大，方便观察真实比例）
- 日食影子不用 shadow map（卫星在全场景深度图下只有亚像素，无法分辨），而是在行星材质的片元着色器里做解析遮挡：从表面点向太阳看，比较卫星在日面上的投影圆与太阳圆盘的交叠面积比例，得到本影（全遮）与半影（部分遮）——地球上的本影宽度约 0.5°（≈270 km），与真实日食同量级；遮挡几何使用卫星真实轨道半径（`orbitKm`），与画面上压缩的展示轨道解耦

## 许可

示例代码可自由使用。Three.js 遵循 [MIT License](https://github.com/mrdoob/three.js/blob/dev/LICENSE)。

---

<a id="english"></a>

# English

An interactive solar system demo built with [Three.js](https://threejs.org/) r170. Pure front-end, no build step, fully offline.

<p align="center">
  <a href="https://bluemage8.github.io/solar-system/">
    <img src="https://img.shields.io/badge/▶%20Run%20in%20Browser-Try%20it-2ea44f?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Run in browser" height="52">
  </a>
</p>

<p align="center">
  <a href="https://bluemage8.github.io/solar-system/"><b>👉 Run online (GitHub Pages)</b></a>
</p>

> **Note**: the GitHub code page itself cannot render HTML directly — click the button above or visit
> **https://bluemage8.github.io/solar-system/** to open it in a browser.

## Running Locally

All dependencies (Three.js, Earth textures) are included in the repository. No network required.

- **Just double-click `index.html`** — Three.js and OrbitControls are inlined into the single
  HTML file, working around browsers' same-origin block on loading local ES modules from
  `file://` pages; no server needed (keep the `textures/` folder next to it)
- Any static server also works, e.g. run `python -m http.server` here and open `http://localhost:8000`
- To rebuild after changes: `powershell -ExecutionPolicy Bypass -File build-fileurl.ps1`
  (regenerates the inlined file from the dev HTML + `vendor/` sources; `vendor/` is kept as build input)

## Features

- **True orbital scale**: planets are placed at real astronomical units (AU), from Mercury at 0.387 AU to Neptune at 30.07 AU
- **True epoch positions**: orbital angles derive from J2000.0 mean longitudes plus real mean motions, so on any date (including the day you open the page) planets and moons show their true (mean) positions for that day; the top-right date panel jumps to and freezes any date
- **True relative planet sizes**: planet radii follow real proportions (Jupiter largest, Mercury smallest); the Sun is scaled down to fit inside Mercury's orbit
- **Major moons**: Moon, Phobos/Deimos, the Galilean moons (Io–Callisto), Rhea/Titan, Titania and Triton (retrograde) — real relative sizes, with compressed orbital spacing so they stay visible in close-up
- **Sunlight**: the only key light sits at the Sun, so each planet is bright on its dayside and gradually dark on its nightside
- **True-scale eclipse shadows**: shadows use the real angular diameters of the Sun and moons — the Moon's umbra sweeps only a narrow path across Earth's surface surrounded by a dimming penumbra, just like real solar eclipses; the Moon keeps its real 5.15° orbital inclination, so eclipses only happen during eclipse seasons when the orbital nodes line up with the Sun — no shadow on ordinary full moons; the Galilean moons transit across Jupiter
- **Atmosphere glow**: Fresnel rim lighting around planet edges, simulating atmospheric scattering
- **Axis visualization**: every planet shows its rotation axis and polar caps through the poles, with real tilt data (Earth 23.5°, Uranus 97°, etc.); axis directions stay fixed in space regardless of revolution
- **Earth details**: real Earth texture + normal + specular maps + an independent cloud layer
- **Asteroid belt**: fine dust at the real location (2.1–3.3 AU)
- **Procedural textures**: banding/mottling for the other planets and all moons generated procedurally with Canvas
- **Focus flight**: click a panel button to fly the camera to any planet or the Sun; double-click the scene to exit focus
- **zh/EN labels**: one click switches the language of all name labels on screen

## Controls

| Input | Action |
| --- | --- |
| Drag | Rotate the view |
| Scroll wheel | Zoom in / out |
| Double-click | Exit focus, return to the top-down overview |
| "Focus" buttons (left panel) | Fly the camera to the selected target |
| Sliders / toggles (left panel) | Orbital speed, planet size, orbit lines, name labels, rotation axes, moons, eclipse shadows |
| Planet size slider | 9 steps: 1× (= **1:1 true scale**), 100× … 800×; default 300× |
| Orbital speed slider | Time flow in **Earth days per second** (default 1 s = 3 days); all planet and moon revolutions scale at their real periods |
| Date panel (top right) | Set any date (1900–2199); planets and moons immediately show their true (mean) positions for that day and orbits pause; raise the orbital speed to resume time flow from that date, with the current date shown live |
| Label language 中文/EN | Switch the label language on screen |

## Technical Notes

- A single HTML file; Three.js (r170) and Earth textures are vendored into `vendor/` and `textures/` — fully offline, zero external requests
- Camera is driven by `OrbitControls`; focusing uses a custom interpolation for a smooth flight
- Planet hierarchy: `orbit` (position only) → `tiltGroup` (fixed axial tilt) → `mesh` (rotation), so spin-axis direction is never affected by revolution
- Moons hang under each planet's `tiltGroup`: they revolve with the planet, share its axial tilt, and are automatically followed by the focus flight; being children of a rotating orbit group makes them tidally locked by construction
- A "minimum visible size" pass prevents inner planets from shrinking to invisible at real scale in the wide view (automatically disabled below the 300× step, so true scale can be observed)
- Eclipse shadows avoid shadow maps (a moon is sub-pixel in a scene-wide depth map); instead the planet material's fragment shader looks from each surface point toward the Sun and compares the moon's projected disc against the solar disc — the circle–circle overlap area yields umbra (full cover) and penumbra (partial cover), giving an Earth umbra ≈0.5° (~270 km) wide, the same order as real eclipses. The occlusion geometry uses each moon's true orbital radius (`orbitKm`), decoupled from the compressed on-screen display orbits

## License

The sample code is free to use. Three.js is provided under the [MIT License](https://github.com/mrdoob/three.js/blob/dev/LICENSE).
