# Font Lab · مختبر الخطوط

A Flutter app (Android, iOS, web, Windows, macOS, Linux) to test fonts: upload `.ttf` / `.otf`
files or use the built-in library, then play with weight, size, slant and colors on a live stage,
and inspect every glyph in a type specimen.

## What's inside

| Area | What it does |
| --- | --- |
| Splash | The app name beats through all 7 weights of IBM Plex Sans Arabic over a drop of ink |
| Stage | Paper card with the preview text. Pinch to resize. Style changes run through the words as an **ink tide** |
| Composer | A pill that melts open into a writing card with ready samples (Arabic pangram, English, poetry, digits, long text) |
| Dock | Floating glass dock with a **liquid** tab pill; panels glide in the direction you travel; pull the handle to tuck it away |
| Fonts | Upload files (weight auto-detected from the file name or picked by hand), built-in library, file chips, reset |
| Weight | **Liquid lens** rail: drag a magnifier across 100–900; it stretches with speed and springs onto weights the font really has |
| Size | iOS-camera-style ruler dial with friction and ticks, odometer digits, presets |
| Style | Italic switch whose label leans as it moves, text and stage color swatches + custom picker |
| Specimen (new) | Family name flies in from the stage (Hero), 3D **waterfall drum** of sizes, glyph grid with domino entrance, weight ladder |
| Glyph inspector (new) | Huge glyph with ascent / baseline / descent lines that draw themselves, advance width, Arabic contextual forms, spacing test, all weights, parallax swipe between glyphs |
| Navigation | **Ink lens** transition: every page grows out of the point you touched and closes back into it; swipe from the edge to go back |

Motion timing lives in one place: `lib/source/core/motion/app_motion.dart`.

## Built-in fonts

All under the SIL Open Font License (see `OFL.txt` in each folder of `assets/fonts/`):
IBM Plex Sans Arabic (100–700), Alexandria (300–900), Almarai, Tajawal, Amiri.

## Structure

```
lib/source/
  core/        motion, routes (+ page transitions), themes, utils, constants
  layouts/     reusable widgets (spring button, glass, stagger, liquid segment, swipe dismiss…)
  features/
    splash/         page + views
    test_fonts/     bloc, page + views, widgets (ink tide, lens rail, size dial…), utils
    specimen/       bloc, page + views, utils (glyph sets)
    glyph_detail/   page + views
```

State management is Bloc, injection GetIt, navigation GoRouter, translations easy_localization
(English and Arabic).

## Run

```bash
fvm flutter pub get
fvm flutter run
fvm flutter test
```
