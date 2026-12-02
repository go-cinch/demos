<script setup>
import { computed, ref } from "vue";
import SearchField from "./SearchField.vue";
import Icon from "./Icon.vue";
import {
  formatTime,
  prefs,
  sampleTime,
  t,
  zoneId,
  zoneLabel,
  zoneOffset,
} from "../lib/preferences";
import { dismissSheet } from "../lib/navigation";
const props = defineProps({ common: Array });
const query = ref("");
const available = computed(() => {
  const common = new Set(props.common);
  const canonical = new Set(
    props.common.map(
      (code) =>
        new Intl.DateTimeFormat("en", { timeZone: code }).resolvedOptions()
          .timeZone,
    ),
  );
  const additional = (Intl.supportedValuesOf?.("timeZone") ?? []).filter(
    (code) => !canonical.has(code) && !common.has(code),
  );
  return ["system", ...props.common, ...additional];
});
const matches = computed(() => {
  const terms = query.value
    .normalize("NFKC")
    .trim()
    .toLowerCase()
    .split(/\s+/)
    .filter(Boolean);
  if (!terms.length)
    return [
      ...new Set([
        "system",
        ...(!props.common.includes(prefs.zone) ? [prefs.zone] : []),
        ...props.common,
      ]),
    ];
  return available.value.filter((code) => {
    const id = zoneId(code);
    const haystack = [
      id,
      id.replaceAll("_", " "),
      zoneLabel(code, "en-US"),
      zoneLabel(code, "zh-CN"),
      zoneOffset(code),
      code,
    ]
      .join(" ")
      .toLowerCase();
    return terms.every((word) => haystack.includes(word));
  });
});
function select(code) {
  prefs.zone = code;
  dismissSheet();
}
</script>
<template>
  <p class="sheet-lede time-zone-preview">
    <span>{{ t("示例时间") }}</span
    ><time :datetime="sampleTime">{{
      formatTime(sampleTime, "datetime")
    }}</time>
  </p>
  <SearchField v-model="query" :label="t('搜索城市或时区')" />
  <div
    class="option-list preference-options"
    role="group"
    :aria-label="t('可用时区')"
  >
    <button
      v-for="code in matches"
      :key="code"
      class="catalog-row"
      :data-pref-timezone="code"
      :aria-pressed="prefs.zone === code"
      @click="select(code)"
    >
      <span class="row-text"
        ><strong>{{ zoneLabel(code) }}</strong
        ><small>{{ zoneId(code) }}</small></span
      ><span class="zone-offset">{{ zoneOffset(code) }}</span
      ><Icon name="check" />
    </button>
  </div>
  <p v-if="!matches.length" class="search-empty" role="status">
    {{ t("没有匹配的时区") }}
  </p>
</template>
