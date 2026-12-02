<script setup>
import { computed, ref } from "vue";
import EventRow from "../components/EventRow.vue";
import { formatTime, prefs, sampleTime, t } from "../lib/preferences";
const props = defineProps({ data: Object });
const filter = ref("all");
const events = computed(() =>
  props.data.events.filter(
    (e) => filter.value === "all" || e.kind === filter.value,
  ),
);
const days = computed(() => {
  const today = formatTime(sampleTime, "date-key");
  const yesterday = new Date(Date.parse(today) - 86400000)
    .toISOString()
    .slice(0, 10);
  const groups = new Map();
  for (const event of events.value) {
    const key = formatTime(event.time, "date-key");
    if (!groups.has(key))
      groups.set(key, {
        key,
        caption: formatTime(event.time, "date"),
        label:
          key === today
            ? t("今天")
            : key === yesterday
              ? t("昨天")
              : formatTime(event.time, "weekday"),
        rows: [],
      });
    groups.get(key).rows.push(event);
  }
  return [...groups.values()];
});
</script>
<template>
  <div class="activity-filters" role="group" :aria-label="t('筛选事件类型')">
    <button
      v-for="f in data.filters"
      :key="f.value"
      :data-activity-filter="f.value"
      :aria-pressed="filter === f.value"
      @click="filter = f.value"
    >
      {{ t(f.label) }}
    </button>
  </div>
  <p class="sr-only" role="status">
    {{
      prefs.language === "en-US"
        ? events.length + " events shown"
        : "显示 " + events.length + " 条动态"
    }}
  </p>
  <section
    v-for="day in days"
    :key="day.key"
    class="activity-day"
    data-activity-day
  >
    <div class="section-heading">
      <h2>{{ day.label }}</h2>
      <time class="time-caption" :datetime="day.key">{{ day.caption }}</time>
    </div>
    <ul class="activity-timeline">
      <li v-for="e in day.rows" :key="e.target" :data-activity-kind="e.kind">
        <EventRow :event="e" />
      </li>
    </ul>
  </section>
</template>
