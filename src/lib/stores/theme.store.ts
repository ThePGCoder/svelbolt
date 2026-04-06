import { writable } from 'svelte/store';

type Theme = 'light' | 'dark' | 'system';

const STORAGE_KEY = 'sb-theme';

const browser = typeof window !== 'undefined';

function getSystemTheme(): 'light' | 'dark' {
	if (!browser) return 'light';
	return window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
}

function getInitialTheme(): Theme {
	if (!browser) return 'system';
	return (localStorage.getItem(STORAGE_KEY) as Theme) ?? 'system';
}

function applyTheme(theme: Theme) {
	if (!browser) return;
	const resolved = theme === 'system' ? getSystemTheme() : theme;
	document.documentElement.classList.toggle('dark', resolved === 'dark');
	document.documentElement.classList.toggle('light', resolved === 'light');
}

function createThemeStore() {
	const { subscribe, set, update } = writable<Theme>(getInitialTheme());

	// Apply on init
	applyTheme(getInitialTheme());

	// Watch system preference changes
	if (browser) {
		window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', () => {
			update((current) => {
				if (current === 'system') applyTheme('system');
				return current;
			});
		});
	}

	return {
		subscribe,
		set: (theme: Theme) => {
			if (browser) {
				if (theme === 'system') {
					localStorage.removeItem(STORAGE_KEY);
				} else {
					localStorage.setItem(STORAGE_KEY, theme);
				}
				applyTheme(theme);
			}
			set(theme);
		},
		toggle: () => {
			update((current) => {
				const resolved = current === 'system' ? getSystemTheme() : current;
				const next: Theme = resolved === 'dark' ? 'light' : 'dark';
				if (browser) {
					localStorage.setItem(STORAGE_KEY, next);
					applyTheme(next);
				}
				return next;
			});
		},
		reset: () => {
			if (browser) localStorage.removeItem(STORAGE_KEY);
			applyTheme('system');
			set('system');
		}
	};
}

export const theme = createThemeStore();

export function isDark(t: Theme): boolean {
	if (t === 'system') return getSystemTheme() === 'dark';
	return t === 'dark';
}
