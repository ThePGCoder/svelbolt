# setup-svelbolt.ps1
# Run from the directory where you want to create the svelbolt project
# Usage: .\setup-svelbolt.ps1

$projectName = "svelbolt"

Write-Host "Creating $projectName file structure..." -ForegroundColor Cyan

# --- Directories ---
$dirs = @(
    "src/lib/components/Box",
    "src/lib/components/Flex",
    "src/lib/components/Center",
    "src/lib/components/AbsoluteCenter",
    "src/lib/components/Stack",
    "src/lib/utils",
    "src/lib/types"
)

foreach ($dir in $dirs) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}

Write-Host "  Directories created" -ForegroundColor Green

# --- src/lib/types/index.ts ---
Set-Content -Path "src/lib/types/index.ts" -Value @'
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
'@

# --- src/lib/utils/styles.ts ---
Set-Content -Path "src/lib/utils/styles.ts" -Value @'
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
'@

# --- Component index files ---
Set-Content -Path "src/lib/components/Box/index.ts"          -Value "export { default as Box } from './Box.svelte';"
Set-Content -Path "src/lib/components/Flex/index.ts"         -Value "export { default as Flex } from './Flex.svelte';"
Set-Content -Path "src/lib/components/Center/index.ts"       -Value "export { default as Center } from './Center.svelte';"
Set-Content -Path "src/lib/components/AbsoluteCenter/index.ts" -Value "export { default as AbsoluteCenter } from './AbsoluteCenter.svelte';"
Set-Content -Path "src/lib/components/Stack/index.ts"        -Value "export { default as Stack } from './Stack.svelte';"

# --- src/lib/components/index.ts ---
Set-Content -Path "src/lib/components/index.ts" -Value @'
export * from './Box/index.js';
export * from './Flex/index.js';
export * from './Center/index.js';
export * from './AbsoluteCenter/index.js';
export * from './Stack/index.js';
'@

# --- src/lib/index.ts ---
Set-Content -Path "src/lib/index.ts" -Value @'
export * from './components/index.js';
export * from './utils/styles.js';
export type * from './types/index.js';
'@

# --- Placeholder .svelte files (replace with full content) ---
$components = @("Box", "Flex", "Center", "AbsoluteCenter", "Stack")
foreach ($c in $components) {
    $path = "src/lib/components/$c/$c.svelte"
    if (-not (Test-Path $path)) {
        Set-Content -Path $path -Value "<!-- TODO: paste $c component code here -->"
    }
}

Write-Host "  Source files created" -ForegroundColor Green

# --- package.json ---
Set-Content -Path "package.json" -Value @'
{
  "name": "svelbolt",
  "version": "0.0.1",
  "description": "A lean, prop-driven Svelte 5 UI component library",
  "keywords": ["svelte", "svelte5", "ui", "components", "layout"],
  "license": "MIT",
  "scripts": {
    "dev": "vite dev",
    "build": "vite build && npm run package",
    "preview": "vite preview",
    "package": "svelte-kit sync && svelte-package && publint",
    "prepublishOnly": "npm run package",
    "check": "svelte-kit sync && svelte-check --tsconfig ./tsconfig.json",
    "check:watch": "svelte-kit sync && svelte-check --tsconfig ./tsconfig.json --watch"
  },
  "exports": {
    ".": {
      "types": "./dist/index.d.ts",
      "svelte": "./dist/index.js",
      "default": "./dist/index.js"
    }
  },
  "files": ["dist"],
  "peerDependencies": {
    "svelte": "^5.0.0"
  },
  "devDependencies": {
    "@sveltejs/adapter-auto": "^3.0.0",
    "@sveltejs/kit": "^2.0.0",
    "@sveltejs/package": "^2.0.0",
    "@sveltejs/vite-plugin-svelte": "^4.0.0",
    "publint": "^0.2.0",
    "svelte": "^5.0.0",
    "svelte-check": "^4.0.0",
    "typescript": "^5.0.0",
    "vite": "^5.0.0"
  },
  "svelte": "./dist/index.js",
  "types": "./dist/index.d.ts",
  "type": "module"
}
'@

Write-Host "  package.json created" -ForegroundColor Green

# --- Summary ---
Write-Host ""
Write-Host "Done! File structure:" -ForegroundColor Cyan
Get-ChildItem -Recurse -File | ForEach-Object {
    Write-Host "  $($_.FullName.Replace((Get-Location).Path + '\', ''))" -ForegroundColor Gray
}

Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Bootstrap with SvelteKit:  npx sv create svelbolt" -ForegroundColor White
Write-Host "     (choose 'library', Svelte 5, TypeScript)" -ForegroundColor Gray
Write-Host "  2. Copy these files into the generated src/lib/" -ForegroundColor White
Write-Host "  3. Paste full .svelte component code into each component file" -ForegroundColor White
Write-Host "  4. npm install" -ForegroundColor White
Write-Host "  5. npm run check" -ForegroundColor White