<script setup>
import Icon from "./Icon.vue";
import { openSheet } from "../lib/navigation";
import { formatTime, t } from "../lib/preferences";
defineProps({ event: { type: Object, required: true } });
</script>
<template>
  <button
    class="event-row"
    type="button"
    :data-open="event.target"
    aria-haspopup="dialog"
    @click="openSheet(event.target)"
  >
    <span :class="event.tone"><Icon :name="event.icon" /></span>
    <span class="row-text"
      ><strong>{{ t(event.title) }}</strong
      ><small
        >{{ t(event.description) }}
        <b v-if="event.version">{{ event.version }}</b></small
      ></span
    >
    <span v-if="event.badge" class="activity-event-meta"
      ><time class="event-time" :datetime="event.time">{{
        formatTime(event.time)
      }}</time
      ><span :class="event.badgeClass">{{ t(event.badge) }}</span></span
    >
    <time v-else class="event-time" :datetime="event.time">{{
      formatTime(event.time)
    }}</time>
  </button>
</template>
