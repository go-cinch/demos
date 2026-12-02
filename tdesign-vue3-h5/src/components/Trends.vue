<script setup>
import { computed, ref } from "vue";
import { formatTime, prefs, t } from "../lib/preferences";
const props = defineProps({ trends: Object, sample: String });
const period = ref("day");
const selected = computed(() => props.trends[period.value]);
const peak = computed(() => Math.max(...selected.value.values));
const total = computed(() => selected.value.values.reduce((a, b) => a + b, 0));
const unit = computed(() => (period.value === "day" ? 3600000 : 86400000));
const formatTick = (offset) =>
  formatTime(
    Date.parse(props.sample) - offset * unit.value,
    period.value === "day" ? "clock" : "axis-date",
  );
const ticks = computed(() =>
  (period.value === "day" ? [24, 18, 12, 6, 0] : [6, 4, 2, 0]).map(formatTick),
);
const short = (value) =>
  value ? (value / 1000).toFixed(1).replace(/\.0$/, "") + "K" : "0";
function binLabel(index, count) {
  const time =
    period.value === "day"
      ? formatTick(24 - index * 2) + "–" + formatTick(22 - index * 2)
      : formatTick(6 - index);
  return (
    time +
    ", " +
    count.toLocaleString(prefs.language) +
    (prefs.language === "zh-CN" ? " 次请求" : " requests")
  );
}
</script>
<template>
  <section class="trend-section" aria-labelledby="trend-title">
    <div class="section-heading">
      <h2 id="trend-title">{{ t("请求趋势") }}</h2>
      <div class="trend-period" role="group" :aria-label="t('请求时间范围')">
        <button
          v-for="(label, key) in { day: '24 小时', week: '7 天' }"
          :key="key"
          :data-trend-period="key"
          :aria-pressed="period === key"
          @click="period = key"
        >
          <span>{{ t(label) }}</span>
        </button>
      </div>
    </div>
    <figure class="trend-card">
      <figcaption class="trend-summary" aria-live="polite">
        <p>
          <span>{{ t("总请求量") }}</span
          ><strong>{{ short(total) }}</strong>
        </p>
        <p>
          <span>{{ t(selected.units) }}</span
          ><strong>{{ short(peak) }}</strong>
        </p>
      </figcaption>
      <div class="trend-plot">
        <div class="trend-y-axis" aria-hidden="true">
          <span v-for="ratio in [1, 0.75, 0.5, 0.25, 0]" :key="ratio">{{
            short(selected.ceiling * ratio)
          }}</span>
        </div>
        <ul class="trend-bars" :aria-label="t('各时段请求量')">
          <li
            v-for="(v, i) in selected.values"
            :key="i"
            :class="{ 'trend-peak': v === peak }"
            :style="{ '--bar-value': (v / selected.ceiling) * 100 + '%' }"
          >
            <span class="sr-only">{{ binLabel(i, v) }}</span>
          </li>
        </ul>
        <div class="trend-x-axis" aria-hidden="true">
          <span v-for="(tick, i) in ticks" :key="i">{{ tick }}</span>
        </div>
      </div>
    </figure>
  </section>
</template>
