<script lang="ts">
	import type { Snippet } from 'svelte';

	type Variant = 'contained' | 'outlined' | 'text';
	type Color = 'primary' | 'secondary' | 'error' | 'warning' | 'success' | 'info';
	type Size = 'sm' | 'md' | 'lg';

	interface Props {
		variant?: Variant;
		color?: Color;
		size?: Size;
		disabled?: boolean;
		loading?: boolean;
		fullWidth?: boolean;
		as?: string;
		class?: string;
		startIcon?: Snippet;
		endIcon?: Snippet;
		children?: Snippet;
		[key: string]: unknown;
	}

	let {
		variant = 'contained',
		color = 'primary',
		size = 'md',
		disabled = false,
		loading = false,
		fullWidth = false,
		as = 'button',
		class: className = '',
		startIcon,
		endIcon,
		children,
		...rest
	}: Props = $props();

	const sizes: Record<Size, string> = {
		sm: 'sb-btn--sm',
		md: 'sb-btn--md',
		lg: 'sb-btn--lg'
	};

	const spinnerSizes: Record<Size, string> = {
		sm: 'sb-btn__spinner--sm',
		md: 'sb-btn__spinner--md',
		lg: 'sb-btn__spinner--lg'
	};

	const isDisabled = $derived(disabled || loading);

	const classes = $derived(
		[
			'sb-btn',
			`sb-btn--${variant}`,
			`sb-btn--${color}`,
			sizes[size],
			fullWidth ? 'sb-btn--full' : '',
			isDisabled ? 'sb-btn--disabled' : '',
			className
		]
			.filter(Boolean)
			.join(' ')
	);
</script>

<svelte:element
	this={as}
	class={classes}
	aria-disabled={isDisabled}
	aria-busy={loading}
	{...as === 'button' ? { disabled: isDisabled } : {}}
	{...rest}
