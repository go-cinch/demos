import artwork from "../../public/go-cinch.svg?raw";

// The SVG has a default color for the static favicon. Its gradients inherit
// this one root color, including when the icon is rendered outside the page.
export function brandLogoUrl(accent: string) {
  const svg = artwork.replace(/ color="[^"]+"/, ` color="${accent}"`);
  return `data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}`;
}
