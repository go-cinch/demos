import { computed, reactive, ref, watch, watchEffect } from "vue";
import { brandLogoUrl } from "./brand";
import english from "./en.json";
import cities from "./zones.json";

export const sampleTime = "2026-12-01T08:00:00.000Z";
const systemZone = Intl.DateTimeFormat().resolvedOptions().timeZone || "UTC";
const defaults = {
  language: "zh-CN",
  zone: "Asia/Shanghai",
  mode: "light",
  palette: "violet",
  radius: 8,
  font: 16,
  reduceMotion: false,
};
const preferenceKey = "cinch-tdesign-preferences";

export function readLocal(key, fallback) {
  try {
    return JSON.parse(localStorage.getItem(key)) ?? fallback;
  } catch {
    return fallback;
  }
}

export function writeLocal(key, value) {
  try {
    localStorage.setItem(key, JSON.stringify(value));
  } catch {
    /* Storage can be disabled in private browsing. */
  }
}

function validZone(zone) {
  if (zone === "system") return true;
  if (typeof zone !== "string" || !zone) return false;
  try {
    new Intl.DateTimeFormat("en", { timeZone: zone });
    return true;
  } catch {
    return false;
  }
}

const stored = readLocal(preferenceKey, {});
const palettes = [
  "orange",
  "amber",
  "red",
  "rose",
  "violet",
  "indigo",
  "blue",
  "cyan",
  "teal",
  "lime",
];
export const prefs = reactive({
  language: stored.language === "en-US" ? "en-US" : defaults.language,
  zone: validZone(stored.zone) ? stored.zone : defaults.zone,
  mode: ["light", "dark", "system"].includes(stored.mode)
    ? stored.mode
    : defaults.mode,
  palette: palettes.includes(stored.palette)
    ? stored.palette
    : defaults.palette,
  radius: [0, 4, 8, 12, 16].includes(stored.radius)
    ? stored.radius
    : defaults.radius,
  font:
    Number.isInteger(stored.font) && stored.font >= 15 && stored.font <= 22
      ? stored.font
      : defaults.font,
  reduceMotion: stored.reduceMotion === true,
});
const accent = ref("");
export const logoUrl = computed(() =>
  accent.value
    ? brandLogoUrl(accent.value)
    : import.meta.env.BASE_URL + "go-cinch.svg",
);
const systemDark = matchMedia("(prefers-color-scheme: dark)");
const dark = ref(systemDark.matches);
systemDark.addEventListener("change", (e) => {
  dark.value = e.matches;
});
export const mode = computed(() =>
  prefs.mode === "system" ? (dark.value ? "dark" : "light") : prefs.mode,
);
export const zone = computed(() =>
  prefs.zone === "system" ? systemZone : prefs.zone,
);
export function resetAppearance() {
  Object.assign(prefs, defaults, {
    language: prefs.language,
    zone: prefs.zone,
  });
}
export function t(source) {
  return prefs.language === "en-US" ? (english[source] ?? source) : source;
}
watch(prefs, (settings) => writeLocal(preferenceKey, settings));
watchEffect(() => {
  const root = document.documentElement;
  root.dataset.theme = mode.value + "-" + prefs.palette;
  root.lang = prefs.language;
  root.style.setProperty("--type-size", prefs.font + "px");
  root.style.setProperty("--type-scale", prefs.font / 16);
  root.style.setProperty("--rounding", prefs.radius / 8);
  root.toggleAttribute("data-large-text", prefs.font >= 19);
  root.toggleAttribute("data-reduce-motion", prefs.reduceMotion);
  document.title = t("Cinch 控制台");
  const colors = getComputedStyle(root);
  accent.value = colors.getPropertyValue("--accent").trim();
  document.querySelector('meta[name="theme-color"]').content = colors
    .getPropertyValue("--paper")
    .trim();
});
watch(
  logoUrl,
  (url) => {
    document.querySelector('link[rel="icon"]').href = url;
  },
  { immediate: true },
);

const numericFormats = new Map();
export function formatTime(value, kind = "clock") {
  const date = new Date(value);
  if (kind === "weekday")
    return new Intl.DateTimeFormat(prefs.language, {
      weekday: "short",
      timeZone: zone.value,
    }).format(date);
  if (!numericFormats.has(zone.value))
    numericFormats.set(
      zone.value,
      new Intl.DateTimeFormat("en-GB", {
        timeZone: zone.value,
        hourCycle: "h23",
        year: "numeric",
        month: "2-digit",
        day: "2-digit",
        hour: "2-digit",
        minute: "2-digit",
        second: "2-digit",
      }),
    );
  const parts = Object.fromEntries(
    numericFormats
      .get(zone.value)
      .formatToParts(date)
      .map((p) => [p.type, p.value]),
  );
  const { year, month, day, hour, minute, second } = parts;
  const dateKey = [year, month, day].join("-");
  if (kind === "date-key") return dateKey;
  if (kind === "date") return month + " / " + day;
  if (kind === "axis-date") return month + "/" + day;
  const time = hour + ":" + minute;
  return kind === "datetime" ? dateKey + " " + time + ":" + second : time;
}

export function display(value) {
  if (value && typeof value === "object")
    return [t(value.prefix), formatTime(value.time, value.format)]
      .filter(Boolean)
      .join(" ");
  return t(value);
}
export function zoneLabel(code, language = prefs.language) {
  if (code === "system") return t("跟随系统");
  return (
    cities[code]?.[language === "en-US" ? 1 : 0] ??
    code.split("/").at(-1).replaceAll("_", " ")
  );
}
export function zoneId(code) {
  return code === "system" ? systemZone : code;
}
const offsets = new Map();
export function zoneOffset(value) {
  const code = zoneId(value);
  if (!offsets.has(code)) {
    const part = new Intl.DateTimeFormat("en", {
      timeZone: code,
      timeZoneName: "longOffset",
    })
      .formatToParts(new Date(sampleTime))
      .find((x) => x.type === "timeZoneName");
    offsets.set(
      code,
      part.value === "GMT" ? "UTC+00:00" : part.value.replace("GMT", "UTC"),
    );
  }
  return offsets.get(code);
}
