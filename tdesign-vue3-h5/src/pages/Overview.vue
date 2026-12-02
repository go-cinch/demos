<script setup>
import Icon from "../components/Icon.vue";
import EventRow from "../components/EventRow.vue";
import Trends from "../components/Trends.vue";
import { go, openSheet } from "../lib/navigation";
import { t } from "../lib/preferences";
defineProps({ data: Object });
</script>
<template>
  <button
    class="system-card"
    type="button"
    data-open="system"
    aria-haspopup="dialog"
    @click="openSheet('system')"
  >
    <span class="system-card-top"
      ><span class="system-badge"
        ><span class="online-dot"></span>{{ t("实时状态") }}</span
      ><span class="system-arrow"><Icon name="arrow-up-right" /></span
    ></span>
    <span class="system-copy"
      ><strong>{{ t(data.health.status) }}</strong
      ><span
        ><b>{{ data.health.online }} / {{ data.health.total }}</b>
        {{ t("个服务在线") }}</span
      ></span
    >
    <span class="system-card-bottom"
      ><span class="uptime-caption"
        ><span>{{ t("24 小时可用率") }}</span
        ><strong>{{ data.health.uptime }}</strong></span
      ><span class="uptime-strip" aria-hidden="true"></span
    ></span>
  </button>
  <section class="metrics" :aria-label="t('过去 24 小时指标')">
    <article v-for="m in data.metrics" :key="m.label" class="metric">
      <h2>{{ t(m.label) }}</h2>
      <div class="metric-number">
        {{ m.value }}<span>{{ m.unit }}</span>
      </div>
      <div class="metric-meta">
        <span :class="'metric-' + m.direction"
          ><Icon
            :name="m.direction === 'up' ? 'arrow-up-right' : 'arrow-down-left'"
          /><span class="sr-only">{{
            t(m.direction === "up" ? "上升" : "下降")
          }}</span>
          {{ m.change }}</span
        ><span>{{ t("较昨日") }}</span>
      </div>
      <div v-if="m.bars" class="metric-bars" aria-hidden="true">
        <span
          v-for="(v, i) in m.bars"
          :key="i"
          :style="{ '--value': v + '%' }"
        ></span>
      </div>
      <div v-else class="metric-line" aria-hidden="true"></div>
    </article>
  </section>
  <button
    class="pending-strip"
    type="button"
    data-open="pending"
    aria-haspopup="dialog"
    @click="openSheet('pending')"
  >
    <span class="event-icon event-warn"><Icon name="zap" /></span>
    <span class="row-text"
      ><strong>{{ t(data.pending.title) }}</strong
      ><small>{{ t(data.pending.summary) }}</small></span
    >
    <span class="pending-count">{{ t(data.pending.count) }}</span
    ><Icon name="chevron-right" />
  </button>
  <section class="quick-section">
    <div class="section-heading">
      <h2>{{ t("常用应用") }}</h2>
      <button class="text-button" @click="go('apps')">
        {{ t("全部应用") }}<Icon name="arrow-right" />
      </button>
    </div>
    <div class="quick-grid">
      <button
        v-for="a in data.quick"
        :key="a.target"
        class="quick-action"
        :data-open="a.target"
        aria-haspopup="dialog"
        @click="openSheet(a.target)"
      >
        <span :class="a.tone"><Icon :name="a.icon" /></span
        ><span>{{ t(a.title) }}</span>
      </button>
    </div>
  </section>
  <section class="activity-section">
    <div class="section-heading">
      <h2>{{ t("最近动态") }}</h2>
      <button class="text-button" @click="go('activity')">
        {{ t("查看全部") }}<Icon name="arrow-right" />
      </button>
    </div>
    <ul class="event-list">
      <li v-for="e in data.recent" :key="e.target"><EventRow :event="e" /></li>
    </ul>
  </section>
  <Trends :trends="data.trends" :sample="data.sampleTime" />
  <section class="service-section">
    <div class="section-heading">
      <h2>{{ t("核心服务") }}</h2>
      <button
        class="text-button"
        aria-haspopup="dialog"
        @click="openSheet('system')"
      >
        {{ t("查看状态") }}<Icon name="arrow-right" />
      </button>
    </div>
    <div class="service-board">
      <div class="service-labels">
        <span>{{ t("服务") }}</span
        ><span>{{ t("近 15 分钟 P95") }}</span>
      </div>
      <ul>
        <li v-for="s in data.services" :key="s.target">
          <button
            class="service-row"
            :data-open="s.target"
            aria-haspopup="dialog"
            @click="openSheet(s.target)"
          >
            <span :class="s.tone"><Icon :name="s.icon" /></span
            ><span class="row-text"
              ><strong>{{ t(s.title) }}</strong
              ><small>{{ s.description }}</small></span
            >
            <span class="service-reading"
              ><strong>{{ s.latency }} <small>ms</small></strong
              ><span class="service-status">{{ t(s.status) }}</span></span
            >
          </button>
        </li>
      </ul>
    </div>
  </section>
</template>
