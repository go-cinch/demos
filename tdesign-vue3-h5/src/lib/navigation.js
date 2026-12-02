import { computed, ref } from "vue";

const paths = {
  home: "/dashboard/overview",
  apps: "/apps",
  activity: "/activity",
  profile: "/profile",
  preferences: "/profile/preferences",
};
const hash = ref(location.hash);
function readRoute() {
  const path = hash.value.slice(1) || paths.home;
  return new URL(location.origin + "/" + path.replace(/^\/+/, ""));
}
const route = computed(readRoute);
let dismissAfterBack = false;

function clearDetailQuery() {
  const current = new URL(location.href);
  const fragment = new URL(
    location.origin + "/" + current.hash.slice(1).replace(/^\/+/, ""),
  );
  fragment.searchParams.delete("detail");
  current.hash = fragment.pathname + fragment.search;
  // A directly opened record has no parent history entry to pop.
  history.replaceState({ ...history.state, cinchDetailDepth: 0 }, "", current);
  hash.value = location.hash;
}
window.addEventListener("hashchange", () => {
  if (dismissAfterBack) {
    dismissAfterBack = false;
    clearDetailQuery();
  } else hash.value = location.hash;
});
export const page = computed(
  () =>
    Object.keys(paths).find((key) => paths[key] === route.value.pathname) ??
    "home",
);
export const searching = computed(() => route.value.searchParams.has("search"));
export const sheet = computed(() => {
  const key = route.value.searchParams.getAll("detail").at(-1);
  return /^[a-z-]+$/.test(key ?? "") ? key : "";
});
export function go(key) {
  if (Object.hasOwn(paths, key)) location.hash = paths[key];
}

function pushQuery(change, detailDepth = 0) {
  const next = new URL(route.value);
  change(next.searchParams);
  history.pushState(
    { cinchOverlay: true, cinchDetailDepth: detailDepth },
    "",
    "#" + next.pathname + next.search,
  );
  hash.value = location.hash;
}
export function openSearch() {
  if (!searching.value) pushQuery((q) => q.set("search", "1"));
}
export function openSheet(key) {
  if (/^[a-z-]+$/.test(key) && key !== sheet.value)
    pushQuery(
      (q) => q.append("detail", key),
      (history.state?.cinchDetailDepth ?? 0) + 1,
    );
}
export function dismissSheet() {
  if (!sheet.value || dismissAfterBack) return;
  const depth = history.state?.cinchDetailDepth ?? 0;
  if (depth > 0) {
    dismissAfterBack = true;
    history.go(-depth);
  } else clearDetailQuery();
}
export function back() {
  if (history.state?.cinchOverlay) {
    history.back();
    return;
  }
  const next = new URL(route.value);
  next.searchParams.delete("search");
  history.replaceState(null, "", "#" + next.pathname + next.search);
  hash.value = location.hash;
}
