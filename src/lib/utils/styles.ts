import type { SpacingValue } from '../types/index.js';

export const getSpacing = (value: SpacingValue | undefined): string => {
	if (value === undefined || value === '') return '';
	if (typeof value === 'number') return `${value * 8}px`;
	return value;
};

export const resolveSpacing = (
	specific: SpacingValue | undefined,
	axis: SpacingValue | undefined
): string => {
	if (specific !== undefined && specific !== '') return getSpacing(specific);
	if (axis !== undefined && axis !== '') return getSpacing(axis);
	return '';
};

export const getBorder = (value: SpacingValue | undefined): string => {
	if (value === undefined || value === '') return '';
	if (typeof value === 'number') return `${value}px solid`;
	return value;
};

export const getBorderRadius = (value: SpacingValue | undefined): string => {
	if (value === undefined || value === '') return '';
	if (typeof value === 'number') return `${value}px`;
	return value;
};

export const buildStyleString = (styles: Record<string, string | number | undefined>): string =>
	Object.entries(styles)
		.filter(([, v]) => v !== '' && v !== undefined && v !== null)
		.map(([k, v]) => `${k.replace(/([A-Z])/g, '-$1').toLowerCase()}: ${v}`)
		.join('; ');

export const buildSpacingStyles = (props: {
	m?: SpacingValue; mt?: SpacingValue; mr?: SpacingValue;
	mb?: SpacingValue; ml?: SpacingValue; mx?: SpacingValue; my?: SpacingValue;
	p?: SpacingValue; pt?: SpacingValue; pr?: SpacingValue;
	pb?: SpacingValue; pl?: SpacingValue; px?: SpacingValue; py?: SpacingValue;
}) => ({
	margin: getSpacing(props.m),
	marginTop: resolveSpacing(props.mt, props.my),
	marginRight: resolveSpacing(props.mr, props.mx),
	marginBottom: resolveSpacing(props.mb, props.my),
	marginLeft: resolveSpacing(props.ml, props.mx),
	padding: getSpacing(props.p),
	paddingTop: resolveSpacing(props.pt, props.py),
	paddingRight: resolveSpacing(props.pr, props.px),
	paddingBottom: resolveSpacing(props.pb, props.py),
	paddingLeft: resolveSpacing(props.pl, props.px),
});

export const buildDimensionStyles = (props: {
	width?: string; height?: string;
	maxWidth?: string; maxHeight?: string;
	minWidth?: string; minHeight?: string;
}) => ({
	width: props.width ?? '',
	height: props.height ?? '',
	maxWidth: props.maxWidth ?? '',
	maxHeight: props.maxHeight ?? '',
	minWidth: props.minWidth ?? '',
	minHeight: props.minHeight ?? '',
});
