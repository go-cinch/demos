<script setup>
import { computed, nextTick, onMounted, onUnmounted, ref } from "vue";
import CatalogRow from "../components/CatalogRow.vue";
import SearchField from "../components/SearchField.vue";
import PageSkeleton from "../components/PageSkeleton.vue";
import Retry from "../components/Retry.vue";
import Icon from "../components/Icon.vue";
import { useFixture } from "../lib/mock";
import { back, sheet } from "../lib/navigation";
import { readLocal, t, writeLocal } from "../lib/preferences";
import english from "../lib/en.json";
const { data, failed, retry } = useFixture("search");
const key = "cinch-tdesign-search-history";
const query = ref("");
const container = ref(null);
const field = ref(null);
const results = ref(null);
const searchHeight = ref("");
const saved = readLocal(key, []);
const recent = ref(
  Array.isArray(saved)
    ? saved.filter((x) => typeof x === "string" && x.trim()).slice(0, 10)
    : [],
);
const normalize = (value) =>
  value.normalize("NFKC").toLowerCase().trim().replace(/\s+/g, " ");
const words = computed(() => normalize(query.value).split(" ").filter(Boolean));
const matches = computed(() =>
  (data.value?.items ?? []).filter((item) => {
    const haystack = normalize(
      [item.title, english[item.title], item.keywords].join(" "),
    );
    return words.value.every((word) => haystack.includes(word));
  }),
);
function clearRecent() {
  recent.value = [];
  writeLocal(key, []);
}
function commit() {
  const term = query.value.trim();
  if (!term) return;
  recent.value = [
    term,
    ...recent.value.filter((x) => normalize(x) !== normalize(term)),
  ].slice(0, 10);
  writeLocal(key, recent.value);
}
async function submit() {
  if (!query.value.trim()) return;
  commit();
  await nextTick();
  results.value?.focus({ preventScroll: true });
}
function choose(term) {
  query.value = term;
  submit();
}
function step(event) {
  if (
    sheet.value ||
    event.isComposing ||
    !["ArrowDown", "ArrowUp"].includes(event.key)
  )
    return;
  const choices = [
    ...container.value.querySelectorAll(
      ".search-content button:not(.text-button)",
    ),
  ];
  const index = choices.indexOf(event.target);
  if (
    index < 0 &&
    event.target.tagName !== "INPUT" &&
    event.target !== results.value
  )
    return;
  event.preventDefault();
  if (event.key === "ArrowDown") choices[index + 1]?.focus();
  else if (index === 0) field.value.focus();
  else (index < 0 ? choices.at(-1) : choices[index - 1])?.focus();
}
function resize() {
  const viewport = window.visualViewport;
  if (viewport && container.value)
    searchHeight.value =
      Math.max(
        0,
        viewport.offsetTop +
          viewport.height -
          container.value.getBoundingClientRect().top,
      ) + "px";
}
onMounted(() => {
  field.value.focus();
  resize();
  window.visualViewport?.addEventListener("resize", resize);
  window.visualViewport?.addEventListener("scroll", resize);
});
onUnmounted(() => {
  window.visualViewport?.removeEventListener("resize", resize);
  window.visualViewport?.removeEventListener("scroll", resize);
});
</script>
<template>
  <section
    id="search-screen"
    ref="container"
    class="search-screen"
    :aria-label="t('搜索')"
    :style="{ '--search-screen-height': searchHeight }"
    @keydown="step"
  >
    <header class="search-toolbar">
      <button
        class="icon-button search-back"
        :aria-label="t('返回')"
        @click="back"
      >
        <Icon name="chevron-right" />
      </button>
      <form class="search-form" role="search" @submit.prevent="submit">
        <SearchField
          ref="field"
          v-model="query"
          class="search-screen-field"
          :label="t('搜索应用与服务')"
        />
      </form>
    </header>
    <div class="search-content">
      <Retry v-if="failed" @retry="retry" />
      <PageSkeleton
        v-else-if="!data"
        kind="search"
        :search-rows="query.trim() ? 3 : recent.length"
      />
      <section v-else-if="!words.length">
        <div class="section-heading">
          <h1>{{ t("最近搜索") }}</h1>
          <button v-if="recent.length" class="text-button" @click="clearRecent">
            {{ t("清空历史") }}
          </button>
        </div>
        <ul v-if="recent.length" class="search-history-list">
          <li v-for="term in recent" :key="term">
            <button class="search-history-item" @click="choose(term)">
              <Icon name="file-clock" /><span class="search-history-term">{{
                term
              }}</span>
            </button>
          </li>
        </ul>
        <template v-else
          ><p class="search-history-empty">{{ t("暂无搜索历史") }}</p>
          <div class="search-shortcuts">
            <h2>{{ t("常用搜索") }}</h2>
            <div>
              <button
                v-for="term in data.shortcuts"
                :key="term"
                @click="choose(t(term))"
              >
                {{ t(term) }}
              </button>
            </div>
          </div></template
        >
      </section>
      <section v-else ref="results" class="search-results" tabindex="-1">
        <div class="section-heading">
          <h1>{{ t("搜索结果") }}</h1>
        </div>
        <CatalogRow
          v-for="item in matches"
          :key="item.target"
          :row="item"
          @choose="commit"
        />
        <p v-if="!matches.length" class="search-empty" role="status">
          {{ t("没有匹配的应用或服务") }}
        </p>
      </section>
    </div>
  </section>
</template>
