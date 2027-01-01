---
name: "GymFlow — High-Energy Athletic Management"
description: "Dark-first Material 3 mobile design system for GymFlow with vivid lime accents, 16px rounded cards, bilingual English/Arabic Cairo typography, and full RTL mirroring."
---

## Overview

GymFlow is a modern, energetic, and clean mobile gym management system built for three distinct roles: **Admin**, **Trainer**, and **Trainee**. The aesthetic pairs a near-black dark-first surface hierarchy with a single vivid lime accent (`#B8F200`) to create high-contrast, glanceable clarity on the gym floor.

- **Brand Personality:** Energetic, disciplined, and effortless.
- **Design Style:** High-Contrast / Modern Material 3 — tonal surface elevation, 16px rounded cards, large tabular numbers for metrics and countdowns, and bold headings.
- **Theme Polarity:** Dark theme is the default primary experience (`class="dark"` on `<html>`), with a complete Light theme variant for bright environments and user preference.
- **Bilingual & RTL Support:** Built for seamless switching between English (`dir="ltr"`) and Arabic (`dir="rtl"`). All directional spacing, borders, and icons use CSS logical properties (`ms-*`, `me-*`, `ps-*`, `pe-*`, `text-start`, `text-end`, `start-*`, `end-*`), and directional icons (arrows, chevrons) mirror automatically in RTL.

## Colors

The palette anchors on near-black neutral surfaces (`#111509` to `#323628`) in dark mode and crisp off-white surfaces (`#F7F8F5` background, `#FFFFFF` cards, `#E3E6DD` borders) in light mode, punctuated by vivid lime (`#B8F200`) for primary actions, buttons, and highlights (with `#14170F` on top), and `#4A6300` for accent text and thin icons in Light mode.

- **Accent (`#B8F200`):** Reserved for primary CTAs, active navigation indicators, progress rings, and key highlights. Always paired with `on-accent` (`#14170F` in Light / `#151F00` in Dark) for crisp legibility.
- **Semantic Status:** `success` (working equipment, active subscriptions, check-in success), `warning` (expiring in under 7 days, needs service), and `danger` (expired, out of order, errors). Never used decoratively.

```yaml
colors:
  accent: "#B8F200"
  on-accent: "#151F00"
  success: "#22C55E"
  on-success: "#052E16"
  warning: "#F59E0B"
  on-warning: "#451A03"
  danger: "#EF4444"
  on-danger: "#1C1C1C"
  light:
    primary: "#4A6300"
    on-primary: "#FFFFFF"
    primary-container: "#B8F200"
    on-primary-container: "#14170F"
    secondary: "#4A6300"
    on-secondary: "#FFFFFF"
    secondary-container: "#CAEC7A"
    on-secondary-container: "#14170F"
    tertiary: "#446279"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#C4E3FF"
    on-tertiary-container: "#001E30"
    error: "#B91C1C"
    on-error: "#FFFFFF"
    error-container: "#FFDAD6"
    on-error-container: "#410002"
    background: "#F7F8F5"
    on-background: "#14170F"
    surface: "#F7F8F5"
    surface-dim: "#E3E6DD"
    surface-bright: "#FFFFFF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#FFFFFF"
    surface-container: "#FFFFFF"
    surface-container-high: "#F7F8F5"
    surface-container-highest: "#E3E6DD"
    on-surface: "#14170F"
    surface-variant: "#E3E6DD"
    on-surface-variant: "#5C6154"
    outline: "#5C6154"
    outline-variant: "#E3E6DD"
    inverse-surface: "#14170F"
    inverse-on-surface: "#F7F8F5"
    inverse-primary: "#B8F200"
  dark:
    primary: "#B8F200"
    on-primary: "#151F00"
    primary-container: "#B8F200"
    on-primary-container: "#151F00"
    secondary: "#B1D363"
    on-secondary: "#151F00"
    secondary-container: "#394D00"
    on-secondary-container: "#D8FF7E"
    tertiary: "#ABCAE5"
    on-tertiary: "#001E30"
    tertiary-container: "#2C4A60"
    on-tertiary-container: "#E6F2FF"
    error: "#FFB4AB"
    on-error: "#690005"
    error-container: "#93000A"
    on-error-container: "#FFDAD6"
    background: "#111509"
    on-background: "#E1E4CF"
    surface: "#111509"
    surface-dim: "#0C0F05"
    surface-bright: "#373B2C"
    surface-container-lowest: "#0C0F05"
    surface-container-low: "#191D10"
    surface-container: "#1D2114"
    surface-container-high: "#282C1E"
    surface-container-highest: "#323628"
    on-surface: "#E1E4CF"
    surface-variant: "#434933"
    on-surface-variant: "#C3CAAD"
    outline: "#8D9479"
    outline-variant: "#434933"
    inverse-surface: "#E1E4CF"
    inverse-on-surface: "#2E3224"
    inverse-primary: "#4D6700"
```

