import { row } from '../format';
import type { Command, Line } from '../types';

const LOGO = [
	' _____ ',
	'|  ___|',
	'| |_   ',
	'|  _|  ',
	'| |    ',
	'|_|    ',
];

const LABEL_WIDTH = 13;

/* The site in a terminal: a logo beside a few static facts, no live data. */
export default {
	name: 'neofetch',
	aliases: ['fastfetch'],
	group: 'about',
	run(ctx) {
		const right: Line[] = [
			[{ text: 'guest', role: 'accent' }, { text: '@' }, { text: 'figielak', role: 'accent' }],
			[{ text: '-'.repeat(14), role: 'muted' }],
			row(ctx.t('term.neo.role'), ctx.t('term.neo.roleValue'), LABEL_WIDTH),
			row(ctx.t('term.whoami.location'), ctx.t('term.whoami.locationValue'), LABEL_WIDTH),
			row(ctx.t('term.neo.stack'), 'Python · SQL · Docker', LABEL_WIDTH),
			row(ctx.t('term.neo.site'), 'Astro · Cloudflare', LABEL_WIDTH),
			row(ctx.t('term.neo.langs'), ctx.t('term.neo.langsValue'), LABEL_WIDTH),
		];
		/* On a phone the logo would push every line into a wrap. */
		if (matchMedia('(max-width: 639px)').matches) return ctx.print(...right);
		const height = Math.max(LOGO.length, right.length);
		ctx.print(
			...Array.from({ length: height }, (_, i): Line => [
				{ text: `${(LOGO[i] ?? '').padEnd(LOGO[0].length)}   `, role: 'accent' },
				...(right[i] ?? []),
			]),
		);
	},
} satisfies Command;
