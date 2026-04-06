export type SpacingValue = string | number;

export type FlexAlign = 'flex-start' | 'flex-end' | 'center' | 'stretch' | 'baseline';
export type FlexJustify =
	| 'flex-start'
	| 'flex-end'
	| 'center'
	| 'space-between'
	| 'space-around'
	| 'space-evenly';
export type FlexDirection = 'row' | 'row-reverse' | 'column' | 'column-reverse';
export type FlexWrap = 'nowrap' | 'wrap' | 'wrap-reverse';
export type FlexAlignSelf = 'auto' | 'flex-start' | 'flex-end' | 'center' | 'stretch' | 'baseline';
export type Position = 'static' | 'relative' | 'absolute' | 'fixed' | 'sticky';
export type Display =
	| 'block'
	| 'inline'
	| 'inline-block'
	| 'flex'
	| 'inline-flex'
	| 'grid'
	| 'none';
export type Overflow = 'visible' | 'hidden' | 'scroll' | 'auto';
export type TextAlign = 'left' | 'right' | 'center' | 'justify';
export type Cursor =
	| 'auto'
	| 'default'
	| 'pointer'
	| 'text'
	| 'move'
	| 'not-allowed'
	| 'grab'
	| 'grabbing';

export interface SxProp {
	[key: string]: string | number | undefined;
}

export interface SpacingProps {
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
}

export interface DimensionProps {
	width?: string;
	height?: string;
	maxWidth?: string;
	maxHeight?: string;
	minWidth?: string;
	minHeight?: string;
}

export interface ColorProps {
	bgcolor?: string;
	color?: string;
}

export interface BorderProps {
	border?: SpacingValue;
	borderTop?: SpacingValue;
	borderRight?: SpacingValue;
	borderBottom?: SpacingValue;
	borderLeft?: SpacingValue;
	borderRadius?: SpacingValue;
	borderColor?: string;
}