## Typography

**Cairo** is the primary typeface across all headlines, titles, body copy, and UI labels because it renders crisp geometric proportions in both English and Arabic. **Source Code Pro** is used for 6-digit trainee codes, timers, and technical identifiers. All metrics, currency values, and countdown numbers use `tabular-nums`.

```yaml
typography:
  display-lg:
    fontFamily: "Cairo"
    fontSize: 44px
    fontWeight: 800
    lineHeight: 52px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Cairo"
    fontSize: 32px
    fontWeight: 800
    lineHeight: 38px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Cairo"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 40px
    letterSpacing: -0.25px
  headline-lg-mobile:
    fontFamily: "Cairo"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: -0.2px
  headline-md:
    fontFamily: "Cairo"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: -0.15px
  headline-md-mobile:
    fontFamily: "Cairo"
    fontSize: 20px
    fontWeight: 700
    lineHeight: 28px
    letterSpacing: -0.1px
  headline-sm:
    fontFamily: "Cairo"
    fontSize: 18px
    fontWeight: 700
    lineHeight: 26px
    letterSpacing: 0px
  title-lg:
    fontFamily: "Cairo"
    fontSize: 18px
    fontWeight: 700
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Cairo"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Cairo"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Cairo"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Cairo"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Cairo"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-md:
    fontFamily: "Cairo"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.2px
  label-sm:
    fontFamily: "Cairo"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 14px
    letterSpacing: 0.3px
  mono-lg:
    fontFamily: "Source Code Pro"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: 2px
  mono-md:
    fontFamily: "Source Code Pro"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0.5px
```

## Layout & Spacing

Mobile-first fluid layout (`390px` base viewport) with `16px` horizontal page margins and a strict `4px`/`8px` spacing grid. Bottom navigation bars sit fixed at the bottom (`z-30`) with matching bottom padding (`pb-24`) on `<main>` so content never hides behind the navigation bar.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 32px
  page-margin: 16px
```

## Elevation & Depth

Tonal surface layering replaces heavy drop shadows. In dark mode, cards step outward from `surface` (`#111509`) to `surface-container` (`#1D2114`) and `surface-container-high` (`#282C1E`), using `outline-variant` (`1px`) sparingly for interactive inputs and active selections.

## Shapes

Cards and primary containers use `16px` (`rounded-lg`) corners for a friendly, modern athletic feel. Buttons, inputs, and chips use `12px` (`rounded`) or `9999px` (`rounded-full`) for pills and badges.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 16px
  lg: 16px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Interactions are crisp and immediate. Tap feedback settles in `100ms`, while sheets and dialogs decelerate smoothly over `250ms`. Only `transform`, `opacity`, and color properties animate.

```yaml
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 250ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone:** Direct, motivating, and clear. No filler or buzzwords.
- **Capitalisation:** Sentence case for headings, labels, and buttons.
- **Terminology:** Consistently use **Trainee** (not Member/Client in Trainee/Trainer flows, though Admin nav uses "Members" per spec), **Trainer**, **Regular**, **VIP**, **Check-in**, and **Practice**.
- **Action Labels:** Verb-first (`Sign in`, `Send notification`, `Log maintenance`, `Mark as done`).
- **Numbers & Dates:** Tabular numerals (`tabular-nums`), concise dates (`Dec 28, 2026`), and clear units (`kWh`, `m³`, `days left`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`
