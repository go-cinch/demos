<script setup>
import { computed, h } from "vue";
import { Skeleton as TSkeleton } from "tdesign-mobile-vue/es/skeleton/index.mjs";
import { t } from "../lib/preferences";
import SkeletonRow from "./SkeletonRow.vue";

const props = defineProps({
  kind: { type: String, required: true },
  detail: { type: String, default: "" },
  searchRows: { type: Number, default: 0 },
});

function Block({ w = "100%", h: height = ".85rem" }) {
  return h(TSkeleton, {
    style: { width: w, maxWidth: "100%" },
    animation: "gradient",
    rowCol: [{ height, width: "100%" }],
  });
}
Block.props = ["w", "h"];

const choiceGroups = [
  { className: "mode-choices", count: 3, height: "56px" },
  { className: "swatch-choices", count: 10, height: "44px" },
  { className: "corner-choices", count: 5, height: "44px" },
];

const detailRows = {
  approval: 4,
  audit: 2,
  config: 2,
  deployments: 2,
  environment: 2,
  members: 2,
  notifications: 1,
  pending: 2,
  "pref-language": 2,
  "pref-timezone": 8,
  queues: 4,
};
const detailCount = computed(() => detailRows[props.detail] ?? 3);
const hasSubtitle = computed(
  () =>
    !["pending", "notifications", "environment", "pref-language"].includes(
      props.detail,
    ),
);
const detailHasOptions = computed(() =>
  [
    "pending",
    "notifications",
    "environment",
    "pref-language",
    "pref-timezone",
    "system",
    "deployments",
  ].includes(props.detail),
);
</script>

