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
		position = 'static',
		zIndex = 100,
		class: className = '',
		left,
		center,
		right,
		children,
		...rest
	}: Props = $props();
</script>

<footer
	class="sb-footer {className}"
	class:sb-footer--border={border}
	class:sb-footer--shadow={shadow}
	style="height: {height}; background-color: {bgcolor ??
		'var(--sb-surface)'}; position: {position}; z-index: {zIndex};"
	{...rest}
>
	{#if left || center || right}
		<div class="sb-footer__left">
			{@render left?.()}
		</div>
		<div class="sb-footer__center">
			{@render center?.()}
		</div>
		<div class="sb-footer__right">
			{@render right?.()}
		</div>
	{:else}
		{@render children?.()}
	{/if}
</footer>

<style>
	.sb-footer {
		width: 100%;
		display: flex;
		align-items: center;
		padding: 0 16px;
		box-sizing: border-box;
		color: var(--sb-text-muted);
		font-size: 0.875rem;
		transition: background-color var(--sb-transition, 250ms ease);
	}

	.sb-footer--border {
		border-top: 1px solid var(--sb-border);
	}

	.sb-footer--shadow {
		box-shadow: var(--sb-shadow-sm);
	}

	.sb-footer__left {
		display: flex;
		align-items: center;
		gap: 8px;
		flex: 1;
		justify-content: flex-start;
	}

	.sb-footer__center {
		display: flex;
		align-items: center;
		gap: 8px;
		flex: 1;
		justify-content: center;
	}

	.sb-footer__right {
		display: flex;
		align-items: center;
		gap: 8px;
		flex: 1;
		justify-content: flex-end;
	}
</style>
