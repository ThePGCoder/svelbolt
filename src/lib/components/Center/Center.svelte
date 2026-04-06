<script lang="ts">
	import {
		buildStyleString,
		buildSpacingStyles,
		buildDimensionStyles,
		getBorder,
		getBorderRadius,
		getSpacing
	} from '../../utils/styles.js';
	import type { SpacingValue, SxProp } from '../../types/index.js';

	interface Props {
		// Element
		as?: string;
		class?: string;

		// Center-specific
		inline?: boolean;
		gap?: SpacingValue;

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

		// Border
		border?: SpacingValue;
		borderRadius?: SpacingValue;

		// Escape hatch
		sx?: SxProp;

		// Passthrough
		[key: string]: unknown;
	}

	let {
		as = 'div',
		class: className = '',
		inline = false,
		gap = '',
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
		border = '',
		borderRadius = '',
		sx = {},
		...rest
	}: Props = $props();

	const styleString = $derived(
		buildStyleString({
			display: inline ? 'inline-flex' : 'flex',
			justifyContent: 'center',
			alignItems: 'center',
			gap: getSpacing(gap),
			...buildSpacingStyles({ m, mt, mr, mb, ml, mx, my, p, pt, pr, pb, pl, px, py }),
			...buildDimensionStyles({ width, height, maxWidth, maxHeight, minWidth, minHeight }),
			backgroundColor: bgcolor,
			color,
			border: getBorder(border),
			borderRadius: getBorderRadius(borderRadius),
			...sx
		})
	);
</script>

<svelte:element this={as} class={className} style={styleString} {...rest}>
	{@render (rest as any).children?.()}
</svelte:element>
