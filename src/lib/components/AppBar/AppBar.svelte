<script lang="ts">
	import type { Snippet } from 'svelte';

	interface Props {
		height?: string;
		bgcolor?: string;
		border?: boolean;
		shadow?: boolean;
		position?: 'fixed' | 'sticky' | 'static' | 'relative';
		zIndex?: number;
		class?: string;
		left?: Snippet;
		center?: Snippet;
		right?: Snippet;
		children?: Snippet;
		[key: string]: unknown;
	}

	let {
		height = '50px',
		bgcolor,
		border = true,
		shadow = false,
		position = 'sticky',
		zIndex = 100,
		class: className = '',
		left,
		center,
		right,
		children,
		...rest
	}: Props = $props();
</script>

<header
	class="sb-appbar {className}"
	class:sb-appbar--border={border}
	class:sb-appbar--shadow={shadow}
	style="height: {height}; background-color: {bgcolor ??
		'var(--sb-surface)'}; position: {position}; top: 0; z-index: {zIndex};"
	{...rest}
>
	{#if left || center || right}
		<div class="sb-appbar__left">
			{@render left?.()}
		</div>
		<div class="sb-appbar__center">
			{@render center?.()}
		</div>
		<div class="sb-appbar__right">
			{@render right?.()}
		</div>
	{:else}
		{@render children?.()}
	{/if}
</header>

<style>
	.sb-appbar {
		width: 100%;
		display: flex;
		align-items: center;
		padding: 0 16px;
		box-sizing: border-box;
		color: var(--sb-text);
		transition:
			background-color var(--sb-transition, 250ms ease),
			box-shadow var(--sb-transition, 250ms ease);
	}

	.sb-appbar--border {
		border-bottom: 1px solid var(--sb-border);
	}

	.sb-appbar--shadow {
		box-shadow: var(--sb-shadow-sm);
	}

	.sb-appbar__left {
		display: flex;
		align-items: center;
		gap: 8px;
		flex: 1;
		justify-content: flex-start;
	}

	.sb-appbar__center {
		display: flex;
		align-items: center;
		gap: 8px;
		flex: 1;
		justify-content: center;
	}

	.sb-appbar__right {
		display: flex;
		align-items: center;
		gap: 8px;
		flex: 1;
		justify-content: flex-end;
	}
</style>
