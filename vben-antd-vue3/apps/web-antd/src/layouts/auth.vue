<script lang="ts" setup>
import { computed } from 'vue';

import { AuthPageLayout } from '@vben/layouts';
import { preferences, usePreferences } from '@vben/preferences';

import { $t } from '#/locales';

import AuthJourney from './auth-journey.vue';

const { authPanelLeft, isDark } = usePreferences();
const loginAnimationDurationMs = Number(
  '2000',
);
const appName = computed(() => preferences.app.name);
const logo = computed(() => preferences.logo.source);
const logoDark = computed(() => preferences.logo.sourceDark);
const logoTintSrc = computed(() => preferences.logo.tintSource || '');
</script>

<template>
  <AuthPageLayout
    :app-name="appName"
    :logo="logo"
    :logo-dark="logoDark"
    :logo-tint-src="logoTintSrc"
    illustration-full-bleed
    :page-description="$t('authentication.pageDesc')"
    :page-title="$t('authentication.pageTitle')"
  >
    <template #illustration>
      <AuthJourney
        :dark="isDark"
        :duration-ms="loginAnimationDurationMs"
        :form-on-left="authPanelLeft"
      />
    </template>
  </AuthPageLayout>
</template>
