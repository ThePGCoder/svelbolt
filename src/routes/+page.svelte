<script lang="ts">
import pkg from '../../package.json';
	import {
		AppBar,
		Sidebar,
		Drawer,
		Footer,
		Box,
		Flex,
		Stack,
		Center,
		AbsoluteCenter,
		Button,
		NavItem,
		theme
	} from '$lib';

	let drawerOpen = $state(false);
	let activeHref = $state('#getting-started');

	const nav = [
		{ label: 'Getting Started', icon: '⚡', href: '#getting-started' },
		{ label: 'Setup', icon: '🔧', href: '#setup' },
		{ label: 'Dark Mode', icon: '🌙', href: '#darkmode' },
		{ label: 'Theming', icon: '🎨', href: '#theming' },
		{ label: 'Spacing', icon: '📐', href: '#spacing' },
		{
			label: 'Layout',
			icon: '⬜',
			children: [
				{ label: 'Box', href: '#box', icon: '▪' },
				{ label: 'Flex', href: '#flex', icon: '↔' },
				{ label: 'Stack', href: '#stack', icon: '↕' },
				{ label: 'Center', href: '#center', icon: '⊙' },
				{ label: 'AbsoluteCenter', href: '#absolutecenter', icon: '◎' }
			]
		},
		{
			label: 'Components',
			icon: '🧩',
			children: [
				{ label: 'Button', href: '#button', icon: '◉' },
				{ label: 'AppBar', href: '#appbar', icon: '▬' },
				{ label: 'Sidebar', href: '#sidebar', icon: '▏' },
				{ label: 'Drawer', href: '#drawer', icon: '◧' },
				{ label: 'Footer', href: '#footer', icon: '▁' },
				{ label: 'NavItem', href: '#navitem', icon: '≡' }
			]
		}
	];

	function setActive(href: string) {
		activeHref = href;
		drawerOpen = false;
	}

	const colors = ['primary', 'secondary', 'error', 'warning', 'success', 'info'] as const;
</script>

