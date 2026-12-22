# Style Bible: <episode>

## World
<one paragraph: the set, the surface, the time of day, the mood>

## Palette
| Role | Hex | Used on |
|---|---|---|
| Neutral dark | #1E1D1B | background, shadows |
| Neutral light | #EDE8DF | surfaces, paper |
| Hero | #C8553D | the hero object's body |
| Accent | #F2C14E | only the part that matters right now |

## Materials
| Name | Base | Roughness | Metal | Detail | Bevel |
|---|---|---|---|---|---|
| anodized-alu | #8A8F96 | 0.35-0.45 | 1.0 | fine noise normal 0.1 | 0.8 mm |
| powder-coat | hero | 0.6-0.7 | 0 | orange-peel noise | 1.5 mm |
| frosted-acrylic | #FFFFFF | 0.25 | 0 | transmission 0.9, thickness 4 mm | 1 mm |

## Light
Key: top-left 45 deg, soft (large area), 1.0 · Fill: right, 0.25 · Rim: back, warm #FFD9A8, 0.6
HDRI: neutral studio · Contact shadows: opacity 0.5, blur 2.5 · AO: medium · Bloom: emissive only, threshold 0.9

## Camera look
Default lens 50 mm · DoF on CU/macro · Grain 3% · Vignette 12% · CA 0.2 px · Grade: warm highlights, neutral mids, slightly lifted blacks

## Type
Display: Space Grotesk 600, tracking -2% · Text: Inter 500 · Numerals: JetBrains Mono
9:16 sizes: title 96 px, label 34 px, readout 40 px · Labels: leader line 2 px, 8 px dot on part

## Motion feel
Mechanical: fast-in (6-8 frames), settle with 1 overshoot · Camera: 2-4 s eased · Stagger 3-5 frames between parts

## Parts list (hero object)
| Part | Shape | Size | Material | Moves | Means |
|---|---|---|---|---|---|
