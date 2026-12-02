<script setup>
import { nextTick, ref, watch } from "vue";
import { Popup as TPopup } from "tdesign-mobile-vue/es/popup/index.mjs";
import Icon from "./Icon.vue";
import CatalogRow from "./CatalogRow.vue";
import TimeZonePicker from "./TimeZonePicker.vue";
import Retry from "./Retry.vue";
import PageSkeleton from "./PageSkeleton.vue";
import { dismissSheet, sheet } from "../lib/navigation";
import { display, prefs, t } from "../lib/preferences";
import { useFixture } from "../lib/mock";
const environment = defineModel("environment", { type: String });
const { data, failed, retry } = useFixture(() =>
  sheet.value ? "details/" + sheet.value : "",
);
const panel = ref(null);
const closeButton = ref(null);
function selectOption(value) {
  if (sheet.value === "environment") environment.value = value;
  else if (sheet.value === "pref-language") prefs.language = value;
  dismissSheet();
}
watch(data, async (result) => {
  if (!result) return;
  await nextTick();
  const dialog = panel.value?.closest("[role=dialog]");
  if (dialog) dialog.scrollTop = 0;
  panel.value?.querySelector("h2")?.focus({ preventScroll: true });
});
function trap(event) {
  const items = [
    ...panel.value.querySelectorAll(
      'button:not([disabled]), input:not([disabled]), [tabindex="0"]',
    ),
  ];
  const first = items[0],
    last = items.at(-1);
  if (
    event.shiftKey &&
    (event.target === first || !items.includes(event.target))
  ) {
    event.preventDefault();
    last?.focus();
  } else if (!event.shiftKey && event.target === last) {
    event.preventDefault();
    first?.focus();
  }
}
</script>
<template>
  <TPopup
    id="detail-sheet"
    :visible="Boolean(sheet)"
    placement="bottom"
    :duration="prefs.reduceMotion ? 0 : 170"
    :overlay-props="{ style: { background: 'var(--scrim)' } }"
    :close-btn="false"
    :prevent-scroll-through="false"
    role="dialog"
    aria-modal="true"
    :aria-label="data ? t(data.title) : t('加载中')"
    @close="dismissSheet"
    @open="nextTick(() => closeButton?.focus({ preventScroll: true }))"
    @keydown.tab="trap"
  >
    <div ref="panel" class="sheet-panel">
      <button
        ref="closeButton"
        class="icon-button sheet-close"
        :aria-label="t('关闭')"
        @click="dismissSheet"
      >
        <Icon name="x" />
      </button>
      <Retry v-if="failed" @retry="retry" />
      <PageSkeleton v-else-if="!data" kind="detail" :detail="sheet" />
      <template v-else>
        <h2 id="sheet-title" tabindex="-1">{{ t(data.title) }}</h2>
        <p v-if="data.subtitle" class="sheet-lede">
          <span v-if="sheet === 'system'" class="online-dot"></span
          >{{ t(data.subtitle) }}
        </p>
        <TimeZonePicker
          v-if="sheet === 'pref-timezone'"
          :common="data.common"
        />
        <div
          v-if="data.options"
          class="option-list preference-options"
          role="group"
          aria-labelledby="sheet-title"
        >
          <button
            v-for="opt in data.options"
            :key="opt.value"
            class="catalog-row"
            :data-environment="sheet === 'environment' ? opt.value : undefined"
            :data-pref-language="
              sheet === 'pref-language' ? opt.value : undefined
            "
            :aria-pressed="
              (sheet === 'environment' ? environment : prefs.language) ===
              opt.value
            "
            @click="selectOption(opt.value)"
          >
            <span class="row-text"
              ><strong>{{ t(opt.label) }}</strong
              ><small v-if="opt.description">{{ opt.description }}</small></span
            ><Icon name="check" />
          </button>
        </div>
        <dl v-if="data.facts" class="detail-facts">
          <div v-for="item in data.facts" :key="item.label">
            <dt>{{ t(item.label) }}</dt>
            <dd>
              <span :class="item.badgeClass">{{ display(item.value) }}</span>
            </dd>
          </div>
        </dl>
        <ul v-if="data.list" class="detail-list">
          <li v-for="item in data.list" :key="item.label">
            <span
              >{{ t(item.label)
              }}<small v-if="item.description">{{
                display(item.description)
              }}</small></span
            ><span :class="item.badgeClass">{{ display(item.value) }}</span>
          </li>
        </ul>
        <template v-if="data.rows">
          <template v-if="data.list || sheet === 'notifications'"
            ><CatalogRow
              v-for="r in data.rows"
              :key="r.target"
              :class="{ 'sheet-link': sheet === 'notifications' }"
              :row="r"
          /></template>
          <div v-else class="option-list">
            <CatalogRow v-for="r in data.rows" :key="r.target" :row="r" />
          </div>
        </template>
      </template>
    </div>
  </TPopup>
</template>
