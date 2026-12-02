<script setup>
import { Button as TButton } from "tdesign-mobile-vue/es/button/index.mjs";
import { t } from "../lib/preferences";
defineEmits(["retry"]);
</script>
<template>
  <div class="retry-box" role="status">
    <span>{{ t("加载失败") }}</span
    ><TButton variant="outline" size="small" @click="$emit('retry')">{{
      t("重试")
    }}</TButton>
  </div>
</template>
