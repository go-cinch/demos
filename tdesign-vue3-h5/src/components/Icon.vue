<script setup>
defineProps({ name: { type: String, required: true } });
</script>
<template>
  <i class="icon" :class="'icon-' + name" aria-hidden="true"></i>
</template>