<Drawer bind:open={drawerOpen}>
	<Box p={2} style="border-bottom: 1px solid var(--sb-border); flex-shrink: 0;">
		<Flex align="center" gap={1}>
			<span style="font-size: 20px;">⚡</span>
			<span class="sb-logo-text">svelbolt</span>
		</Flex>
	</Box>
	<Stack spacing={0} p={1} style="padding-top: 8px; overflow-y: auto;">
		{#each nav as item}
			<NavItem
				label={item.label}
				icon={item.icon}
				href={item.href}
				children={item.children ?? []}
				{activeHref}
				onclick={() => item.href && setActive(item.href)}
			/>
		{/each}
	</Stack>
</Drawer>

<div class="sb-shell">
	<AppBar shadow>
		{#snippet left()}
			<button
				class="sb-icon-btn sb-mobile-only"
				onclick={() => (drawerOpen = true)}
				aria-label="Open menu"
			>
				<svg width="18" height="18" viewBox="0 0 18 18" fill="none"
					><path
						d="M2 4h14M2 9h14M2 14h14"
						stroke="currentColor"
						stroke-width="1.5"
						stroke-linecap="round"
					/></svg
				>
			</button>
			<Flex align="center" gap={1}>
				<span style="font-size: 22px;">⚡</span>
				<span class="sb-logo-text">svelbolt</span>
			</Flex>
			<Box
				bgcolor="var(--sb-primary-subtle)"
				color="var(--sb-primary)"
				px="6px"
				py="2px"
				borderRadius="var(--sb-radius-sm)"
				fontSize="11px"
				fontWeight={600}>{pkg.version}</Box
			>
		{/snippet}
		{#snippet right()}
			<a
				href="https://github.com/yourusername/svelbolt"
				class="sb-icon-btn"
				aria-label="GitHub"
				target="_blank"
			>
				<svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"
					><path
						d="M12 2C6.477 2 2 6.477 2 12c0 4.42 2.865 8.17 6.839 9.49.5.092.682-.217.682-.482 0-.237-.008-.866-.013-1.7-2.782.604-3.369-1.34-3.369-1.34-.454-1.156-1.11-1.464-1.11-1.464-.908-.62.069-.608.069-.608 1.003.07 1.531 1.03 1.531 1.03.892 1.529 2.341 1.087 2.91.832.092-.647.35-1.088.636-1.338-2.22-.253-4.555-1.11-4.555-4.943 0-1.091.39-1.984 1.029-2.683-.103-.253-.446-1.27.098-2.647 0 0 .84-.269 2.75 1.025A9.578 9.578 0 0112 6.836c.85.004 1.705.115 2.504.337 1.909-1.294 2.747-1.025 2.747-1.025.546 1.377.203 2.394.1 2.647.64.699 1.028 1.592 1.028 2.683 0 3.842-2.339 4.687-4.566 4.935.359.309.678.919.678 1.852 0 1.336-.012 2.415-.012 2.741 0 .267.18.578.688.48C19.138 20.167 22 16.418 22 12c0-5.523-4.477-10-10-10z"
					/></svg
				>
			</a>
			<button class="sb-icon-btn" onclick={() => theme.toggle()} aria-label="Toggle theme"
				>{$theme === 'dark' ? '🌙' : '☀️'}</button
			>
		{/snippet}
	</AppBar>

	<div class="sb-body">
		<Sidebar width="260px" class="sb-desktop-only">
			<Stack spacing={0} p={1} style="padding-top: 12px; flex: 1; overflow-y: auto;">
				{#each nav as item}
					<NavItem
						label={item.label}
						icon={item.icon}
						href={item.href}
						children={item.children ?? []}
						{activeHref}
						onclick={() => item.href && setActive(item.href)}
					/>
				{/each}
			</Stack>
			<Box p={2} style="border-top: 1px solid var(--sb-border); flex-shrink: 0;">
				<Box color="var(--sb-text-subtle)" fontSize="12px">Built with Svelte 5 + Tailwind v4</Box>
			</Box>
		</Sidebar>

		<main class="sb-main">
			<!-- Hero -->
			<section class="sb-hero" id="getting-started">
				<div class="sb-hero__badge">Svelte 5 · Tailwind v4 · CSS Variables</div>
				<h1 class="sb-hero__title">Build faster.<br />Style smarter.</h1>
				<p class="sb-hero__sub">
					A lean, prop-driven UI library for Svelte 5. MUI-inspired API, zero class memorisation,
					full dark mode out of the box.
				</p>
				<Flex gap={2} wrap="wrap">
					<Button size="lg" color="primary" onclick={() => setActive('#setup')}>Get started</Button>
					<Button size="lg" variant="outlined" color="secondary">View on GitHub</Button>
				</Flex>
				<Box class="sb-code" mt={4}>
					<span style="color: var(--sb-text-subtle);">$</span> npm install <strong>svelbolt</strong>
				</Box>
			</section>

			<!-- Setup -->
			<section id="setup" style="margin-top: 64px;">
				<h2 class="sb-section-title">Setup</h2>
				<p class="sb-section-sub">Three steps to get svelbolt running in your SvelteKit project.</p>

				<h3 class="sb-sub-title">1. Import the theme</h3>
				<p class="sb-body-text">In your main CSS file (e.g. <code>src/routes/layout.css</code>):</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`@import 'tailwindcss';
@import 'svelbolt/theme';
@variant dark (&:where(.dark, .dark *));

html, body {
  font-family: 'Inter', sans-serif;
  background-color: var(--sb-bg);
  color: var(--sb-text);
  transition: background-color 250ms ease, color 250ms ease;
}`}</pre>
				</Box>

				<h3 class="sb-sub-title">2. Prevent flash of wrong theme</h3>
				<p class="sb-body-text">
					Add this to <code>&lt;head&gt;</code> in <code>app.html</code> before
					<code>%sveltekit.head%</code>:
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<script>
  const t = localStorage.getItem('sb-theme');
  const dark = t === 'dark' || (!t && matchMedia('(prefers-color-scheme: dark)').matches);
  const light = t === 'light';
  document.documentElement.classList.toggle('dark', dark);
  document.documentElement.classList.toggle('light', light);
<\/script>`}</pre>
				</Box>

				<h3 class="sb-sub-title">3. Wrap your layout</h3>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)">
					<pre>{`<!-- +layout.svelte -->
<script>
  import './layout.css';
  const { children } = $props();
<\/script>

<div style="min-height: 100vh; background-color: var(--sb-bg); color: var(--sb-text);">
  {@render children()}
</div>`}</pre>
				</Box>
			</section>

			<!-- Dark Mode -->
			<section id="darkmode" style="margin-top: 64px;">
				<h2 class="sb-section-title">Dark Mode</h2>
				<p class="sb-section-sub">
					CSS variables swap automatically when a <code>.dark</code> class is on
					<code>&lt;html&gt;</code>. The <code>theme</code> store manages everything.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`import { theme } from 'svelbolt';

theme.toggle()         // toggle between light and dark
theme.set('dark')      // explicitly set
theme.set('light')
theme.set('system')    // revert to OS preference
theme.reset()          // clears localStorage, reverts to system
isDark($theme)         // returns boolean`}</pre>
				</Box>
				<h3 class="sb-sub-title">Live demo</h3>
				<Flex gap={2} align="center">
					<Button color="primary" onclick={() => theme.set('light')}>☀️ Light</Button>
					<Button color="secondary" onclick={() => theme.set('dark')}>🌙 Dark</Button>
					<Button variant="outlined" color="secondary" onclick={() => theme.reset()}>System</Button>
				</Flex>
			</section>

			<!-- Theming -->
			<section id="theming" style="margin-top: 64px;">
				<h2 class="sb-section-title">Theming</h2>
				<p class="sb-section-sub">
					Override any CSS variable after importing the theme. Last definition wins.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={4}>
					<pre>{`@import 'svelbolt/theme';

:root {
  --sb-primary: #7c3aed;
  --sb-bg: #fafafa;
  --sb-radius-md: 2px;
}

:root.dark {
  --sb-bg: #0a0a0a;
  --sb-surface: #111;
}`}</pre>
				</Box>
				<h3 class="sb-sub-title">Color tokens</h3>
				<p class="sb-body-text">
					Each color has 7 variants: <code>base</code>, <code>-hover</code>, <code>-active</code>,
					<code>-subtle</code>, <code>-border</code>, <code>-text</code>, <code>-tint</code>.
				</p>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Token group</th><th>Light</th><th>Dark</th></tr></thead>
						<tbody>
							<tr><td><code>--sb-primary</code></td><td>#1976d2</td><td>#90caf9</td></tr>
							<tr><td><code>--sb-secondary</code></td><td>#9c27b0</td><td>#ce93d8</td></tr>
							<tr><td><code>--sb-error</code></td><td>#d32f2f</td><td>#f44336</td></tr>
							<tr><td><code>--sb-warning</code></td><td>#ed6c02</td><td>#ffa726</td></tr>
							<tr><td><code>--sb-success</code></td><td>#2e7d32</td><td>#66bb6a</td></tr>
							<tr><td><code>--sb-info</code></td><td>#0288d1</td><td>#29b6f6</td></tr>
						</tbody>
					</table>
				</div>
				<h3 class="sb-sub-title" style="margin-top: 20px;">Surface tokens</h3>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Token</th><th>Light</th><th>Dark</th></tr></thead>
						<tbody>
							<tr><td><code>--sb-bg</code></td><td>#ffffff</td><td>#121212</td></tr>
							<tr><td><code>--sb-surface</code></td><td>#f5f5f5</td><td>#1e1e1e</td></tr>
							<tr><td><code>--sb-surface-2</code></td><td>#eeeeee</td><td>#2c2c2c</td></tr>
							<tr><td><code>--sb-overlay</code></td><td>#ffffff</td><td>#1e1e1e</td></tr>
							<tr
								><td><code>--sb-text</code></td><td>rgba(0,0,0,0.87)</td><td
									>rgba(255,255,255,0.87)</td
								></tr
							>
							<tr
								><td><code>--sb-text-muted</code></td><td>rgba(0,0,0,0.6)</td><td
									>rgba(255,255,255,0.6)</td
								></tr
							>
							<tr
								><td><code>--sb-text-subtle</code></td><td>rgba(0,0,0,0.38)</td><td
									>rgba(255,255,255,0.38)</td
								></tr
							>
							<tr
								><td><code>--sb-border</code></td><td>rgba(0,0,0,0.12)</td><td
									>rgba(255,255,255,0.12)</td
								></tr
							>
							<tr
								><td><code>--sb-radius-sm / md / lg / full</code></td><td colspan="2"
									>2px / 4px / 8px / 9999px</td
								></tr
							>
							<tr
								><td><code>--sb-transition</code></td><td colspan="2"
									>250ms cubic-bezier(0.4, 0, 0.2, 1)</td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Spacing -->
			<section id="spacing" style="margin-top: 64px;">
				<h2 class="sb-section-title">Spacing scale</h2>
				<p class="sb-section-sub">
					All numeric spacing props use an 8px base unit. Strings pass through directly.
				</p>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Value</th><th>Result</th><th>Example</th></tr></thead>
						<tbody>
							<tr><td><code>0</code></td><td>0px</td><td><code>&lt;Box p={0}&gt;</code></td></tr>
							<tr><td><code>1</code></td><td>8px</td><td><code>&lt;Box p={1}&gt;</code></td></tr>
							<tr><td><code>2</code></td><td>16px</td><td><code>&lt;Box p={2}&gt;</code></td></tr>
							<tr><td><code>3</code></td><td>24px</td><td><code>&lt;Box p={3}&gt;</code></td></tr>
							<tr><td><code>4</code></td><td>32px</td><td><code>&lt;Box p={4}&gt;</code></td></tr>
							<tr
								><td><code>"1rem"</code></td><td>1rem</td><td><code>&lt;Box p="1rem"&gt;</code></td
								></tr
							>
							<tr
								><td><code>"auto"</code></td><td>auto</td><td><code>&lt;Box m="auto"&gt;</code></td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Box -->
			<section id="box" style="margin-top: 64px;">
				<h2 class="sb-section-title">Box</h2>
				<p class="sb-section-sub">
					General purpose layout primitive. Renders any HTML element via the <code>as</code> prop.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<Box p={2} bgcolor="var(--sb-surface)" borderRadius={1}>Hello world</Box>

<!-- Polymorphic -->
<Box as="section" display="flex" gap={2} p={3}>...</Box>

<!-- sx escape hatch -->
<Box sx={{ letterSpacing: '0.05em', textTransform: 'uppercase' }}>
  Custom styles
</Box>`}</pre>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>as</code></td><td>string</td><td
									>HTML element to render (default: div)</td
								></tr
							>
							<tr
								><td><code>m mt mr mb ml mx my</code></td><td>number | string</td><td
									>Margin (8px scale)</td
								></tr
							>
							<tr
								><td><code>p pt pr pb pl px py</code></td><td>number | string</td><td
									>Padding (8px scale)</td
								></tr
							>
							<tr><td><code>display</code></td><td>string</td><td>CSS display</td></tr>
							<tr
								><td><code>flexDirection wrap justifyContent alignItems gap</code></td><td
									>string</td
								><td>Flex props</td></tr
							>
							<tr
								><td><code>gridTemplateColumns gridTemplateRows gridColumn gridRow</code></td><td
									>string</td
								><td>Grid props</td></tr
							>
							<tr
								><td><code>width height maxWidth maxHeight minWidth minHeight</code></td><td
									>string</td
								><td>Dimensions</td></tr
							>
							<tr
								><td><code>bgcolor color</code></td><td>string</td><td>Background and text color</td
								></tr
							>
							<tr
								><td><code>border borderRadius borderColor</code></td><td>number | string</td><td
									>Border (number = Npx solid)</td
								></tr
							>
							<tr
								><td><code>position top right bottom left zIndex</code></td><td>string | number</td
								><td>Positioning</td></tr
							>
							<tr
								><td><code>overflow overflowX overflowY</code></td><td>string</td><td>Overflow</td
								></tr
							>
							<tr
								><td><code>fontSize fontWeight textAlign lineHeight</code></td><td
									>string | number</td
								><td>Typography</td></tr
							>
							<tr
								><td><code>opacity cursor boxShadow</code></td><td>string | number</td><td
									>Visual</td
								></tr
							>
							<tr
								><td><code>sx</code></td><td>Record&lt;string, any&gt;</td><td
									>Any CSS as object — escape hatch</td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Flex -->
			<section id="flex" style="margin-top: 64px;">
				<h2 class="sb-section-title">Flex</h2>
				<p class="sb-section-sub">
					Flexbox container with shorthand props. Also accepts flex item props.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<Flex justify="space-between" align="center" gap={2}>
  <span>Left</span><span>Right</span>
</Flex>

<Flex direction="column" gap={3}>
  <div>Item 1</div><div>Item 2</div>
</Flex>

<!-- As a flex item -->
<Flex flex={1} alignSelf="center">Grows to fill</Flex>`}</pre>
				</Box>
				<Box class="sb-demo" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<Flex justify="space-between" align="center" gap={2}>
						{#each ['Left', 'Center', 'Right'] as label, i}
							<Box
								bgcolor={i === 0
									? 'var(--sb-primary-subtle)'
									: i === 1
										? 'var(--sb-success-subtle)'
										: 'var(--sb-error-subtle)'}
								color={i === 0
									? 'var(--sb-primary)'
									: i === 1
										? 'var(--sb-success)'
										: 'var(--sb-error)'}
								p={1}
								borderRadius="var(--sb-radius-md)"
								fontSize="13px">{label}</Box
							>
						{/each}
					</Flex>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>direction</code></td><td>FlexDirection</td><td>row</td><td
									>row | column | row-reverse | column-reverse</td
								></tr
							>
							<tr
								><td><code>wrap</code></td><td>FlexWrap</td><td>nowrap</td><td
									>nowrap | wrap | wrap-reverse</td
								></tr
							>
							<tr
								><td><code>justify</code></td><td>FlexJustify</td><td>flex-start</td><td
									>justify-content shorthand</td
								></tr
							>
							<tr
								><td><code>align</code></td><td>FlexAlign</td><td>stretch</td><td
									>align-items shorthand</td
								></tr
							>
							<tr
								><td><code>gap rowGap columnGap</code></td><td>number | string</td><td>—</td><td
									>Gap (8px scale)</td
								></tr
							>
							<tr
								><td><code>flex flexGrow flexShrink flexBasis</code></td><td>string | number</td><td
									>—</td
								><td>Flex item props</td></tr
							>
							<tr
								><td><code>alignSelf</code></td><td>FlexAlignSelf</td><td>auto</td><td
									>align-self</td
								></tr
							>
							<tr
								><td><code>order</code></td><td>number | string</td><td>—</td><td>CSS order</td></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Stack -->
			<section id="stack" style="margin-top: 64px;">
				<h2 class="sb-section-title">Stack</h2>
				<p class="sb-section-sub">Evenly spaced children using flexbox gap.</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<Stack spacing={2}>
  <div>Item 1</div>
  <div>Item 2</div>
</Stack>

<Stack direction="row" spacing={2} align="center">
  <Button>Save</Button>
  <Button variant="outlined">Cancel</Button>
</Stack>

<Stack as="ul" spacing={1}>
  <li>One</li><li>Two</li>
</Stack>`}</pre>
				</Box>
				<Box class="sb-demo" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<Stack spacing={1}>
						{#each ['Item 1', 'Item 2', 'Item 3'] as item}
							<Box
								bgcolor="var(--sb-surface-2)"
								p={1}
								borderRadius="var(--sb-radius-md)"
								fontSize="13px"
								color="var(--sb-text-muted)">{item}</Box
							>
						{/each}
					</Stack>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>direction</code></td><td>FlexDirection</td><td>column</td><td
									>Stack direction</td
								></tr
							>
							<tr
								><td><code>spacing</code></td><td>number | string</td><td>0</td><td
									>Gap between children (8px scale)</td
								></tr
							>
							<tr><td><code>align</code></td><td>string</td><td>—</td><td>align-items</td></tr>
							<tr><td><code>justify</code></td><td>string</td><td>—</td><td>justify-content</td></tr
							>
							<tr><td><code>wrap</code></td><td>FlexWrap</td><td>nowrap</td><td>Flex wrap</td></tr>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Center -->
			<section id="center" style="margin-top: 64px;">
				<h2 class="sb-section-title">Center</h2>
				<p class="sb-section-sub">Centers children horizontally and vertically using flexbox.</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<Center height="200px">
  <p>I'm centered</p>
</Center>

<!-- Inline flex -->
<Center inline gap={1}>
  <Icon /><span>Label</span>
</Center>`}</pre>
				</Box>
				<Box class="sb-demo" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<Center height="80px" bgcolor="var(--sb-surface-2)" borderRadius="var(--sb-radius-md)">
						<Box color="var(--sb-text-muted)" fontSize="13px">Centered content</Box>
					</Center>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>inline</code></td><td>boolean</td><td>false</td><td
									>Use inline-flex instead of flex</td
								></tr
							>
							<tr
								><td><code>gap</code></td><td>number | string</td><td>—</td><td
									>Gap between children</td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- AbsoluteCenter -->
			<section id="absolutecenter" style="margin-top: 64px;">
				<h2 class="sb-section-title">AbsoluteCenter</h2>
				<p class="sb-section-sub">
					Absolutely positions content at the center of its parent. Parent must have <code
						>position: relative</code
					>.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<div style="position: relative; height: 200px;">
  <AbsoluteCenter>Dead center</AbsoluteCenter>
</div>

<AbsoluteCenter axis="horizontal">Centered horizontally</AbsoluteCenter>
<AbsoluteCenter axis="vertical">Centered vertically</AbsoluteCenter>`}</pre>
				</Box>
				<Box
					style="position: relative; height: 80px;"
					bgcolor="var(--sb-surface-2)"
					borderRadius="var(--sb-radius-md)"
					class="sb-demo"
					mb={3}
				>
					<AbsoluteCenter>
						<Box color="var(--sb-text-muted)" fontSize="13px">Dead center</Box>
					</AbsoluteCenter>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>axis</code></td><td>'both' | 'horizontal' | 'vertical'</td><td>both</td
								><td>Which axis to center on</td></tr
							>
							<tr><td><code>zIndex</code></td><td>number | string</td><td>—</td><td>z-index</td></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Button -->
			<section id="button" style="margin-top: 64px;">
				<h2 class="sb-section-title">Button</h2>
				<p class="sb-section-sub">
					MUI-style button with variants, colors, sizes, loading state, and icon slots.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<Button variant="contained" color="primary">Save</Button>
<Button variant="outlined" color="error">Delete</Button>
<Button variant="text" color="success">Learn more</Button>
<Button loading color="primary">Saving...</Button>
<Button disabled>Can't click</Button>
<Button fullWidth color="primary">Full width</Button>

<!-- As a link -->
<Button as="a" href="/dashboard" color="primary">Dashboard</Button>

<!-- With icons -->
<Button color="primary">
  {#snippet startIcon()}<svg>...</svg>{/snippet}
  Upload
</Button>`}</pre>
				</Box>
				<Box class="sb-demo" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<Stack spacing={2}>
						<Flex gap={2} wrap="wrap">
							{#each colors as color}<Button {color}>{color}</Button>{/each}
						</Flex>
						<Flex gap={2} wrap="wrap">
							{#each colors as color}<Button variant="outlined" {color}>{color}</Button>{/each}
						</Flex>
						<Flex gap={2} wrap="wrap">
							{#each colors as color}<Button variant="text" {color}>{color}</Button>{/each}
						</Flex>
						<Flex gap={2} wrap="wrap" align="center">
							<Button size="sm" color="primary">Small</Button>
							<Button size="md" color="primary">Medium</Button>
							<Button size="lg" color="primary">Large</Button>
							<Button loading color="primary">Loading</Button>
							<Button disabled color="primary">Disabled</Button>
						</Flex>
					</Stack>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>variant</code></td><td>'contained' | 'outlined' | 'text'</td><td
									>contained</td
								><td>Visual style</td></tr
							>
							<tr
								><td><code>color</code></td><td
									>'primary' | 'secondary' | 'error' | 'warning' | 'success' | 'info'</td
								><td>primary</td><td>Color token</td></tr
							>
							<tr><td><code>size</code></td><td>'sm' | 'md' | 'lg'</td><td>md</td><td>Size</td></tr>
							<tr
								><td><code>disabled</code></td><td>boolean</td><td>false</td><td>Disabled state</td
								></tr
							>
							<tr
								><td><code>loading</code></td><td>boolean</td><td>false</td><td
									>Shows spinner, disables interaction</td
								></tr
							>
							<tr
								><td><code>fullWidth</code></td><td>boolean</td><td>false</td><td
									>Stretches to container width</td
								></tr
							>
							<tr
								><td><code>as</code></td><td>string</td><td>button</td><td
									>HTML element — use 'a' for links</td
								></tr
							>
							<tr
								><td><code>startIcon</code></td><td>Snippet</td><td>—</td><td>Icon before label</td
								></tr
							>
							<tr
								><td><code>endIcon</code></td><td>Snippet</td><td>—</td><td>Icon after label</td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- AppBar -->
			<section id="appbar" style="margin-top: 64px;">
				<h2 class="sb-section-title">AppBar</h2>
				<p class="sb-section-sub">Sticky top bar with left, center, and right snippet slots.</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<AppBar>
  {#snippet left()}<strong>My App</strong>{/snippet}
  {#snippet right()}
    <button onclick={() => theme.toggle()}>🌙</button>
  {/snippet}
</AppBar>

<AppBar border={false} shadow height="64px">
  {#snippet center()}Search{/snippet}
</AppBar>`}</pre>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr><td><code>height</code></td><td>string</td><td>50px</td><td>Bar height</td></tr>
							<tr
								><td><code>bgcolor</code></td><td>string</td><td>var(--sb-surface)</td><td
									>Background color</td
								></tr
							>
							<tr
								><td><code>border</code></td><td>boolean</td><td>true</td><td>Show bottom border</td
								></tr
							>
							<tr
								><td><code>shadow</code></td><td>boolean</td><td>false</td><td>Show box shadow</td
								></tr
							>
							<tr
								><td><code>position</code></td><td>'fixed' | 'sticky' | 'static' | 'relative'</td
								><td>sticky</td><td>CSS position</td></tr
							>
							<tr><td><code>zIndex</code></td><td>number</td><td>100</td><td>z-index</td></tr>
							<tr
								><td><code>left center right children</code></td><td>Snippet</td><td>—</td><td
									>Content slots</td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Sidebar -->
			<section id="sidebar" style="margin-top: 64px;">
				<h2 class="sb-section-title">Sidebar</h2>
				<p class="sb-section-sub">
					Permanent sidebar used alongside a main content area. Supports collapsible mode.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<div style="display: flex;">
  <Sidebar width="260px">
    <nav>...</nav>
  </Sidebar>
  <main style="flex: 1;">...</main>
</div>

<!-- Collapsible -->
<Sidebar collapsed={sidebarCollapsed} width="260px" collapsedWidth="64px">
  ...
</Sidebar>`}</pre>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>width</code></td><td>string</td><td>320px</td><td>Expanded width</td></tr
							>
							<tr
								><td><code>collapsedWidth</code></td><td>string</td><td>64px</td><td
									>Width when collapsed</td
								></tr
							>
							<tr
								><td><code>collapsed</code></td><td>boolean</td><td>false</td><td
									>Collapsed state</td
								></tr
							>
							<tr
								><td><code>bgcolor</code></td><td>string</td><td>var(--sb-surface)</td><td
									>Background color</td
								></tr
							>
							<tr
								><td><code>border</code></td><td>boolean</td><td>true</td><td>Show right border</td
								></tr
							>
							<tr
								><td><code>position</code></td><td>string</td><td>sticky</td><td>CSS position</td
								></tr
							>
							<tr
								><td><code>top</code></td><td>string</td><td>0px</td><td
									>Top offset — match your AppBar height</td
								></tr
							>
							<tr><td><code>height</code></td><td>string</td><td>100vh</td><td>Height</td></tr>
							<tr><td><code>zIndex</code></td><td>number</td><td>90</td><td>z-index</td></tr>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Drawer -->
			<section id="drawer" style="margin-top: 64px;">
				<h2 class="sb-section-title">Drawer</h2>
				<p class="sb-section-sub">
					Temporary overlay panel. Slides in from left or right with backdrop. Closes on Escape key
					automatically.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<script>
  let open = $state(false);
<\/script>

<button onclick={() => open = true}>Open</button>

<Drawer bind:open>
  <nav>Mobile navigation</nav>
</Drawer>

<!-- Right side, custom width -->
<Drawer bind:open anchor="right" width="400px">
  <aside>Filters</aside>
</Drawer>

<!-- With close callback -->
<Drawer bind:open onclose={() => console.log('closed')}>
  ...
</Drawer>`}</pre>
				</Box>
				<Box class="sb-demo" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<Button color="primary" onclick={() => (drawerOpen = true)}>Open drawer demo ↗</Button>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>open</code></td><td>boolean</td><td>false</td><td>Bindable open state</td
								></tr
							>
							<tr><td><code>width</code></td><td>string</td><td>320px</td><td>Drawer width</td></tr>
							<tr
								><td><code>anchor</code></td><td>'left' | 'right'</td><td>left</td><td
									>Which side it slides from</td
								></tr
							>
							<tr
								><td><code>bgcolor</code></td><td>string</td><td>var(--sb-overlay)</td><td
									>Background color</td
								></tr
							>
							<tr><td><code>zIndex</code></td><td>number</td><td>200</td><td>z-index</td></tr>
							<tr
								><td><code>closeOnBackdrop</code></td><td>boolean</td><td>true</td><td
									>Click backdrop to close</td
								></tr
							>
							<tr
								><td><code>onclose</code></td><td>() => void</td><td>—</td><td
									>Called when drawer closes</td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Footer -->
			<section id="footer" style="margin-top: 64px;">
				<h2 class="sb-section-title">Footer</h2>
				<p class="sb-section-sub">
					Bottom bar with left, center, and right snippet slots. Mirrors the AppBar API.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<Footer>
  {#snippet left()}<span>© 2025 My App</span>{/snippet}
  {#snippet center()}<nav>Links</nav>{/snippet}
  {#snippet right()}<a href="/privacy">Privacy</a>{/snippet}
</Footer>

<!-- Sticky footer -->
<Footer position="sticky" shadow border={false}>
  {#snippet center()}Sticky footer{/snippet}
</Footer>`}</pre>
				</Box>
				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr><td><code>height</code></td><td>string</td><td>50px</td><td>Bar height</td></tr>
							<tr
								><td><code>bgcolor</code></td><td>string</td><td>var(--sb-surface)</td><td
									>Background color</td
								></tr
							>
							<tr
								><td><code>border</code></td><td>boolean</td><td>true</td><td>Show top border</td
								></tr
							>
							<tr
								><td><code>shadow</code></td><td>boolean</td><td>false</td><td>Show box shadow</td
								></tr
							>
							<tr
								><td><code>position</code></td><td>string</td><td>static</td><td>CSS position</td
								></tr
							>
							<tr><td><code>zIndex</code></td><td>number</td><td>100</td><td>z-index</td></tr>
							<tr
								><td><code>left center right children</code></td><td>Snippet</td><td>—</td><td
									>Content slots</td
								></tr
							>
						</tbody>
					</table>
				</div>
			</section>

			<!-- NavItem -->
			<section id="navitem" style="margin-top: 64px; margin-bottom: 64px;">
				<h2 class="sb-section-title">NavItem</h2>
				<p class="sb-section-sub">
					Collapsible navigation item with icon support, active state, and one level of child links.
					Best used inside Sidebar or Drawer.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<script>
  import { page } from '$app/stores';
<\/script>

<!-- Simple link — active driven by current route -->
<NavItem
  label="Dashboard"
  icon="🏠"
  href="/dashboard"
  activeHref={$page.url.pathname}
/>

<!-- Collapsible with children -->
<NavItem
  label="Components"
  icon="🧩"
  activeHref={$page.url.pathname}
  children={[
    { label: 'Button', href: '/docs/button', icon: '◉' },
    { label: 'NavItem', href: '/docs/navitem', icon: '≡' },
  ]}
/>

<!-- SVG icon via snippet -->
<NavItem label="Settings" href="/settings" activeHref={$page.url.pathname}>
  {#snippet icon()}
    <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
      <path d="M12 15a3 3 0 100-6 3 3 0 000 6z"/>
    </svg>
  {/snippet}
</NavItem>`}</pre>
				</Box>

				<h3 class="sb-sub-title">Active state with SvelteKit routing</h3>
				<p class="sb-body-text">
					Pass <code>$page.url.pathname</code> as <code>activeHref</code> — updates automatically on every
					route change. No manual tracking needed.
				</p>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)" mb={3}>
					<pre>{`<script>
  import { page } from '$app/stores';
  import { NavItem } from 'svelbolt';
<\/script>

{#each navItems as item}
  <NavItem
    label={item.label}
    icon={item.icon}
    href={item.href}
    children={item.children ?? []}
    activeHref={$page.url.pathname}
  />
{/each}`}</pre>
				</Box>

				<h3 class="sb-sub-title">Live demo</h3>
				<Box
					bgcolor="var(--sb-surface)"
					border={1}
					borderColor="var(--sb-border)"
					borderRadius="var(--sb-radius-lg)"
					p={2}
					width="260px"
					mb={3}
				>
					<Stack spacing={0}>
						<NavItem
							label="Getting Started"
							icon="⚡"
							href="#getting-started"
							activeHref="#getting-started"
						/>
						<NavItem
							label="Components"
							icon="🧩"
							activeHref="#button"
							children={[
								{ label: 'Button', href: '#button', icon: '◉' },
								{ label: 'AppBar', href: '#appbar', icon: '▬' },
								{ label: 'NavItem', href: '#navitem', icon: '≡' }
							]}
						/>
						<NavItem label="Theming" icon="🎨" href="#theming" activeHref="" />
					</Stack>
				</Box>

				<div class="sb-table-wrap">
					<table class="sb-table">
						<thead><tr><th>Prop</th><th>Type</th><th>Default</th><th>Description</th></tr></thead>
						<tbody>
							<tr
								><td><code>label</code></td><td>string</td><td>—</td><td
									><strong>Required.</strong> Display text</td
								></tr
							>
							<tr
								><td><code>href</code></td><td>string</td><td>—</td><td
									>Link target. Omit if item has children</td
								></tr
							>
							<tr
								><td><code>icon</code></td><td>Snippet | string</td><td>—</td><td
									>Emoji string or SVG snippet</td
								></tr
							>
							<tr
								><td><code>children</code></td><td>NavChild[]</td><td>[]</td><td
									>Child links — one level deep</td
								></tr
							>
							<tr
								><td><code>activeHref</code></td><td>string</td><td>''</td><td
									>Current route. Use <code>$page.url.pathname</code></td
								></tr
							>
							<tr
								><td><code>active</code></td><td>boolean</td><td>false</td><td
									>Force active state manually</td
								></tr
							>
							<tr
								><td><code>onclick</code></td><td>() => void</td><td>—</td><td
									>Called when parent row is clicked</td
								></tr
							>
						</tbody>
					</table>
				</div>

				<h3 class="sb-sub-title" style="margin-top: 24px;">NavChild type</h3>
				<Box class="sb-code-block" p={3} borderRadius="var(--sb-radius-lg)">
					<pre>{`interface NavChild {
  label: string;   // Display text
  href:  string;   // Link target
  icon?: string;   // Optional emoji icon
}`}</pre>
				</Box>
			</section>
		</main>
	</div>

	<Footer>
		{#snippet left()}
			<Flex align="center" gap={1}>
				<span>⚡</span>
				<span style="font-weight: 600;">svelbolt</span>
			</Flex>
		{/snippet}
		{#snippet center()}
			<span style="color: var(--sb-text-subtle); font-size: 12px;"
				>MIT License · Built for Svelte 5</span
			>
		{/snippet}
		{#snippet right()}
			<a
				href="https://github.com/yourusername/svelbolt"
				style="color: var(--sb-text-muted); font-size: 12px; text-decoration: none;">GitHub →</a
			>
		{/snippet}
	</Footer>
</div>

<style>
	:global(body) {
		margin: 0;
		font-family: 'Inter', system-ui, sans-serif;
	}

	.sb-shell {
		display: flex;
		flex-direction: column;
		min-height: 100vh;
	}
	.sb-body {
		display: flex;
		flex: 1;
	}
	.sb-main {
		flex: 1;
		padding: 40px 48px;
		max-width: 860px;
		box-sizing: border-box;
		overflow-x: hidden;
	}

	.sb-logo-text {
		font-weight: 700;
		font-size: 1.1rem;
		letter-spacing: -0.03em;
		color: var(--sb-text);
	}

	.sb-icon-btn {
		background: none;
		border: none;
		cursor: pointer;
		color: var(--sb-text-muted);
		padding: 6px;
		border-radius: var(--sb-radius-md);
		display: inline-flex;
		align-items: center;
		transition:
			background-color var(--sb-transition),
			color var(--sb-transition);
	}
	.sb-icon-btn:hover {
		background-color: var(--sb-primary-tint);
		color: var(--sb-primary);
	}

	.sb-hero {
		padding-top: 48px;
	}
	.sb-hero__badge {
		display: inline-block;
		font-size: 12px;
		font-weight: 500;
		color: var(--sb-primary);
		background-color: var(--sb-primary-subtle);
		border: 1px solid var(--sb-primary-border);
		padding: 4px 10px;
		border-radius: var(--sb-radius-full);
		margin-bottom: 20px;
		letter-spacing: 0.02em;
	}
	.sb-hero__title {
		font-size: clamp(2rem, 5vw, 3.5rem);
		font-weight: 700;
		line-height: 1.1;
		letter-spacing: -0.04em;
		color: var(--sb-text);
		margin: 0 0 16px;
	}
	.sb-hero__sub {
		font-size: 1.05rem;
		color: var(--sb-text-muted);
		line-height: 1.65;
		max-width: 520px;
		margin: 0 0 32px;
	}

	.sb-section-title {
		font-size: 1.5rem;
		font-weight: 700;
		letter-spacing: -0.03em;
		color: var(--sb-text);
		margin: 0 0 8px;
	}
	.sb-section-sub {
		color: var(--sb-text-muted);
		font-size: 0.95rem;
		margin: 0 0 24px;
		line-height: 1.6;
	}
	.sb-sub-title {
		font-size: 1.05rem;
		font-weight: 600;
		color: var(--sb-text);
		margin: 24px 0 8px;
	}
	.sb-body-text {
		color: var(--sb-text-muted);
		font-size: 0.9rem;
		line-height: 1.6;
		margin: 0 0 12px;
	}

	code {
		font-family: 'JetBrains Mono', 'Fira Code', monospace;
		font-size: 0.82em;
		background-color: var(--sb-surface-2);
		padding: 2px 5px;
		border-radius: var(--sb-radius-sm);
		color: var(--sb-primary);
	}

	:global(.sb-code) {
		display: inline-block;
		background-color: var(--sb-surface-2);
		border: 1px solid var(--sb-border);
		border-radius: var(--sb-radius-md);
		padding: 10px 16px;
		font-family: 'JetBrains Mono', 'Fira Code', monospace;
		font-size: 0.875rem;
		color: var(--sb-text);
	}
	:global(.sb-code-block) {
		background-color: var(--sb-surface);
		border: 1px solid var(--sb-border);
	}
	:global(.sb-code-block pre) {
		margin: 0;
		font-family: 'JetBrains Mono', 'Fira Code', monospace;
		font-size: 0.825rem;
		color: var(--sb-text);
		line-height: 1.7;
		overflow-x: auto;
	}

	.sb-demo {
		background-color: var(--sb-surface);
		border: 1px solid var(--sb-border);
	}

	.sb-table-wrap {
		overflow-x: auto;
		border-radius: var(--sb-radius-lg);
		border: 1px solid var(--sb-border);
	}
	.sb-table {
		width: 100%;
		border-collapse: collapse;
		font-size: 0.85rem;
	}
	.sb-table th {
		background-color: var(--sb-surface);
		color: var(--sb-text-muted);
		font-weight: 600;
		text-align: left;
		padding: 10px 14px;
		border-bottom: 1px solid var(--sb-border);
		white-space: nowrap;
	}
	.sb-table td {
		padding: 9px 14px;
		border-bottom: 1px solid var(--sb-border);
		color: var(--sb-text);
		vertical-align: top;
	}
	.sb-table tr:last-child td {
		border-bottom: none;
	}
	.sb-table tr:hover td {
		background-color: var(--sb-surface);
	}

	:global(.sb-card) {
		background-color: var(--sb-surface);
		border: 1px solid var(--sb-border);
		transition:
			border-color var(--sb-transition),
			box-shadow var(--sb-transition);
	}
	:global(.sb-card:hover) {
		border-color: var(--sb-primary-border);
		box-shadow: var(--sb-shadow-sm);
	}

	.sb-mobile-only {
		display: none;
	}
	:global(.sb-desktop-only) {
		display: flex !important;
	}

	@media (max-width: 768px) {
		.sb-mobile-only {
			display: inline-flex;
		}
		:global(.sb-desktop-only) {
			display: none !important;
		}
		.sb-main {
			padding: 24px 20px;
		}
	}
</style>
