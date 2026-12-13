/**
 * Small helpers the commands share: time zone, locale, plurals and rows.
 */
import type { Context, Line } from './types';

export const ZONE = 'Europe/Warsaw';

export const locale = (ctx: Context) => (ctx.data.lang === 'pl' ? 'pl-PL' : 'en-GB');

/** A label in a fixed-width column, then the value. */
export const row = (label: string, value: string, width = 14): Line => [
	{ text: label.padEnd(width), role: 'muted' },
	{ text: value },
];

/** Resolves after `ms`, or at once when `signal` aborts. */
export function sleep(ms: number, signal?: AbortSignal): Promise<void> {
	return new Promise((resolve) => {
		const timer = setTimeout(resolve, ms);
		signal?.addEventListener('abort', () => {
			clearTimeout(timer);
			resolve();
		});
	});
}
