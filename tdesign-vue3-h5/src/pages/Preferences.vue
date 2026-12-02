<script setup>
import { Switch as TSwitch } from "tdesign-mobile-vue/es/switch/index.mjs";
import Icon from "../components/Icon.vue";
import { mode, prefs, t, zoneLabel } from "../lib/preferences";
import { openSheet } from "../lib/navigation";
defineProps({ data: Object });
</script>
<template>
  <section class="preference-group">
    <div class="section-heading">
      <h2>{{ t("通用") }}</h2>
    </div>
    <div class="preference-panel">
      <button
        v-for="item in [
          {
            id: 'language',
            icon: 'globe',
            label: '语言',
            value: prefs.language === 'zh-CN' ? '简体中文' : 'English',
          },
          {
            id: 'timezone',
            icon: 'file-clock',
            label: '时区',
            value: zoneLabel(prefs.zone),
          },
        ]"
        :key="item.id"
        class="preference-row"
        :data-open="'pref-' + item.id"
        aria-haspopup="dialog"
        @click="openSheet('pref-' + item.id)"
      >
        <span class="preference-icon"><Icon :name="item.icon" /></span
        ><strong>{{ t(item.label) }}</strong
        ><span class="preference-value">{{ item.value }}</span
        ><Icon name="chevron-right" />
      </button>
    </div>
  </section>
  <section class="preference-group appearance-settings">
    <div class="section-heading">
      <h2>{{ t("外观") }}</h2>
    </div>
    <div class="preference-panel">
      <div class="preference-block">
        <h3 id="mode-label">{{ t("明暗模式") }}</h3>
        <div class="mode-choices" role="group" aria-labelledby="mode-label">
          <button
            v-for="m in data.modes"
            :key="m.value"
            :data-pref-mode="m.value"
            :aria-pressed="prefs.mode === m.value"
            @click="prefs.mode = m.value"
          >
            <span
              class="mode-sample"
              :class="'mode-' + m.value"
              aria-hidden="true"
              ><span></span></span
            ><span>{{ t(m.label) }}</span>
          </button>
        </div>
      </div>
      <div class="preference-block">
        <h3 id="color-label">{{ t("主题色") }}</h3>
        <div class="swatch-choices" role="group" aria-labelledby="color-label">
          <button
            v-for="p in data.palettes"
            :key="p.value"
            :data-pref-palette="p.value"
            :aria-pressed="prefs.palette === p.value"
            @click="prefs.palette = p.value"
          >
            <span
              class="palette-sample"
              :data-theme="mode + '-' + p.value"
              aria-hidden="true"
            ></span
            ><span>{{ t(p.label) }}</span>
          </button>
        </div>
      </div>
      <div class="preference-block">
        <h3 id="corner-label">
          {{ t("圆角") }} <small class="preference-unit">px</small>
        </h3>
        <div class="corner-choices" role="group" aria-labelledby="corner-label">
          <button
            v-for="size in data.radii"
            :key="size"
            :data-pref-radius="size"
            :aria-pressed="prefs.radius === size"
            @click="prefs.radius = size"
          >
            <span
              :style="{ '--sample-radius': size + 'px' }"
              aria-hidden="true"
            ></span
            >{{ size }}
          </button>
        </div>
      </div>
      <div class="preference-block preference-step-row">
        <h3 id="size-label">{{ t("字体大小") }}</h3>
        <div class="font-stepper" role="group" aria-labelledby="size-label">
          <button
            :disabled="prefs.font <= 15"
            :aria-label="t('减小字体')"
            @click="prefs.font--"
          >
            −</button
          ><output>{{ prefs.font }} px</output
          ><button
            :disabled="prefs.font >= 22"
            :aria-label="t('增大字体')"
            @click="prefs.font++"
          >
            +
          </button>
        </div>
      </div>
      <div class="preference-block preference-step-row">
        <h3 id="motion-label">{{ t("减少动效") }}</h3>
        <TSwitch
          v-model="prefs.reduceMotion"
          role="switch"
          tabindex="0"
          aria-labelledby="motion-label"
          :aria-checked="prefs.reduceMotion"
          @keydown.space.prevent="prefs.reduceMotion = !prefs.reduceMotion"
          @keydown.enter.prevent="prefs.reduceMotion = !prefs.reduceMotion"
        />
      </div>
    </div>
  </section>
</template>