>
	{#if loading}
		<span class="sb-btn__spinner {spinnerSizes[size]}" aria-hidden="true"></span>
	{:else if startIcon}
		<span class="sb-btn__icon" aria-hidden="true">{@render startIcon()}</span>
	{/if}

	{#if children}
		{@render children()}
	{/if}

	{#if endIcon && !loading}
		<span class="sb-btn__icon" aria-hidden="true">{@render endIcon()}</span>
	{/if}
</svelte:element>

<style>
	.sb-btn {
		display: inline-flex;
		align-items: center;
		justify-content: center;
		font-weight: 500;
		border-radius: var(--sb-radius-md, 8px);
		border: 1px solid transparent;
		cursor: pointer;
		transition:
			background-color var(--sb-transition, 150ms ease),
			color var(--sb-transition, 150ms ease),
			border-color var(--sb-transition, 150ms ease),
			box-shadow var(--sb-transition, 150ms ease);
		outline: none;
		text-decoration: none;
		white-space: nowrap;
		user-select: none;
		font-family: inherit;
		line-height: 1.5;
	}

	.sb-btn:focus-visible {
		box-shadow: 0 0 0 3px var(--sb-focus-ring, var(--sb-primary-tint, #2563eb1a));
	}

	/* ─── Sizes ─── */
	.sb-btn--sm {
		padding: 6px 12px;
		font-size: 0.75rem;
		gap: 6px;
	}
	.sb-btn--md {
		padding: 8px 16px;
		font-size: 0.875rem;
		gap: 8px;
	}
	.sb-btn--lg {
		padding: 12px 24px;
		font-size: 1rem;
		gap: 10px;
	}
	.sb-btn--full {
		width: 100%;
	}

	/* ─── Contained ─── */
	.sb-btn--contained {
		background-color: var(--sb-color);
		color: var(--sb-color-text);
		border-color: var(--sb-color);
	}
	.sb-btn--contained:hover:not(.sb-btn--disabled) {
		background-color: var(--sb-color-hover);
		border-color: var(--sb-color-hover);
	}
	.sb-btn--contained:active:not(.sb-btn--disabled) {
		background-color: var(--sb-color-active);
		border-color: var(--sb-color-active);
	}

	/* ─── Outlined ─── */
	.sb-btn--outlined {
		background-color: transparent;
		color: var(--sb-color);
		border-color: var(--sb-color-border);
	}
	.sb-btn--outlined:hover:not(.sb-btn--disabled) {
		background-color: var(--sb-color-tint);
	}
	.sb-btn--outlined:active:not(.sb-btn--disabled) {
		background-color: var(--sb-color-subtle);
	}

	/* ─── Text ─── */
	.sb-btn--text {
		background-color: transparent;
		color: var(--sb-color);
		border-color: transparent;
	}
	.sb-btn--text:hover:not(.sb-btn--disabled) {
		background-color: var(--sb-color-tint);
	}
	.sb-btn--text:active:not(.sb-btn--disabled) {
		background-color: var(--sb-color-subtle);
	}

	/* ─── Color tokens ─── */
	.sb-btn--primary {
		--sb-color: var(--sb-primary, #2563eb);
		--sb-color-hover: var(--sb-primary-hover, #1d4ed8);
		--sb-color-active: var(--sb-primary-active, #1e40af);
		--sb-color-subtle: var(--sb-primary-subtle, #eff6ff);
		--sb-color-border: var(--sb-primary, #2563eb);
		--sb-color-text: var(--sb-primary-text, #ffffff);
		--sb-color-tint: var(--sb-primary-tint, #2563eb1a);
		--sb-focus-ring: var(--sb-primary-tint, #2563eb1a);
	}
	.sb-btn--secondary {
		--sb-color: var(--sb-secondary, #6b7280);
		--sb-color-hover: var(--sb-secondary-hover, #4b5563);
		--sb-color-active: var(--sb-secondary-active, #374151);
		--sb-color-subtle: var(--sb-secondary-subtle, #f9fafb);
		--sb-color-border: var(--sb-secondary, #6b7280);
		--sb-color-text: var(--sb-secondary-text, #ffffff);
		--sb-color-tint: var(--sb-secondary-tint, #6b72801a);
		--sb-focus-ring: var(--sb-secondary-tint, #6b72801a);
	}
	.sb-btn--error {
		--sb-color: var(--sb-error, #dc2626);
		--sb-color-hover: var(--sb-error-hover, #b91c1c);
		--sb-color-active: var(--sb-error-active, #991b1b);
		--sb-color-subtle: var(--sb-error-subtle, #fef2f2);
		--sb-color-border: var(--sb-error, #dc2626);
		--sb-color-text: var(--sb-error-text, #ffffff);
		--sb-color-tint: var(--sb-error-tint, #dc26261a);
		--sb-focus-ring: var(--sb-error-tint, #dc26261a);
	}
	.sb-btn--warning {
		--sb-color: var(--sb-warning, #d97706);
		--sb-color-hover: var(--sb-warning-hover, #b45309);
		--sb-color-active: var(--sb-warning-active, #92400e);
		--sb-color-subtle: var(--sb-warning-subtle, #fffbeb);
		--sb-color-border: var(--sb-warning, #d97706);
		--sb-color-text: var(--sb-warning-text, #ffffff);
		--sb-color-tint: var(--sb-warning-tint, #d977061a);
		--sb-focus-ring: var(--sb-warning-tint, #d977061a);
	}
	.sb-btn--success {
		--sb-color: var(--sb-success, #16a34a);
		--sb-color-hover: var(--sb-success-hover, #15803d);
		--sb-color-active: var(--sb-success-active, #166534);
		--sb-color-subtle: var(--sb-success-subtle, #f0fdf4);
		--sb-color-border: var(--sb-success, #16a34a);
		--sb-color-text: var(--sb-success-text, #ffffff);
		--sb-color-tint: var(--sb-success-tint, #16a34a1a);
		--sb-focus-ring: var(--sb-success-tint, #16a34a1a);
	}
	.sb-btn--info {
		--sb-color: var(--sb-info, #0284c7);
		--sb-color-hover: var(--sb-info-hover, #0369a1);
		--sb-color-active: var(--sb-info-active, #075985);
		--sb-color-subtle: var(--sb-info-subtle, #f0f9ff);
		--sb-color-border: var(--sb-info, #0284c7);
		--sb-color-text: var(--sb-info-text, #ffffff);
		--sb-color-tint: var(--sb-info-tint, #0284c71a);
		--sb-focus-ring: var(--sb-info-tint, #0284c71a);
	}

	/* ─── Disabled ─── */
	.sb-btn--disabled {
		opacity: 0.5;
		cursor: not-allowed;
		pointer-events: none;
	}

	/* ─── Spinner ─── */
	.sb-btn__spinner {
		display: inline-block;
		border-radius: 50%;
		border: 2px solid currentColor;
		border-top-color: transparent;
		animation: sb-spin 0.6s linear infinite;
		flex-shrink: 0;
	}
	.sb-btn__spinner--sm {
		width: 12px;
		height: 12px;
	}
	.sb-btn__spinner--md {
		width: 16px;
		height: 16px;
	}
	.sb-btn__spinner--lg {
		width: 20px;
		height: 20px;
	}

	@keyframes sb-spin {
		to {
			transform: rotate(360deg);
		}
	}

	/* ─── Icon wrapper ─── */
	.sb-btn__icon {
		display: inline-flex;
		align-items: center;
		flex-shrink: 0;
	}
</style>
