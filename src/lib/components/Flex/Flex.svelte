<script lang="ts">
	import {
		buildStyleString,
		buildSpacingStyles,
		buildDimensionStyles,
		getBorder,
		getBorderRadius,
		getSpacing
	} from '../../utils/styles.js';
	import type {
		SpacingValue,
		FlexAlign,
		FlexAlignSelf,
		FlexJustify,
		FlexDirection,
		FlexWrap,
		Overflow,
		SxProp
	} from '../../types/index.js';

	interface Props {
		// Element
		as?: string;
		class?: string;

		// Flex container
		direction?: FlexDirection;
		wrap?: FlexWrap;
		justify?: FlexJustify;
		align?: FlexAlign;
		alignContent?: string;
		gap?: SpacingValue;
		rowGap?: SpacingValue;
		columnGap?: SpacingValue;

		// Flex item
		flex?: SpacingValue;
		flexGrow?: SpacingValue;
		flexShrink?: SpacingValue;
		flexBasis?: string;
		alignSelf?: FlexAlignSelf;
		order?: SpacingValue;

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

		// Misc
		overflow?: Overflow;
		sx?: SxProp;

		// Passthrough
		[key: string]: unknown;
	}

	let {
		as = 'div',
		class: className = '',
		direction = 'row',
		wrap = 'nowrap',
		justify = 'flex-start',
		align = 'stretch',
		alignContent = '',
		gap = '',
		rowGap = '',
		columnGap = '',
		flex = '',
		flexGrow = '',
		flexShrink = '',
		flexBasis = '',
		alignSelf = 'auto',
		order = '',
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
		overflow,
		sx = {},
		...rest
	}: Props = $props();

	const styleString = $derived(
		buildStyleString({
			display: 'flex',
			flexDirection: direction,
			flexWrap: wrap,
			justifyContent: justify,
			alignItems: align,
			alignContent: alignContent || '',
			gap: getSpacing(gap),
			rowGap: getSpacing(rowGap),
			columnGap: getSpacing(columnGap),
			flex: flex ? String(flex) : '',
			flexGrow: flexGrow ? String(flexGrow) : '',
			flexShrink: flexShrink ? String(flexShrink) : '',
			flexBasis,
			alignSelf: alignSelf !== 'auto' ? alignSelf : '',
			order: order ? String(order) : '',
			...buildSpacingStyles({ m, mt, mr, mb, ml, mx, my, p, pt, pr, pb, pl, px, py }),
			...buildDimensionStyles({ width, height, maxWidth, maxHeight, minWidth, minHeight }),
			backgroundColor: bgcolor,
			color,
			border: getBorder(border),
			borderRadius: getBorderRadius(borderRadius),
			overflow,
			...sx
		})
	);
</script>

<svelte:element this={as} class={className} style={styleString} {...rest}>
	{@render (rest as any).children?.()}
</svelte:element>
