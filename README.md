# svelbolt ⚡

A lean, prop-driven Svelte 5 UI component library. Inspired by MUI's system API — no Tailwind classes to remember, just props.

> **Full source including theme variables:** [github.com/yourusername/svelbolt](https://github.com/yourusername/svelbolt)

---

## Install

```bash
npm install svelbolt
```

---

## Setup

### 1. Import the theme

In your main CSS file (e.g. `src/routes/layout.css`):

```css
@import 'tailwindcss';
@import 'svelbolt/theme';
@variant dark (&:where(.dark, .dark *));

html,
body {
	font-family: 'Inter', sans-serif; /* or any font you prefer */
	background-color: var(--sb-bg);
	color: var(--sb-text);
	transition:
		background-color 250ms ease,
		color 250ms ease;
}
```

### 2. Prevent flash of wrong theme

Add this script to `<head>` in `app.html` **before** `%sveltekit.head%`:

```html
<script>
	const t = localStorage.getItem('sb-theme');
	const dark = t === 'dark' || (!t && matchMedia('(prefers-color-scheme: dark)').matches);
	const light = t === 'light';
	document.documentElement.classList.toggle('dark', dark);
	document.documentElement.classList.toggle('light', light);
</script>
```

### 3. Layout

```svelte
<!-- +layout.svelte -->
<script>
	import './layout.css';
	const { children } = $props();
</script>

<div style="min-height: 100vh; background-color: var(--sb-bg); color: var(--sb-text);">
	{@render children()}
</div>
```

---

## Dark Mode

svelbolt uses CSS variables that respond to a `.dark` class on `<html>`. The `theme` store manages toggling, persistence via `localStorage`, and system preference detection.

```svelte
<script>
	import { theme } from 'svelbolt';
</script>

<button onclick={() => theme.toggle()}>
	{$theme === 'dark' ? '🌙' : '☀️'}
</button>
```

### Store API

| Method                | Description                                  |
| --------------------- | -------------------------------------------- |
| `theme.toggle()`      | Toggle between light and dark                |
| `theme.set('dark')`   | Explicitly set dark                          |
| `theme.set('light')`  | Explicitly set light                         |
| `theme.set('system')` | Revert to OS preference                      |
| `theme.reset()`       | Same as `set('system')`, clears localStorage |
| `isDark($theme)`      | Returns `boolean`                            |

---

## Theming

Override any CSS variable in your own CSS **after** `@import 'svelbolt/theme'`:

```css
@import 'svelbolt/theme';

:root {
	--sb-primary: #7c3aed;
	--sb-bg: #fafafa;
	--sb-radius-md: 2px;
}

:root.dark {
	--sb-bg: #0a0a0a;
	--sb-surface: #111111;
}
```

### Full token reference

#### Colors

Each color has 7 tokens: `base`, `hover`, `active`, `subtle`, `border`, `text`, `tint`.

| Token group      | Light base | Dark base |
| ---------------- | ---------- | --------- |
| `--sb-primary`   | `#1976d2`  | `#90caf9` |
| `--sb-secondary` | `#9c27b0`  | `#ce93d8` |
| `--sb-error`     | `#d32f2f`  | `#f44336` |
| `--sb-warning`   | `#ed6c02`  | `#ffa726` |
| `--sb-success`   | `#2e7d32`  | `#66bb6a` |
| `--sb-info`      | `#0288d1`  | `#29b6f6` |

Pattern for each: `--sb-{color}-hover`, `--sb-{color}-active`, `--sb-{color}-subtle`, `--sb-{color}-border`, `--sb-{color}-text`, `--sb-{color}-tint`

#### Surfaces

| Token            | Light     | Dark      |
| ---------------- | --------- | --------- |
| `--sb-bg`        | `#ffffff` | `#121212` |
| `--sb-surface`   | `#f5f5f5` | `#1e1e1e` |
| `--sb-surface-2` | `#eeeeee` | `#2c2c2c` |
| `--sb-overlay`   | `#ffffff` | `#1e1e1e` |

#### Text

| Token               | Light              | Dark                     |
| ------------------- | ------------------ | ------------------------ |
| `--sb-text`         | `rgba(0,0,0,0.87)` | `rgba(255,255,255,0.87)` |
| `--sb-text-muted`   | `rgba(0,0,0,0.6)`  | `rgba(255,255,255,0.6)`  |
| `--sb-text-subtle`  | `rgba(0,0,0,0.38)` | `rgba(255,255,255,0.38)` |
| `--sb-text-inverse` | `#ffffff`          | `rgba(0,0,0,0.87)`       |

#### Borders

| Token                | Light              | Dark                     |
| -------------------- | ------------------ | ------------------------ |
| `--sb-border`        | `rgba(0,0,0,0.12)` | `rgba(255,255,255,0.12)` |
| `--sb-border-strong` | `rgba(0,0,0,0.23)` | `rgba(255,255,255,0.23)` |

#### Radius

| Token              | Value    |
| ------------------ | -------- |
| `--sb-radius-sm`   | `2px`    |
| `--sb-radius-md`   | `4px`    |
| `--sb-radius-lg`   | `8px`    |
| `--sb-radius-full` | `9999px` |

#### Shadows (MUI elevation style)

| Token            | Usage               |
| ---------------- | ------------------- |
| `--sb-shadow-sm` | Cards, inputs       |
| `--sb-shadow-md` | Dropdowns, popovers |
| `--sb-shadow-lg` | Modals, drawers     |

#### Misc

| Token             | Value                                |
| ----------------- | ------------------------------------ |
| `--sb-transition` | `250ms cubic-bezier(0.4, 0, 0.2, 1)` |

---

## Spacing scale

All numeric spacing props use an **8px base unit** (MUI-style):

| Value | Result |
| ----- | ------ |
| `0`   | `0px`  |
| `1`   | `8px`  |
| `2`   | `16px` |
| `3`   | `24px` |
| `4`   | `32px` |

String values pass through directly: `p="1rem"`, `m="auto"`, `px="6px"`.

---

## Components

---

### `Box`

General purpose layout primitive. Renders any HTML element via the `as` prop.

```svelte
<Box p={2} bgcolor="var(--sb-surface)" borderRadius={1} color="var(--sb-text)">Hello world</Box>

<!-- As a section -->
<Box as="section" p={3} display="flex" gap={2}>...</Box>

<!-- With sx escape hatch -->
<Box sx={{ letterSpacing: '0.05em', textTransform: 'uppercase' }}>Custom styles</Box>
```

#### Props

| Prop                                                           | Type                  | Default | Description                               |
| -------------------------------------------------------------- | --------------------- | ------- | ----------------------------------------- |
| `as`                                                           | `string`              | `'div'` | HTML element to render                    |
| `class`                                                        | `string`              | `''`    | CSS class                                 |
| `m` `mt` `mr` `mb` `ml` `mx` `my`                              | `number \| string`    | —       | Margin (8px scale)                        |
| `p` `pt` `pr` `pb` `pl` `px` `py`                              | `number \| string`    | —       | Padding (8px scale)                       |
| `display`                                                      | `string`              | —       | CSS display                               |
| `flex`                                                         | `number \| string`    | —       | CSS flex                                  |
| `flexDirection`                                                | `FlexDirection`       | —       | row, column, etc                          |
| `flexWrap`                                                     | `FlexWrap`            | —       | nowrap, wrap                              |
| `justifyContent`                                               | `FlexJustify`         | —       | flex-start, center, etc                   |
| `alignItems`                                                   | `FlexAlign`           | —       | flex-start, center, etc                   |
| `gap` `rowGap` `columnGap`                                     | `number \| string`    | —       | Gap (8px scale)                           |
| `gridTemplateColumns`                                          | `string`              | —       | CSS grid-template-columns                 |
| `width` `height` `maxWidth` `maxHeight` `minWidth` `minHeight` | `string`              | —       | Dimensions                                |
| `bgcolor`                                                      | `string`              | —       | background-color                          |
| `color`                                                        | `string`              | —       | text color                                |
| `border` `borderTop` `borderRight` `borderBottom` `borderLeft` | `number \| string`    | —       | Border (number = Npx solid)               |
| `borderRadius`                                                 | `number \| string`    | —       | Border radius                             |
| `borderColor`                                                  | `string`              | —       | Border color                              |
| `position`                                                     | `Position`            | —       | static, relative, absolute, fixed, sticky |
| `top` `right` `bottom` `left`                                  | `number \| string`    | —       | Position offsets                          |
| `zIndex`                                                       | `number \| string`    | —       | z-index                                   |
| `overflow` `overflowX` `overflowY`                             | `Overflow`            | —       | visible, hidden, scroll, auto             |
| `fontSize`                                                     | `number \| string`    | —       | Font size                                 |
| `fontWeight`                                                   | `number \| string`    | —       | Font weight                               |
| `textAlign`                                                    | `TextAlign`           | —       | left, right, center, justify              |
| `lineHeight`                                                   | `number \| string`    | —       | Line height                               |
| `opacity`                                                      | `number \| string`    | —       | Opacity                                   |
| `cursor`                                                       | `Cursor`              | —       | pointer, default, etc                     |
| `boxShadow`                                                    | `string`              | —       | Box shadow                                |
| `sx`                                                           | `Record<string, any>` | `{}`    | Escape hatch for any CSS                  |

---

### `Flex`

Flexbox container with shorthand props. Also supports flex item props.

```svelte
<!-- Container -->
<Flex justify="space-between" align="center" gap={2}>
	<span>Left</span>
	<span>Right</span>
</Flex>

<!-- Column layout -->
<Flex direction="column" gap={3}>
	<div>Item 1</div>
	<div>Item 2</div>
</Flex>

<!-- As a flex item -->
<Flex flex={1} alignSelf="center">Grows to fill</Flex>
```

#### Props

| Prop                                                   | Type               | Default        | Description            |
| ------------------------------------------------------ | ------------------ | -------------- | ---------------------- |
| `as`                                                   | `string`           | `'div'`        | HTML element to render |
| `direction`                                            | `FlexDirection`    | `'row'`        | Flex direction         |
| `wrap`                                                 | `FlexWrap`         | `'nowrap'`     | Flex wrap              |
| `justify`                                              | `FlexJustify`      | `'flex-start'` | justify-content        |
| `align`                                                | `FlexAlign`        | `'stretch'`    | align-items            |
| `alignContent`                                         | `string`           | —              | align-content          |
| `gap` `rowGap` `columnGap`                             | `number \| string` | —              | Gap (8px scale)        |
| `flex`                                                 | `number \| string` | —              | flex shorthand         |
| `flexGrow`                                             | `number \| string` | —              | flex-grow              |
| `flexShrink`                                           | `number \| string` | —              | flex-shrink            |
| `flexBasis`                                            | `string`           | —              | flex-basis             |
| `alignSelf`                                            | `FlexAlignSelf`    | `'auto'`       | align-self             |
| `order`                                                | `number \| string` | —              | order                  |
| + all spacing, dimension, color, border props from Box |                    |                |                        |

---

### `Stack`

Evenly spaced children using flexbox `gap`. Cleaner than adding margin to every child.

```svelte
<!-- Vertical stack (default) -->
<Stack spacing={2}>
	<div>Item 1</div>
	<div>Item 2</div>
	<div>Item 3</div>
</Stack>

<!-- Horizontal stack -->
<Stack direction="row" spacing={2} align="center">
	<Button>Save</Button>
	<Button variant="outlined">Cancel</Button>
</Stack>

<!-- As a list -->
<Stack as="ul" spacing={1}>
	<li>One</li>
	<li>Two</li>
</Stack>
```

#### Props

| Prop                                           | Type               | Default    | Description                      |
| ---------------------------------------------- | ------------------ | ---------- | -------------------------------- |
| `as`                                           | `string`           | `'div'`    | HTML element to render           |
| `direction`                                    | `FlexDirection`    | `'column'` | Stack direction                  |
| `spacing`                                      | `number \| string` | `0`        | Gap between children (8px scale) |
| `align`                                        | `string`           | —          | align-items                      |
| `justify`                                      | `string`           | —          | justify-content                  |
| `wrap`                                         | `FlexWrap`         | `'nowrap'` | Flex wrap                        |
| + all spacing, dimension, color props from Box |                    |            |                                  |

---

### `Center`

Centers children horizontally and vertically using flexbox.

```svelte
<Center height="200px">
	<p>I'm centered</p>
</Center>

<!-- Inline flex -->
<Center inline gap={1}>
	<Icon />
	<span>Label</span>
</Center>
```

#### Props

| Prop                                                   | Type               | Default | Description                     |
| ------------------------------------------------------ | ------------------ | ------- | ------------------------------- |
| `as`                                                   | `string`           | `'div'` | HTML element to render          |
| `inline`                                               | `boolean`          | `false` | Use inline-flex instead of flex |
| `gap`                                                  | `number \| string` | —       | Gap between children            |
| + all spacing, dimension, color, border props from Box |                    |         |                                 |

---

### `AbsoluteCenter`

Absolutely positions content at the center of its parent. **Parent must have `position: relative`.**

```svelte
<div style="position: relative; height: 300px;">
	<AbsoluteCenter>
		<span>Dead center</span>
	</AbsoluteCenter>
</div>

<!-- Center on one axis only -->
<div style="position: relative; height: 300px;">
	<AbsoluteCenter axis="horizontal">
		<span>Horizontally centered only</span>
	</AbsoluteCenter>
</div>
```

#### Props

| Prop                                      | Type                                   | Default  | Description             |
| ----------------------------------------- | -------------------------------------- | -------- | ----------------------- |
| `as`                                      | `string`                               | `'div'`  | HTML element to render  |
| `axis`                                    | `'both' \| 'horizontal' \| 'vertical'` | `'both'` | Which axis to center on |
| `zIndex`                                  | `number \| string`                     | —        | z-index                 |
| `boxShadow`                               | `string`                               | —        | Box shadow              |
| + padding, dimension, color, border props |                                        |          |                         |

---

### `Button`

MUI-style button with variants, colors, sizes, loading state, and icon slots.

```svelte
<!-- Variants -->
<Button variant="contained" color="primary">Save</Button>
<Button variant="outlined" color="error">Delete</Button>
<Button variant="text" color="success">Learn more</Button>

<!-- Sizes -->
<Button size="sm">Small</Button>
<Button size="md">Medium</Button>
<Button size="lg">Large</Button>

<!-- States -->
<Button loading color="primary">Saving...</Button>
<Button disabled>Can't click</Button>
<Button fullWidth color="primary">Full width</Button>

<!-- Icons -->
<Button color="primary">
	{#snippet startIcon()}
		<svg>...</svg>
	{/snippet}
	Upload
</Button>

<!-- As a link -->
<Button as="a" href="/dashboard" color="primary">Go to dashboard</Button>
```

#### Props

| Prop        | Type                                                                      | Default       | Description                         |
| ----------- | ------------------------------------------------------------------------- | ------------- | ----------------------------------- |
| `variant`   | `'contained' \| 'outlined' \| 'text'`                                     | `'contained'` | Visual style                        |
| `color`     | `'primary' \| 'secondary' \| 'error' \| 'warning' \| 'success' \| 'info'` | `'primary'`   | Color token                         |
| `size`      | `'sm' \| 'md' \| 'lg'`                                                    | `'md'`        | Size                                |
| `disabled`  | `boolean`                                                                 | `false`       | Disabled state                      |
| `loading`   | `boolean`                                                                 | `false`       | Shows spinner, disables interaction |
| `fullWidth` | `boolean`                                                                 | `false`       | Stretches to container width        |
| `as`        | `string`                                                                  | `'button'`    | HTML element (`'a'` for links)      |
| `startIcon` | `Snippet`                                                                 | —             | Icon before label                   |
| `endIcon`   | `Snippet`                                                                 | —             | Icon after label                    |

---

### `AppBar`

Sticky top bar with left, center, and right snippet slots.

```svelte
<AppBar>
	{#snippet left()}
		<strong>My App</strong>
	{/snippet}
	{#snippet right()}
		<button onclick={() => theme.toggle()}>🌙</button>
	{/snippet}
</AppBar>

<!-- Shadow instead of border -->
<AppBar border={false} shadow>
	{#snippet left()}Logo{/snippet}
</AppBar>

<!-- Custom height -->
<AppBar height="64px">
	{#snippet center()}Search bar{/snippet}
</AppBar>
```

#### Props

| Prop       | Type                                            | Default             | Description               |
| ---------- | ----------------------------------------------- | ------------------- | ------------------------- |
| `height`   | `string`                                        | `'50px'`            | Bar height                |
| `bgcolor`  | `string`                                        | `var(--sb-surface)` | Background color          |
| `border`   | `boolean`                                       | `true`              | Show bottom border        |
| `shadow`   | `boolean`                                       | `false`             | Show box shadow           |
| `position` | `'fixed' \| 'sticky' \| 'static' \| 'relative'` | `'sticky'`          | CSS position              |
| `zIndex`   | `number`                                        | `100`               | z-index                   |
| `left`     | `Snippet`                                       | —                   | Left slot                 |
| `center`   | `Snippet`                                       | —                   | Center slot               |
| `right`    | `Snippet`                                       | —                   | Right slot                |
| `children` | `Snippet`                                       | —                   | Fallback if no slots used |

---

### `Sidebar`

Permanent sidebar, typically used alongside a main content area.

```svelte
<div style="display: flex;">
	<Sidebar>
		<nav>...</nav>
	</Sidebar>
	<main style="flex: 1;">...</main>
</div>

<!-- Collapsible -->
<Sidebar collapsed={sidebarCollapsed} width="260px" collapsedWidth="64px">...</Sidebar>
```

#### Props

| Prop             | Type      | Default             | Description                    |
| ---------------- | --------- | ------------------- | ------------------------------ |
| `width`          | `string`  | `'320px'`           | Expanded width                 |
| `collapsedWidth` | `string`  | `'64px'`            | Width when collapsed           |
| `collapsed`      | `boolean` | `false`             | Collapsed state                |
| `bgcolor`        | `string`  | `var(--sb-surface)` | Background color               |
| `border`         | `boolean` | `true`              | Show right border              |
| `position`       | `string`  | `'sticky'`          | CSS position                   |
| `top`            | `string`  | `'0px'`             | Top offset (use appbar height) |
| `height`         | `string`  | `'100vh'`           | Height                         |
| `zIndex`         | `number`  | `90`                | z-index                        |

---

### `Drawer`

Temporary overlay panel. Slides in from left or right with backdrop.

```svelte
<script>
	let open = $state(false);
</script>

<button onclick={() => (open = true)}>Open</button>

<Drawer bind:open>
	<nav>Mobile navigation</nav>
</Drawer>

<!-- Right anchor -->
<Drawer bind:open anchor="right" width="400px">
	<aside>Filters panel</aside>
</Drawer>

<!-- With close callback -->
<Drawer bind:open onclose={() => console.log('closed')}>...</Drawer>
```

#### Props

| Prop              | Type                | Default             | Description               |
| ----------------- | ------------------- | ------------------- | ------------------------- |
| `open`            | `boolean`           | `false`             | Bindable open state       |
| `width`           | `string`            | `'320px'`           | Drawer width              |
| `anchor`          | `'left' \| 'right'` | `'left'`            | Which side it slides from |
| `bgcolor`         | `string`            | `var(--sb-overlay)` | Background color          |
| `zIndex`          | `number`            | `200`               | z-index                   |
| `closeOnBackdrop` | `boolean`           | `true`              | Click backdrop to close   |
| `onclose`         | `() => void`        | —                   | Called when drawer closes |

Drawer also closes on `Escape` key automatically.

---

### `Footer`

Bottom bar with left, center, and right snippet slots. Mirrors AppBar API.

```svelte
<Footer>
	{#snippet left()}
		<span>© 2025 My App</span>
	{/snippet}
	{#snippet center()}
		<nav>Links</nav>
	{/snippet}
	{#snippet right()}
		<a href="/privacy">Privacy</a>
	{/snippet}
</Footer>
```

#### Props

| Prop       | Type                                            | Default             | Description               |
| ---------- | ----------------------------------------------- | ------------------- | ------------------------- |
| `height`   | `string`                                        | `'50px'`            | Bar height                |
| `bgcolor`  | `string`                                        | `var(--sb-surface)` | Background color          |
| `border`   | `boolean`                                       | `true`              | Show top border           |
| `shadow`   | `boolean`                                       | `false`             | Show box shadow           |
| `position` | `'fixed' \| 'sticky' \| 'static' \| 'relative'` | `'static'`          | CSS position              |
| `zIndex`   | `number`                                        | `100`               | z-index                   |
| `left`     | `Snippet`                                       | —                   | Left slot                 |
| `center`   | `Snippet`                                       | —                   | Center slot               |
| `right`    | `Snippet`                                       | —                   | Right slot                |
| `children` | `Snippet`                                       | —                   | Fallback if no slots used |

---

### `NavItem`

Collapsible navigation item with icon support, active state, and one level of child links. Best used inside `Sidebar` or `Drawer`.

```svelte
<script>
	import { page } from '$app/stores';
</script>

<!-- Simple link -->
<NavItem label="Dashboard" icon="🏠" href="/dashboard" activeHref={$page.url.pathname} />

<!-- With children (collapsible) -->
<NavItem
	label="Components"
	icon="🧩"
	activeHref={$page.url.pathname}
	children={[
		{ label: 'Button', href: '/docs/button', icon: '◉' },
		{ label: 'AppBar', href: '/docs/appbar', icon: '▬' },
		{ label: 'NavItem', href: '/docs/navitem', icon: '≡' }
	]}
/>

<!-- With SVG icon snippet -->
<NavItem label="Settings" activeHref={$page.url.pathname} href="/settings">
	{#snippet icon()}
		<svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
			<path d="M12 15a3 3 0 100-6 3 3 0 000 6z" />
		</svg>
	{/snippet}
</NavItem>
```

#### Active state with SvelteKit routing

Pass `$page.url.pathname` as `activeHref` — it updates automatically on every route change:

```svelte
<script>
	import { page } from '$app/stores';
	import { NavItem } from 'svelbolt';
</script>

{#each navItems as item}
	<NavItem
		label={item.label}
		icon={item.icon}
		href={item.href}
		children={item.children ?? []}
		activeHref={$page.url.pathname}
	/>
{/each}
```

The active item is highlighted automatically — no manual tracking needed.

#### Props

| Prop         | Type                | Default | Description                             |
| ------------ | ------------------- | ------- | --------------------------------------- |
| `label`      | `string`            | —       | **Required.** Display text              |
| `href`       | `string`            | —       | Link target. Omit if item has children  |
| `icon`       | `Snippet \| string` | —       | Icon — emoji string or SVG snippet      |
| `children`   | `NavChild[]`        | `[]`    | Child nav items (one level deep)        |
| `activeHref` | `string`            | `''`    | Current route — drives active highlight |
| `active`     | `boolean`           | `false` | Force active state manually             |
| `onclick`    | `() => void`        | —       | Called when parent row is clicked       |

#### `NavChild` type

```ts
interface NavChild {
  label: string;   // Display text
  href: string;    // Link target
  icon?: string;   // Optional emoji icon
}
```

#### Full sidebar example

```svelte
<script lang="ts">
	import { page } from '$app/stores';
	import { Sidebar, NavItem } from 'svelbolt';

	const nav = [
		{ label: 'Home', icon: '🏠', href: '/' },
		{
			label: 'Docs',
			icon: '📖',
			children: [
				{ label: 'Getting Started', href: '/docs', icon: '⚡' },
				{ label: 'Components', href: '/docs/components', icon: '🧩' },
				{ label: 'Theming', href: '/docs/theming', icon: '🎨' }
			]
		},
		{ label: 'GitHub', icon: '🐙', href: 'https://github.com' }
	];
</script>

<Sidebar width="260px">
	<Stack spacing={0} p={1} style="padding-top: 12px;">
		{#each nav as item}
			<NavItem
				label={item.label}
				icon={item.icon}
				href={item.href}
				children={item.children ?? []}
				activeHref={$page.url.pathname}
			/>
		{/each}
	</Stack>
</Sidebar>
```

---

## Full app shell example

```svelte
<script lang="ts">
	import { page } from '$app/stores';
	import { AppBar, Sidebar, Drawer, Footer, NavItem, Button, theme } from 'svelbolt';

	let drawerOpen = $state(false);

	const nav = [
		{ label: 'Home', icon: '🏠', href: '/' },
		{
			label: 'Components',
			icon: '🧩',
			children: [
				{ label: 'Button', href: '/docs/button', icon: '◉' },
				{ label: 'NavItem', href: '/docs/navitem', icon: '≡' }
			]
		},
		{ label: 'Theming', icon: '🎨', href: '/docs/theming' }
	];
</script>

<Drawer bind:open={drawerOpen}>
	{#each nav as item}
		<NavItem {...item} children={item.children ?? []} activeHref={$page.url.pathname} />
	{/each}
</Drawer>

<div style="display: flex; flex-direction: column; min-height: 100vh;">
	<AppBar shadow>
		{#snippet left()}
			<button onclick={() => (drawerOpen = true)}>☰</button>
			<strong>My App</strong>
		{/snippet}
		{#snippet right()}
			<button onclick={() => theme.toggle()}>
				{$theme === 'dark' ? '🌙' : '☀️'}
			</button>
		{/snippet}
	</AppBar>

	<div style="display: flex; flex: 1;">
		<Sidebar width="260px">
			{#each nav as item}
				<NavItem {...item} children={item.children ?? []} activeHref={$page.url.pathname} />
			{/each}
		</Sidebar>
		<main style="flex: 1; padding: 32px;">
			<!-- page content -->
		</main>
	</div>

	<Footer>
		{#snippet center()}© 2025 My App{/snippet}
	</Footer>
</div>
```

---

## Polymorphic `as` prop

All layout components accept an `as` prop to change the rendered HTML element:

```svelte
<Box as="section" p={3}>...</Box>
<Stack as="ul" spacing={1}>...</Stack>
<Flex as="nav" justify="space-between">...</Flex>
<Button as="a" href="/home">Go home</Button>
```

## `sx` escape hatch

Pass any CSS properties as an object for one-off overrides:

```svelte
<Box sx={{ letterSpacing: '0.1em', textTransform: 'uppercase' }}>Custom</Box>
```
