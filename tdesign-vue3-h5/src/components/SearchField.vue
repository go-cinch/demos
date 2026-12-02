<script setup>
import { ref } from "vue";
import { Input as TInput } from "tdesign-mobile-vue/es/input/index.mjs";
import Icon from "./Icon.vue";
import { t } from "../lib/preferences";
const query = defineModel({ type: String, default: "" });
defineProps({ label: String, autofocus: Boolean });
const wrapper = ref(null);
function focus() {
  wrapper.value?.querySelector("input")?.focus({ preventScroll: true });
}
defineExpose({ focus });
</script>
<template>
  <div ref="wrapper" class="search-field">
    <Icon name="search" />
    <label class="search-input-label">
      <span class="sr-only">{{ label }}</span>
      <TInput
        v-model="query"
        type="search"
        enterkeyhint="search"
        :placeholder="label"
        :autofocus="autofocus"
        borderless
      />
    </label>
    <button
      v-if="query"
      type="button"
      class="search-clear-input"
      :aria-label="t('清空输入')"
      @click="
        query = '';
        focus();
      "
    >
      <Icon name="x" />
    </button>
  </div>
</template>
