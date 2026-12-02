<script setup>
import Icon from "./Icon.vue";
import { display, t } from "../lib/preferences";
import { go, openSheet } from "../lib/navigation";
defineProps({ row: { type: Object, required: true } });
defineEmits(["choose"]);
</script>
<template>
  <button
    type="button"
    class="catalog-row"
    :data-open="row.target"
    :aria-haspopup="row.target === 'preferences' ? undefined : 'dialog'"
    @click="
      $emit('choose');
      row.target === 'preferences' ? go('preferences') : openSheet(row.target);
    "
  >
    <span v-if="row.icon" :class="row.tone"><Icon :name="row.icon" /></span>
    <span class="row-text"
      ><strong>{{ t(row.title) }}</strong
      ><small v-if="row.description">{{
        display(row.description)
      }}</small></span
    >
    <span v-if="row.badge" :class="row.badgeClass">{{ t(row.badge) }}</span>
    <Icon name="chevron-right" />
  </button>
</template>
