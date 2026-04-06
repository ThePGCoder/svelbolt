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
		FlexJustify,
		FlexDirection,
		FlexWrap,
		Position,
		Display,
		Overflow,
		TextAlign,
		Cursor,
		SxProp
	} from '../../types/index.js';

	interface Props {
		// Element
		as?: string;
		class?: string;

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

		// Display & Flexbox
		display?: Display | string;
		flex?: SpacingValue;
		flexDirection?: FlexDirection;
		flexWrap?: FlexWrap;
		justifyContent?: FlexJustify;
		alignItems?: FlexAlign;
		alignContent?: string;
		gap?: SpacingValue;
		rowGap?: SpacingValue;
		columnGap?: SpacingValue;

		// Grid
		gridTemplateColumns?: string;
		gridTemplateRows?: string;
		gridColumn?: string;
		gridRow?: string;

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
		borderTop?: SpacingValue;
		borderRight?: SpacingValue;
		borderBottom?: SpacingValue;
		borderLeft?: SpacingValue;
		borderRadius?: SpacingValue;
		borderColor?: string;

		// Position
		position?: Position;
		top?: SpacingValue;
		right?: SpacingValue;
		bottom?: SpacingValue;
		left?: SpacingValue;
		zIndex?: SpacingValue;

		// Overflow
		overflow?: Overflow;
		overflowX?: Overflow;
		overflowY?: Overflow;

		// Typography
		fontSize?: SpacingValue;
		fontWeight?: SpacingValue;
		textAlign?: TextAlign;
		lineHeight?: SpacingValue;

		// Misc
		boxSizing?: string;
		opacity?: SpacingValue;
		visibility?: string;
		cursor?: Cursor;
		boxShadow?: string;

		// Escape hatch
		sx?: SxProp;

		// Passthrough
		[key: string]: unknown;
	}

	let {
		as = 'div',
		class: className = '',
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
		display,
		flex,
		flexDirection,
		flexWrap,
		justifyContent,
		alignItems,
		alignContent,
		gap,
		rowGap,
		columnGap,
		gridTemplateColumns,
		gridTemplateRows,
		gridColumn,
		gridRow,
		width,
		height,
		maxWidth,
		maxHeight,
		minWidth,
		minHeight,
		bgcolor,
		color,
		border,
		borderTop,
		borderRight,
		borderBottom,
		borderLeft,
		borderRadius,
		borderColor,
		position,
		top,
		right,
		bottom,
		left,
		zIndex,
		overflow,
		overflowX,
		overflowY,
		fontSize,
		fontWeight,
		textAlign,
		lineHeight,
		boxSizing,
		opacity,
		visibility,
		cursor,
		boxShadow,
		sx = {},
		...rest
	}: Props = $props();

	const styleString = $derived(
		buildStyleString({
			...buildSpacingStyles({ m, mt, mr, mb, ml, mx, my, p, pt, pr, pb, pl, px, py }),
			...buildDimensionStyles({ width, height, maxWidth, maxHeight, minWidth, minHeight }),
			display,
			flex: flex ? String(flex) : '',
			flexDirection,
			flexWrap,
			justifyContent,
			alignItems,
			alignContent,
			gap: getSpacing(gap),
			rowGap: getSpacing(rowGap),
			columnGap: getSpacing(columnGap),
			gridTemplateColumns,
			gridTemplateRows,
			gridColumn,
			gridRow,
			backgroundColor: bgcolor,
			color,
			border: getBorder(border),
			borderTop: getBorder(borderTop),
			borderRight: getBorder(borderRight),
			borderBottom: getBorder(borderBottom),
			borderLeft: getBorder(borderLeft),
			borderRadius: getBorderRadius(borderRadius),
			borderColor,
			position,
			top: getSpacing(top),
			right: getSpacing(right),
			bottom: getSpacing(bottom),
			left: getSpacing(left),
			zIndex: zIndex ? String(zIndex) : '',
			overflow,
			overflowX,
			overflowY,
			fontSize: typeof fontSize === 'number' ? `${fontSize}px` : fontSize,
			fontWeight: fontWeight ? String(fontWeight) : '',
			textAlign,
			lineHeight: lineHeight ? String(lineHeight) : '',
			boxSizing,
			opacity: opacity !== '' ? String(opacity) : '',
			visibility,
			cursor,
			boxShadow,
			...sx
		})
	);
</script>

<svelte:element this={as} class={className} style={styleString} {...rest}>
	{@render (rest as any).children?.()}
</svelte:element>
