<script lang="ts">
	import type { Snippet } from 'svelte';
	import { slide } from 'svelte/transition';

	interface NavChild {
		label: string;
		href: string;
		icon?: string;
	}

	interface Props {
		label: string;
		href?: string;
		icon?: Snippet | string;
		children?: NavChild[];
		active?: boolean;
		activeHref?: string;
		onclick?: () => void;
		class?: string;
	}

	let {
		label,
		href,
		icon,
		children = [],
		active = false,
		activeHref = '',
		onclick,
		class: className = ''
	}: Props = $props();

	let open = $state(active || children.some((c) => c.href === activeHref));

	const hasChildren = $derived(children.length > 0);
	const isActive = $derived(active || href === activeHref);
	const isChildActive = $derived(children.some((c) => c.href === activeHref));

	function handleClick() {
		if (hasChildren) {
			open = !open;
		}
		onclick?.();
	}
</script>

<div class="sb-navitem {className}">
	<!-- Parent row -->
	{#if href && !hasChildren}
		<a {href} class="sb-navitem__row" class:sb-navitem__row--active={isActive}>
			{#if icon}
				<span class="sb-navitem__icon">
					{#if typeof icon === 'string'}
						{icon}
					{:else}
						{@render icon()}
					{/if}
				</span>
			{/if}
			<span class="sb-navitem__label">{label}</span>
		</a>
	{:else}
		<button
			class="sb-navitem__row"
			class:sb-navitem__row--active={isChildActive && !open}
			class:sb-navitem__row--parent-open={open}
			onclick={handleClick}
		>
			{#if icon}
				<span class="sb-navitem__icon">
					{#if typeof icon === 'string'}
						{icon}
					{:else}
						{@render icon()}
					{/if}
				</span>
			{/if}
			<span class="sb-navitem__label">{label}</span>
			{#if hasChildren}
				<span class="sb-navitem__chevron" class:sb-navitem__chevron--open={open}>
					<svg width="12" height="12" viewBox="0 0 12 12" fill="none">
						<path
							d="M2 4L6 8L10 4"
							stroke="currentColor"
							stroke-width="1.5"
							stroke-linecap="round"
							stroke-linejoin="round"
						/>
					</svg>
				</span>
			{/if}
		</button>
	{/if}

	<!-- Children -->
	{#if hasChildren && open}
		<div class="sb-navitem__children" transition:slide={{ duration: 200 }}>
			{#each children as child}
				<a
					href={child.href}
					class="sb-navitem__child"
					class:sb-navitem__child--active={child.href === activeHref}
				>
					{#if child.icon}
						<span class="sb-navitem__icon sb-navitem__icon--sm">{child.icon}</span>
					{/if}
					<span class="sb-navitem__label">{child.label}</span>
				</a>
			{/each}
		</div>
	{/if}
</div>

<style>
	.sb-navitem {
		width: 100%;
		padding: 0 8px;
		box-sizing: border-box;
	}

	/* ─── Row (shared between anchor and button) ─── */
	.sb-navitem__row {
		display: flex;
		align-items: center;
		gap: 10px;
		width: 100%;
		padding: 7px 10px;
		border-radius: 4px;
		color: var(--sb-text-muted);
		text-decoration: none;
		font-size: 0.875rem;
		font-weight: 500;
		border: none;
		background: transparent;
		cursor: pointer;
		text-align: left;
		box-sizing: border-box;
		margin-bottom: 3px;
		transition:
			background-color var(--sb-transition, 250ms ease),
			color var(--sb-transition, 250ms ease);
	}

	.sb-navitem__row:hover {
		background-color: var(--sb-primary-tint);
		color: var(--sb-primary);
	}

	.sb-navitem__row--active {
		background-color: var(--sb-primary-subtle);
		color: var(--sb-primary);
		font-weight: 600;
	}

	.sb-navitem__row--parent-open {
		color: var(--sb-text);
	}

	/* ─── Icon ─── */
	.sb-navitem__icon {
		display: inline-flex;
		align-items: center;
		justify-content: center;
		font-size: 15px;
		flex-shrink: 0;
		width: 20px;
	}

	.sb-navitem__icon--sm {
		font-size: 11px;
		width: 14px;
	}

	/* ─── Label ─── */
	.sb-navitem__label {
		flex: 1;
		white-space: nowrap;
		overflow: hidden;
		text-overflow: ellipsis;
	}

	/* ─── Chevron ─── */
	.sb-navitem__chevron {
		display: inline-flex;
		align-items: center;
		color: var(--sb-text-subtle);
		transition: transform var(--sb-transition, 250ms ease);
		flex-shrink: 0;
	}

	.sb-navitem__chevron--open {
		transform: rotate(180deg);
	}

	/* ─── Children ─── */
	.sb-navitem__children {
		display: flex;
		flex-direction: column;
		gap: 1px;
		padding: 2px 0 4px 20px;
		margin-top: 0;
	}

	.sb-navitem__child {
		display: flex;
		align-items: center;
		gap: 8px;
		padding: 5px 10px;
		border-radius: 4px;
		color: var(--sb-text-muted);
		text-decoration: none;
		font-size: 0.8rem;
		font-weight: 400;
		transition:
			background-color var(--sb-transition, 250ms ease),
			color var(--sb-transition, 250ms ease);
	}

	.sb-navitem__child:hover {
		background-color: var(--sb-primary-tint);
		color: var(--sb-primary);
	}

	.sb-navitem__child--active {
		background-color: var(--sb-primary-subtle);
		color: var(--sb-primary);
		font-weight: 600;
	}
</style>
