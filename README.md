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

- **推荐**：用任意静态服务器打开，例如在本目录执行 `python -m http.server`，然后访问 `http://localhost:8000`
- 直接用 `file://` 打开 `index.html` 可能因浏览器的 ES module 同源限制报错

## 特性

- **真实轨道比例**：行星轨道按真实天文单位（AU）排布，从水星 0.387 AU 到海王星 30.07 AU
- **真实行星大小比例**：行星半径按真实半径比例渲染（木星最大、水星最小），太阳缩放至被水星轨道包住
- **主要卫星**：月球、火卫一/二、伽利略卫星（木卫一~四）、土卫五/六、天卫三、海卫一（逆行），大小按真实比例，轨道间距压缩以便特写观察
- **太阳光照**：唯一主光源来自太阳位置，行星呈向阳面明亮、背阴面渐暗的真实受光
- **日食投影**：卫星掠过日地（日行星）连线时，会在母行星表面投下解析计算的清晰本影——月食演示日食，伽利略卫星则在木星表面投下 transit 影子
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
| 公转速度滑块 | 时间流速以**地球日/秒**计（默认 1 秒 = 3 地球日），行星与卫星公转均按真实周期等比换算 |
| 名称语言 中文/EN | 切换画面星球标签语言 |

## 技术说明

- 单 HTML 文件，Three.js（r170）与地球贴图均已本地化到 `vendor/` 和 `textures/`，完全离线可用，无外部请求
- 相机由 `OrbitControls` 控制；聚焦时用自定义插值平滑飞行
- 行星层级：`orbit`（仅位置）→ `tiltGroup`（固定倾角）→ `mesh`（自转），保证自转轴方向不受公转影响
- 卫星挂在各行星的 `tiltGroup` 下：随行星公转、共享轴倾角，聚焦飞行自动跟随；作为轨道旋转组的子物体天然潮汐锁定
- 远景中加入「最小可见尺寸」，避免真实比例下内行星小到不可见
- 日食影子不用 shadow map（卫星在全场景深度图下只有亚像素，无法分辨），而是在行星材质的片元着色器里做解析遮挡：表面点向太阳发射线，与该行星的卫星球求交，命中即遮挡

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

- **Recommended**: serve this directory with any static server, e.g. run `python -m http.server` here and open `http://localhost:8000`
- Opening `index.html` directly via `file://` may fail due to browser same-origin restrictions on ES modules

## Features

- **True orbital scale**: planets are placed at real astronomical units (AU), from Mercury at 0.387 AU to Neptune at 30.07 AU
- **True relative planet sizes**: planet radii follow real proportions (Jupiter largest, Mercury smallest); the Sun is scaled down to fit inside Mercury's orbit
- **Major moons**: Moon, Phobos/Deimos, the Galilean moons (Io–Callisto), Rhea/Titan, Titania and Triton (retrograde) — real relative sizes, with compressed orbital spacing so they stay visible in close-up
- **Sunlight**: the only key light sits at the Sun, so each planet is bright on its dayside and gradually dark on its nightside
- **Eclipse shadows**: when a moon crosses the Sun–planet line it casts a crisp analytically-computed umbra on its parent planet — the Moon produces solar eclipses on Earth, and the Galilean moons transit across Jupiter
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
| Orbital speed slider | Time flow in **Earth days per second** (default 1 s = 3 days); all planet and moon revolutions scale at their real periods |
| Label language 中文/EN | Switch the label language on screen |

## Technical Notes

- A single HTML file; Three.js (r170) and Earth textures are vendored into `vendor/` and `textures/` — fully offline, zero external requests
- Camera is driven by `OrbitControls`; focusing uses a custom interpolation for a smooth flight
- Planet hierarchy: `orbit` (position only) → `tiltGroup` (fixed axial tilt) → `mesh` (rotation), so spin-axis direction is never affected by revolution
- Moons hang under each planet's `tiltGroup`: they revolve with the planet, share its axial tilt, and are automatically followed by the focus flight; being children of a rotating orbit group makes them tidally locked by construction
- A "minimum visible size" pass prevents inner planets from shrinking to invisible at real scale in the wide view
- Eclipse shadows avoid shadow maps (a moon is sub-pixel in a scene-wide depth map); instead the planet material's fragment shader casts a ray toward the Sun per surface point and intersects it with the parent's moon spheres — a hit means occlusion

## License

The sample code is free to use. Three.js is provided under the [MIT License](https://github.com/mrdoob/three.js/blob/dev/LICENSE).
