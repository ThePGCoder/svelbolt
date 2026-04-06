<script lang="ts">
	import type { Snippet } from 'svelte';

	interface Props {
		open?: boolean;
		width?: string;
		anchor?: 'left' | 'right';
		bgcolor?: string;
		zIndex?: number;
		closeOnBackdrop?: boolean;
		class?: string;
		children?: Snippet;
		onclose?: () => void;
		[key: string]: unknown;
	}

	let {
		open = $bindable(false),
		width = '320px',
		anchor = 'left',
		bgcolor,
		zIndex = 200,
		closeOnBackdrop = true,
		class: className = '',
		children,
		onclose,
		...rest
	}: Props = $props();

	function handleBackdrop() {
		if (closeOnBackdrop) {
			open = false;
			onclose?.();
		}
	}

	function handleKeydown(e: KeyboardEvent) {
		if (e.key === 'Escape') {
			open = false;
			onclose?.();
		}
	}
</script>

<svelte:window onkeydown={handleKeydown} />

<!-- Backdrop -->
<div
	class="sb-drawer__backdrop"
	class:sb-drawer__backdrop--visible={open}
	style="z-index: {zIndex - 1};"
	onclick={handleBackdrop}
	aria-hidden="true"
></div>

<!-- Drawer panel -->
<div
	class="sb-drawer {className}"
	class:sb-drawer--open={open}
	class:sb-drawer--right={anchor === 'right'}
	style="
		width: {width};
		background-color: {bgcolor ?? 'var(--sb-overlay)'};
		z-index: {zIndex};
		{anchor === 'left' ? 'left: 0;' : 'right: 0;'}
	"
	role="dialog"
	aria-modal="true"
	{...rest}
>
	<div class="sb-drawer__inner">
		{@render children?.()}
	</div>
</div>

<style>
	.sb-drawer__backdrop {
		position: fixed;
		inset: 0;
		background-color: rgba(0, 0, 0, 0.5);
		opacity: 0;
		pointer-events: none;
		transition: opacity var(--sb-transition, 250ms ease);
	}

	.sb-drawer__backdrop--visible {
		opacity: 1;
		pointer-events: all;
	}

	.sb-drawer {
		position: fixed;
		top: 0;
		height: 100vh;
		display: flex;
		flex-direction: column;
		box-shadow: var(--sb-shadow-lg);
		color: var(--sb-text);
		transform: translateX(-100%);
		transition:
			transform var(--sb-transition, 250ms ease),
			background-color var(--sb-transition, 250ms ease);
		box-sizing: border-box;
		overflow: hidden;
	}

	.sb-drawer--right {
		transform: translateX(100%);
	}

	.sb-drawer--open {
		transform: translateX(0);
	}

	.sb-drawer__inner {
		display: flex;
		flex-direction: column;
		height: 100%;
		overflow-y: auto;
		overflow-x: hidden;
	}
</style>
