<script lang="ts">
	import type { Snippet } from 'svelte';

	interface Props {
		width?: string;
		collapsedWidth?: string;
		collapsed?: boolean;
		bgcolor?: string;
		border?: boolean;
		position?: 'fixed' | 'sticky' | 'relative' | 'static';
		top?: string;
		height?: string;
		zIndex?: number;
		class?: string;
		children?: Snippet;
		[key: string]: unknown;
	}

	let {
		width = '320px',
		collapsedWidth = '64px',
		collapsed = false,
		bgcolor,
		border = true,
		position = 'sticky',
		top = '0px',
		height = '100vh',
		zIndex = 90,
		class: className = '',
		children,
		...rest
	}: Props = $props();

	const currentWidth = $derived(collapsed ? collapsedWidth : width);
</script>

<aside
	class="sb-sidebar {className}"
	class:sb-sidebar--border={border}
	class:sb-sidebar--collapsed={collapsed}
	style="
		width: {currentWidth};
		min-width: {currentWidth};
		background-color: {bgcolor ?? 'var(--sb-surface)'};
		position: {position};
		top: {top};
		height: {height};
		z-index: {zIndex};
	"
	{...rest}
>
	<div class="sb-sidebar__inner">
		{@render children?.()}
	</div>
</aside>

<style>
	.sb-sidebar {
		display: flex;
		flex-direction: column;
		overflow: hidden;
		box-sizing: border-box;
		color: var(--sb-text);
		transition:
			width var(--sb-transition, 250ms ease),
			min-width var(--sb-transition, 250ms ease),
			background-color var(--sb-transition, 250ms ease);
		flex-shrink: 0;
	}

	.sb-sidebar--border {
		border-right: 1px solid var(--sb-border);
	}

	.sb-sidebar__inner {
		display: flex;
		flex-direction: column;
		height: 100%;
		overflow-y: auto;
		overflow-x: hidden;
	}
</style>
