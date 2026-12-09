/**
 * Content kept in the database and seed files, but hidden from the site.
 * Remove a slug from the matching set to show it again.
 */
export const HIDDEN_PROJECT_SLUGS = new Set([
  "ogow-health", // OGOW Health
]);

export const HIDDEN_BLOG_SLUGS = new Set([
  "revolutionizing-healthcare-access-ogow-health", // OGOW Health
]);

type Hideable = { slug?: string | null; title?: string | null };

export function isHiddenProject(item: Hideable) {
  if (item.slug && HIDDEN_PROJECT_SLUGS.has(item.slug)) return true;
  return item.title?.trim().toLowerCase() === "ogow health";
}

export function isHiddenBlogPost(item: Hideable) {
  if (item.slug && HIDDEN_BLOG_SLUGS.has(item.slug)) return true;
  return item.title?.toLowerCase().includes("ogow health") ?? false;
}
