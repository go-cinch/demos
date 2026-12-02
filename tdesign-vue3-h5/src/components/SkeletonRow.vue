<script setup>
import { Skeleton as TSkeleton } from "tdesign-mobile-vue/es/skeleton/index.mjs";

defineProps({
  iconSize: { type: String, default: "33px" },
  secondary: { type: Boolean, default: true },
  trailing: { type: String, default: "" },
  round: Boolean,
});
</script>

<template>
  <div>
    <TSkeleton
      v-if="iconSize"
      animation="gradient"
      :row-col="[{ size: iconSize, type: round ? 'circle' : 'rect' }]"
    />
    <TSkeleton
      class="row-text"
      animation="gradient"
      :row-col="
        secondary
          ? [
              { width: '47%', height: '.85rem' },
              { width: '35%', height: '.65rem' },
            ]
          : [{ width: '42%', height: '.85rem' }]
      "
    />
    <TSkeleton
      v-if="trailing"
      animation="gradient"
      :row-col="[{ width: trailing, height: '.7rem' }]"
    />
  </div>
</template>
