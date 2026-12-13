/**
 * Contact details shared by the views that offer a way to get in touch.
 *
 * The e-mail address is public anyway (CV sources in cv/ and the PDFs), so it
 * lives here (docs/decisions.md, 2026-12-13).
 */
export const email = 'krystian.figiela000@gmail.com';

/* Shipped base64-encoded and decoded in the browser by CopyValue, so the
   plain address never sits in the HTML for scraping bots. */
export const emailEncoded = btoa(email);

export const githubUser = 'figielak';
export const githubUrl = `https://github.com/${githubUser}`;
export const linkedinUrl = 'https://www.linkedin.com/in/krystian-figiela/';
export const discordUrl = 'https://discord.com/users/444565321807036416';
export const instagramUrl = 'https://www.instagram.com/figielak_/';
