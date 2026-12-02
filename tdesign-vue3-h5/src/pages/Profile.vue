<script setup>
import CatalogRow from "../components/CatalogRow.vue";
import { t } from "../lib/preferences";
defineProps({ data: Object });
</script>
<template>
  <div class="profile-card">
    <span class="avatar" aria-hidden="true">{{ data.initials }}</span
    ><span class="row-text"
      ><strong>{{ data.name }}</strong
      ><small>{{ t(data.role) }}</small></span
    >
  </div>
  <div class="catalog-list profile-actions">
    <CatalogRow v-for="row in data.actions" :key="row.target" :row="row" />
  </div>
</template>