<template>
  <div
    class="page-skeleton"
    role="status"
    aria-busy="true"
    :aria-label="t('加载中')"
  >
    <div aria-hidden="true" inert>
      <template v-if="kind === 'home'">
        <div class="system-card loading-hero">
          <div class="system-card-top">
            <Block w="5rem" h="1.6rem" /><Block w="2.1rem" h="2.1rem" />
          </div>
          <div class="loading-stack">
            <Block w="8rem" h="1.85rem" /><Block w="7rem" />
          </div>
          <div class="system-card-bottom">
            <Block w="6.8rem" h=".7rem" /><Block w="32%" h=".7rem" />
          </div>
        </div>
        <div class="metrics">
          <div v-for="i in 2" :key="i" class="metric loading-metric">
            <Block w="3rem" h=".7rem" /><Block w="63%" h="2rem" /><Block
              w="53%"
              h=".65rem"
            />
          </div>
        </div>
        <SkeletonRow class="pending-strip" icon-size="30px" trailing="2.2rem" />
        <section class="quick-section">
          <div class="section-heading loading-actions">
            <Block w="4.7rem" /><Block w="3rem" h=".65rem" />
          </div>
          <div class="quick-grid">
            <div v-for="i in 5" :key="i" class="quick-action">
              <div class="tile loading-tile"><Block h="100%" /></div>
              <Block w="1.6rem" h="1rem" />
            </div>
          </div>
        </section>
        <section class="activity-section">
          <div class="section-heading loading-actions">
            <Block w="4.7rem" /><Block w="3rem" h=".65rem" />
          </div>
          <ul class="event-list">
            <li v-for="i in 3" :key="i">
              <SkeletonRow class="event-row" trailing="2.2rem" />
            </li>
          </ul>
        </section>
        <section class="trend-section">
          <div class="section-heading loading-actions">
            <Block w="4.7rem" /><Block w="6.2rem" h="1.6rem" />
          </div>
          <div class="trend-card">
            <div class="trend-summary">
              <Block w="45%" h="2.5rem" /><Block w="40%" h="2.5rem" />
            </div>
            <Block h="6.5rem" />
          </div>
        </section>
        <section class="service-section">
          <div class="section-heading loading-actions">
            <Block w="4.7rem" /><Block w="3rem" />
          </div>
          <div class="service-board">
            <div class="service-labels">
              <Block w="2rem" h=".6rem" /><Block w="5rem" h=".6rem" />
            </div>
            <ul>
              <li v-for="i in 3" :key="i">
                <SkeletonRow class="service-row" trailing="3rem" />
              </li>
            </ul>
          </div>
        </section>
      </template>

      <template v-else-if="kind === 'apps'">
        <SkeletonRow class="catalog-feature" icon-size="49px" trailing="3rem" />
        <section
          v-for="(count, group) in [3, 3, 2]"
          :key="group"
          class="catalog-group"
        >
          <div class="section-heading"><Block w="4.6rem" h="1rem" /></div>
          <div class="catalog-list">
            <SkeletonRow
              v-for="i in count"
              :key="i"
              class="catalog-row"
              icon-size="39px"
              trailing=".6rem"
            />
          </div>
        </section>
      </template>

      <template v-else-if="kind === 'activity'">
        <div class="activity-filters">
          <div v-for="i in 5" :key="i" class="loading-filter">
            <Block w="2rem" />
          </div>
        </div>
        <section v-for="count in [6, 4]" :key="count" class="activity-day">
          <div class="section-heading">
            <Block w="2.5rem" h="1rem" /><Block w="2.8rem" h=".65rem" />
          </div>
          <ul class="activity-timeline">
            <li v-for="i in count" :key="i">
              <SkeletonRow class="event-row" trailing="2.2rem" />
            </li>
          </ul>
        </section>
      </template>

      <template v-else-if="kind === 'profile'">
        <SkeletonRow class="profile-card" icon-size="48px" round />
        <div class="catalog-list profile-actions">
          <SkeletonRow
            v-for="i in 3"
            :key="i"
            class="catalog-row"
            icon-size="39px"
            trailing=".6rem"
            :secondary="i === 1"
          />
        </div>
      </template>

      <template v-else-if="kind === 'preferences'">
        <section class="preference-group">
          <div class="section-heading"><Block w="2.4rem" h="1rem" /></div>
          <div class="preference-panel">
            <SkeletonRow
              v-for="i in 2"
              :key="i"
              class="preference-row"
              icon-size="29px"
              :secondary="false"
              trailing="4rem"
            />
          </div>
        </section>
        <section class="preference-group">
          <div class="section-heading"><Block w="2.4rem" h="1rem" /></div>
          <div class="preference-panel">
            <div
              v-for="group in choiceGroups"
              :key="group.className"
              class="preference-block"
            >
              <Block w="4.2rem" h="1.1rem" />
              <div :class="group.className">
                <div
                  v-for="i in group.count"
                  :key="i"
                  class="loading-choice"
                  :style="{ height: group.height }"
                >
                  <Block w="68%" h="1.1rem" /><Block w="48%" h=".58rem" />
                </div>
              </div>
            </div>
            <div
              v-for="w in ['8.7rem', '2.6rem']"
              :key="w"
              class="preference-block preference-step-row loading-step"
            >
              <Block w="3.5rem" /><Block :w="w" h="1.8rem" />
            </div>
          </div>
        </section>
      </template>

      <template v-else-if="kind === 'search'">
        <div class="section-heading"><Block w="4.6rem" h="1.05rem" /></div>
        <div v-if="searchRows" class="catalog-list">
          <SkeletonRow
            v-for="i in searchRows"
            :key="i"
            class="catalog-row"
            icon-size="28px"
            :secondary="false"
          />
        </div>
        <div v-else class="loading-search">
          <Block w="5rem" /><Block w="3.8rem" />
          <div><Block v-for="i in 3" :key="i" w="4.5rem" h="2.6rem" /></div>
        </div>
      </template>

      <template v-else-if="kind === 'detail'">
        <Block w="42%" h="1.8rem" />
        <div v-if="hasSubtitle" class="sheet-lede">
          <Block w="7rem" h="1.1rem" />
        </div>
        <div v-if="detail === 'pref-timezone'" class="search-field">
          <Block w="70%" h="1rem" />
        </div>
        <div v-if="detailHasOptions" class="option-list">
          <SkeletonRow
            v-for="i in detailCount"
            :key="i"
            class="catalog-row"
            icon-size=""
            trailing="1.8rem"
            :secondary="detail !== 'pref-language'"
          />
        </div>
        <dl v-else class="detail-facts">
          <div v-for="i in detailCount" :key="i">
            <Block w="26%" /><Block w="36%" />
          </div>
        </dl>
      </template>
    </div>
  </div>
</template>

<style scoped>
.page-skeleton {
  --td-skeleton-bg-color: color-mix(in srgb, var(--ink) 10%, var(--surface));
  --td-skeleton-row-spacing: 6px;
  --td-skeleton-animation-gradient: color-mix(
    in srgb,
    var(--surface) 48%,
    transparent
  );
  pointer-events: none;
}
.loading-stack,
.loading-metric,
.loading-choice,
.loading-search {
  display: grid;
  gap: 6px;
}
.loading-hero {
  background: var(--accent-panel);
  border-color: var(--accent-line);
}
.loading-hero::before,
.loading-hero::after {
  display: none;
}
.loading-metric {
  min-height: 5.8rem;
  align-content: center;
}
.loading-actions,
.loading-step {
  min-height: 44px;
}
.loading-tile {
  background: var(--td-skeleton-bg-color);
  border: none;
}
.loading-filter,
.loading-choice {
  display: grid;
  justify-items: center;
  align-content: center;
}
.loading-filter {
  min-height: 44px;
}
.loading-step {
  min-height: 55px;
}
.loading-search {
  gap: 16px;
}
.loading-search > div:last-child {
  display: flex;
  gap: 7px;
}
@media (prefers-reduced-motion: reduce) {
  .page-skeleton :deep(.t-skeleton__col::after) {
    animation: none;
  }
}
</style>
