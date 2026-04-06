<script lang="ts">
	import {
		buildStyleString,
		buildDimensionStyles,
		getBorder,
		getBorderRadius,
		buildSpacingStyles
	} from '../../utils/styles.js';
	import type { SpacingValue, SxProp } from '../../types/index.js';

	interface Props {
		// Element
		as?: string;
		class?: string;

		/**
		 * Which axis to center on.
		 * Note: parent must have `position: relative` (or other non-static position).
		 */
		axis?: 'both' | 'horizontal' | 'vertical';

		// Padding only (no margin — absolutely positioned elements ignore margin for centering)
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
		boxShadow?: string;

		// Z-index
		zIndex?: SpacingValue;

		// Escape hatch
		sx?: SxProp;

		// Passthrough
		[key: string]: unknown;
	}

	let {
		as = 'div',
		class: className = '',
		axis = 'both',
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
		boxShadow = '',
		zIndex = '',
		sx = {},
		...rest
	}: Props = $props();

	// Compute position and transform based on axis
	const positionStyles = $derived(() => {
		switch (axis) {
			case 'horizontal':
				return {
					left: '50%',
					transform: 'translateX(-50%)'
				};
			case 'vertical':
				return {
					top: '50%',
					transform: 'translateY(-50%)'
				};
			case 'both':
			default:
				return {
					top: '50%',
					left: '50%',
					transform: 'translate(-50%, -50%)'
				};
		}
	});

	const styleString = $derived(
		buildStyleString({
			position: 'absolute',
			...positionStyles(),
			...buildSpacingStyles({ p, pt, pr, pb, pl, px, py }),
			...buildDimensionStyles({ width, height, maxWidth, maxHeight, minWidth, minHeight }),
			backgroundColor: bgcolor,
			color,
			border: getBorder(border),
			borderRadius: getBorderRadius(borderRadius),
			boxShadow,
			zIndex: zIndex ? String(zIndex) : '',
			...sx
		})
	);
</script>

<!--
  Parent element must have `position: relative` (or absolute/fixed/sticky)
  for AbsoluteCenter to work correctly.
-->
<svelte:element this={as} class={className} style={styleString} {...rest}>
	{@render (rest as any).children?.()}
</svelte:element>
