/**
 * Emoji mappings for expense categories
 */

export const CATEGORY_EMOJIS: Record<string, string> = {
  Food: "🍔",
  Transportation: "🚗",
  Entertainment: "🎬",
  Shopping: "🛍️",
  Bills: "📄",
  Healthcare: "🏥",
  Education: "📚",
  Travel: "✈️",
  Other: "📦",
};

export function getCategoryEmoji(
  categoryName: string,
  emojiByCategoryName?: Record<string, string>,
): string {
  const stored = emojiByCategoryName?.[categoryName];
  if (stored && stored !== "?" && stored !== "📦") return stored;
  return CATEGORY_EMOJIS[categoryName] || "📦";
}
