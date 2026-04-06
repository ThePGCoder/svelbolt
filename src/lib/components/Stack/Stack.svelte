<script lang="ts">
	import {
		buildStyleString,
		buildSpacingStyles,
		buildDimensionStyles,
		getSpacing
	} from '../../utils/styles.js';
	import type {
		SpacingValue,
		FlexAlign,
		FlexJustify,
		FlexDirection,
		FlexWrap,
		SxProp
	} from '../../types/index.js';

	interface Props {
		// Element
		as?: string;
		class?: string;

		// Stack-specific
		direction?: FlexDirection;
		spacing?: SpacingValue;
		align?: FlexAlign | string;
		justify?: FlexJustify | string;
		wrap?: FlexWrap;

		/**
		 * Optional divider snippet rendered between each child.
		 * Usage: {#snippet divider()}<hr />{/snippet}
		 */
		divider?: import('svelte').Snippet;
		children?: import('svelte').Snippet;

		// Spacing
		m?: SpacingValue;
		mt?: SpacingValue;
		mr?: SpacingValue;
		mb?: SpacingValue;
		ml?: SpacingValue;
		mx?: SpacingValue;
		my?: SpacingValue;
		p?: SpacingValue;
		pt?: SpacingValue;
		pr?: SpacingValue;
		pb?: SpacingValue;
		pl?: SpacingValue;
		px?: SpacingValue;
		py?: SpacingValue;

		// Dimensions
		width?: string;
		height?: string;
		maxWidth?: string;
		maxHeight?: string;
		minWidth?: string;
		minHeight?: string;

		// Colors
		bgcolor?: string;
		color?: string;

		// Escape hatch
		sx?: SxProp;

		// Passthrough
		[key: string]: unknown;
	}

	let {
		as = 'div',
		class: className = '',
		direction = 'column',
		spacing = 0,
		align = '',
		justify = '',
		wrap = 'nowrap',
		divider,
		children,
		m,
		mt,
		mr,
		mb,
		ml,
		mx,
		my,
		p,
		pt,
		pr,
		pb,
		pl,
		px,
		py,
		width = '',
		height = '',
		maxWidth = '',
		maxHeight = '',
		minWidth = '',
		minHeight = '',
		bgcolor = '',
		color = '',
		sx = {},
		...rest
	}: Props = $props();

	const styleString = $derived(
		buildStyleString({
			display: 'flex',
			flexDirection: direction,
			flexWrap: wrap,
			gap: getSpacing(spacing),
			alignItems: align,
			justifyContent: justify,
			...buildSpacingStyles({ m, mt, mr, mb, ml, mx, my, p, pt, pr, pb, pl, px, py }),
			...buildDimensionStyles({ width, height, maxWidth, maxHeight, minWidth, minHeight }),
			backgroundColor: bgcolor,
			color,
			...sx
		})
	);
</script>

<svelte:element this={as} class={className} style={styleString} {...rest}>
	{@render children?.()}
</svelte:element>
