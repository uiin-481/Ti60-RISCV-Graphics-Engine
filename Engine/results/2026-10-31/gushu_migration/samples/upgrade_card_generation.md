# 生图卡面制作记录

2026-10-31，使用内置 image_gen 工具。参考原古蜀 upgrade_relic_atlas.png；生成两个无字卡面，普通与选中各一个。

源图：`Engine/software/Game-Starport/assets/source/upgrade_frames_generated.png`。保留模型原PNG与透明度，不覆盖原V55素材。模型输出1620×971，运行时构建按Alpha≥128取得两张独立卡面边界（73,45,720,922）/（901,45,1547,922），最近邻转换为224×304。中文仍由游戏渲染，卡面不带文字。

实际接入布局按生成结果重新测量：路线签在23..35，图标64px位于(80,98)，标题198..222，说明236..248/254..266，等级285..292。选中卡提升4px并使用明亮金边版本。以实际游戏17个升级项、三个选中位置检查，未发现压线/越界。

提示词：

```text
Use case: ui-mockup / production pixel-art UI asset. Create ONE transparent PNG sprite sheet containing exactly TWO EMPTY ancient-Shu ritual relic upgrade card panels side by side. The attached image is STYLE REFERENCE ONLY: preserve its Chinese bronze/jade motifs, carved corner knots, stepped meander borders, diamond and circular icon pedestal, layered bronze rims, dark jade interior, tiny hanging jade charms. Improve the craftsmanship and coherent hierarchy; do not simplify into plain rectangles. LEFT card is normal; RIGHT card is selected with restrained warm-gold luminous edging and a few jade highlights. Both cards MUST have IDENTICAL geometry and identical empty content regions. Each panel aspect ratio exactly 224:280 (4:5), upright, front-on, orthographic, flat UI. Leave a wide transparent gutter between the two complete isolated panels and transparent margin around them. No cropped parts. Crisp detailed retro pixel art, bronze gold and oxidized teal, deep jade solid quiet background, no photographic grain, no watercolor, no pseudo-3D camera. NATIVE LAYOUT, coordinates relative to each 224x280 card, scale all geometry uniformly if rendering larger: outer ornament confined mostly to 0..16 px side borders and top/bottom corners; small empty route cartouche at x60..164 y12..30; ornate circular/diamond icon pedestal centered at (112,86) with outer diameter100, central EMPTY square at x80..144 y54..118; empty title region x24..200 y142..170, absolutely no line or ornament inside title region; empty description inset panel x20..204 y182..230, uninterrupted dark teal surface with no internal horizontal lines; centered empty small level cartouche x64..160 y244..268. Put all decorative dividers BETWEEN these reserved regions, never through them. Nothing inside any reserved text region. Rich original game artwork, tasteful rather than excessive shine. IMPORTANT: no text, no lettering, no numbers, no symbols that resemble words, no icons in the central pedestal, no mockup page, no labels. Render only the two reusable blank card artworks on a truly transparent background.
```

模型没有精确遵循提示词的纵向比例，所以接入时采用实际边界224×304重新安排文字，并非假定它严格遵循了坐标。
