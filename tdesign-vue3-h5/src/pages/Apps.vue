<script setup>
import Icon from "../components/Icon.vue";
import CatalogRow from "../components/CatalogRow.vue";
import { t } from "../lib/preferences";
import { openSheet } from "../lib/navigation";
defineProps({ data: Object });
</script>
<template>
  <button
    class="catalog-feature"
    :data-open="data.feature.target"
    aria-haspopup="dialog"
    @click="openSheet(data.feature.target)"
  >
    <span :class="data.feature.tone"><Icon :name="data.feature.icon" /></span>
    <span class="row-text"
      ><strong>{{ t(data.feature.title) }}</strong
      ><small>{{ t(data.feature.description) }}</small></span
    >
    <span class="catalog-health"
      ><strong>{{ data.feature.health }}</strong
      ><small>{{ t("在线") }}</small></span
    ><Icon name="arrow-up-right" />
  </button>
  <section
    v-for="group in data.groups"
    :key="group.title"
    class="catalog-group"
  >
    <div class="section-heading">
      <h2>{{ t(group.title) }}</h2>
    </div>
    <div class="catalog-list">
      <CatalogRow v-for="row in group.rows" :key="row.target" :row="row" />
    </div>
  </section>
</template>
