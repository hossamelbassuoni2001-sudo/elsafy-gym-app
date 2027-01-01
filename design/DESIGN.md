---
name: "El Safy Gym — High-Energy Athletic Management"
description: "Dark-first Material 3 mobile design system for El Safy Gym with crimson red accents, charcoal and silver surfaces, 16px rounded cards, bilingual English/Arabic Cairo typography, and full RTL mirroring."
---

## Overview

El Safy Gym is a modern, energetic, and clean mobile gym management system built for three distinct roles: **Admin**, **Trainer**, and **Trainee**. The aesthetic pairs a deep charcoal dark-first surface hierarchy with a signature crimson red accent (`#D71920`) and subtle silver (`#C9CCD1`) details to create high-contrast, glanceable clarity on the gym floor.

- **Brand Personality:** Energetic, disciplined, and effortless.
- **Design Style:** High-Contrast / Modern Material 3 — tonal surface elevation, 16px rounded cards, large tabular numbers for metrics and countdowns, and bold headings.
- **Theme Polarity:** Dark theme is the default primary experience (`class="dark"` on `<html>`), with a complete Light theme variant for bright environments and user preference.
- **Bilingual & RTL Support:** Built for seamless switching between English (`dir="ltr"`) and Arabic (`dir="rtl"`). All directional spacing, borders, and icons use CSS logical properties (`ms-*`, `me-*`, `ps-*`, `pe-*`, `text-start`, `text-end`, `start-*`, `end-*`), and directional icons (arrows, chevrons) mirror automatically in RTL.

## Colors

The palette anchors on deep charcoal surfaces (`#0E0E10` to `#2E2E33`) in dark mode and crisp neutral off-whites (`#F5F5F6` to `#FFFFFF`) in light mode, punctuated by signature crimson red (`#D71920`) for primary actions, active states, and key performance highlights.

- **Accent (`#D71920`):** Reserved for primary CTAs, active navigation indicators, progress rings, and key highlights. Always paired with `on-accent` (`#FFFFFF`) for crisp legibility. Red text and thin icons use `#FF5A5F` in dark mode and `#B51218` in light mode to meet WCAG AA contrast.
- **Silver (`#C9CCD1`):** Reserved for subtle decorative details only.
- **Semantic Status:** `success` (working equipment, active subscriptions, check-in success), `warning` (expiring in under 7 days, needs service), and `danger` (expired, out of order, errors). Errors and destructive actions always pair with an icon and clear label so they aren't confused with the brand red.

```yaml
colors:
  accent: "#D71920"
  on-accent: "#FFFFFF"
  silver: "#C9CCD1"
  success: "#22C55E"
  on-success: "#052E16"
  warning: "#F59E0B"
  on-warning: "#451A03"
  danger: "#EF4444"
  on-danger: "#FFFFFF"
  light:
    primary: "#B51218"
    on-primary: "#FFFFFF"
    primary-container: "#D71920"
    on-primary-container: "#FFFFFF"
    secondary: "#B51218"
    on-secondary: "#FFFFFF"
    secondary-container: "#FDE8E9"
    on-secondary-container: "#5F080C"
    tertiary: "#446279"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#C4E3FF"
    on-tertiary-container: "#001E30"
    error: "#B91C1C"
    on-error: "#FFFFFF"
    error-container: "#FEE2E2"
    on-error-container: "#450A0A"
    background: "#F5F5F6"
    on-background: "#121214"
    surface: "#F5F5F6"
    surface-dim: "#E1E2E5"
    surface-bright: "#FFFFFF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#FFFFFF"
    surface-container: "#FFFFFF"
    surface-container-high: "#F5F5F6"
    surface-container-highest: "#E1E2E5"
    on-surface: "#121214"
    surface-variant: "#E1E2E5"
    on-surface-variant: "#55575D"
    outline: "#8A8D94"
    outline-variant: "#E1E2E5"
    inverse-surface: "#1A1A1D"
    inverse-on-surface: "#FFFFFF"
    inverse-primary: "#FF5A5F"
  dark:
    primary: "#FF5A5F"
    on-primary: "#FFFFFF"
    primary-container: "#D71920"
    on-primary-container: "#FFFFFF"
    secondary: "#FF5A5F"
    on-secondary: "#FFFFFF"
    secondary-container: "#3B1114"
    on-secondary-container: "#FFDAD9"
    tertiary: "#94B3CE"
    on-tertiary: "#001E30"
    tertiary-container: "#2C4A60"
    on-tertiary-container: "#E6F2FF"
    error: "#FF6B6B"
    on-error: "#450A0A"
    error-container: "#7F1D1D"
    on-error-container: "#FEE2E2"
    background: "#0E0E10"
    on-background: "#FFFFFF"
    surface: "#0E0E10"
    surface-dim: "#09090B"
    surface-bright: "#2E2E33"
    surface-container-lowest: "#09090B"
    surface-container-low: "#1A1A1D"
    surface-container: "#1A1A1D"
    surface-container-high: "#242429"
    surface-container-highest: "#2E2E33"
    on-surface: "#FFFFFF"
    surface-variant: "#2E2E33"
    on-surface-variant: "#B8BABF"
    outline: "#6E7078"
    outline-variant: "#2E2E33"
    inverse-surface: "#FFFFFF"
    inverse-on-surface: "#121214"
    inverse-primary: "#B51218"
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

Tonal surface layering replaces heavy drop shadows. In dark mode, cards step outward from `surface` (`#0E0E10`) to `surface-container` (`#1A1A1D`) and `surface-container-high` (`#242429`), using `outline-variant` (`1px`) sparingly for interactive inputs and active selections.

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
