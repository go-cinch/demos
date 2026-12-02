<script setup>
import { computed, nextTick, onMounted, onUnmounted, ref, watch } from "vue";
import { TabBar, TabBarItem } from "tdesign-mobile-vue/es/tab-bar/index.mjs";
import { ToastPlugin as Toast } from "tdesign-mobile-vue/es/toast/index.mjs";
import Icon from "./components/Icon.vue";
import PageSkeleton from "./components/PageSkeleton.vue";
import DetailSheet from "./components/DetailSheet.vue";
import Retry from "./components/Retry.vue";
import Overview from "./pages/Overview.vue";
import Apps from "./pages/Apps.vue";
import Activity from "./pages/Activity.vue";
import Profile from "./pages/Profile.vue";
import Preferences from "./pages/Preferences.vue";
import Search from "./pages/Search.vue";
import {
  back,
  dismissSheet,
  go,
  openSearch,
  openSheet,
  page,
  searching,
  sheet,
} from "./lib/navigation";
import {
  formatTime,
  logoUrl,
  resetAppearance,
  sampleTime,
  t,
} from "./lib/preferences";
import { useFixture } from "./lib/mock";

const { data, failed, retry } = useFixture(page);
const environment = ref("生产环境");
const workspace = ref(null);
const searchButton = ref(null);
const pageTitle = ref(null);
const tabs = [
  { value: "home", label: "概览", icon: "panel-top" },
  { value: "apps", label: "应用", icon: "layout-grid" },
  { value: "activity", label: "动态", icon: "activity" },
  { value: "profile", label: "我的", icon: "user-round" },
];
const pages = {
  home: { title: "控制台", subtitle: "系统概览", component: Overview },
  apps: { title: "应用", subtitle: "管理后台服务与资源", component: Apps },
  activity: {
    title: "动态",
    subtitle: "系统事件与后台变更",
    component: Activity,
  },
  profile: { title: "我的", subtitle: "账户与环境", component: Profile },
  preferences: { title: "高级配置", component: Preferences },
};
const current = computed(() => pages[page.value]);
const tab = computed(() =>
  page.value === "preferences" ? "profile" : page.value,
);
watch(page, async () => {
  await nextTick();
  workspace.value.scrollTop = 0;
  pageTitle.value?.focus({ preventScroll: true });
});
watch(searching, async (open, previous) => {
  if (previous && !open) {
    await nextTick();
    searchButton.value?.focus({ preventScroll: true });
  }
});
let opener;
watch(
  sheet,
  async (open, previous) => {
    if (open && !previous) opener = document.activeElement;
    if (previous && !open) {
      await nextTick();
      if (opener?.isConnected && !opener.closest("[inert]"))
        opener.focus({ preventScroll: true });
    }
  },
  { flush: "sync" },
);
function keydown(event) {
  if (
    event.key === "Escape" &&
    !event.isComposing &&
    (sheet.value || searching.value)
  ) {
    event.preventDefault();
    if (sheet.value) dismissSheet();
    else back();
  }
}
function reset() {
  resetAppearance();
  Toast({ message: t("已恢复默认外观"), duration: 1200, direction: "row" });
}
onMounted(() => document.addEventListener("keydown", keydown));
onUnmounted(() => document.removeEventListener("keydown", keydown));
</script>

<template>
  <div class="shell">
    <header class="topbar" :inert="Boolean(sheet) || searching">
      <button
        class="workspace-switch"
        data-open="environment"
        :aria-label="'Cinch ' + t(environment) + ' ' + t('切换环境')"
        aria-haspopup="dialog"
        @click="openSheet('environment')"
      >
        <img class="brand-mark" :src="logoUrl" width="35" height="35" alt="" />
        <span class="workspace-name"
          ><strong>Cinch</strong
          ><span
            ><span id="environment-label">{{ t(environment) }}</span
            ><Icon name="chevrons-up-down" /></span
        ></span>
      </button>
      <div class="top-actions">
        <button
          ref="searchButton"
          class="icon-button"
          data-search-open
          :aria-label="t('搜索')"
          :aria-expanded="searching"
          aria-controls="search-screen"
          @click="openSearch"
        >
          <Icon name="search" />
        </button>
        <button
          class="icon-button notice-button"
          data-open="notifications"
          :aria-label="t('通知，1 条未读')"
          aria-haspopup="dialog"
          @click="openSheet('notifications')"
        >
          <Icon name="bell" /><span class="notice-dot"></span>
        </button>
      </div>
    </header>

    <main id="workspace" ref="workspace" :inert="Boolean(sheet) || searching">
      <section
        class="view"
        :class="{
          subpage: page !== 'home' && page !== 'preferences',
          'activity-page': page === 'activity',
          'preferences-page': page === 'preferences',
        }"
        :data-panel="page"
        aria-labelledby="page-title"
      >
        <template v-if="page === 'preferences'">
          <button class="preferences-back" @click="go('profile')">
            <Icon name="arrow-right" />{{ t("我的") }}
          </button>
          <header class="preferences-heading">
            <h1 id="page-title" ref="pageTitle" tabindex="-1">
              {{ t(current.title) }}
            </h1>
            <button class="text-button preferences-reset" @click="reset">
              {{ t("恢复默认外观") }}
            </button>
          </header>
        </template>
        <header v-else class="page-heading">
          <div>
            <h1 id="page-title" ref="pageTitle" tabindex="-1">
              {{ t(current.title) }}
            </h1>
            <p>{{ t(current.subtitle) }}</p>
          </div>
          <time
            v-if="page === 'home'"
            class="date-stamp"
            :datetime="formatTime(data?.sampleTime || sampleTime, 'date-key')"
            ><span>{{
              formatTime(data?.sampleTime || sampleTime, "date")
            }}</span
            ><small>{{
              formatTime(data?.sampleTime || sampleTime, "weekday")
            }}</small></time
          >
        </header>
        <Retry v-if="failed" @retry="retry" />
        <PageSkeleton v-else-if="!data" :kind="page" />
        <component v-else :is="current.component" :data="data" />
      </section>
    </main>

    <nav
      class="dock-nav"
      :aria-label="t('主导航')"
      :inert="Boolean(sheet) || searching"
    >
      <TabBar
        class="dock"
        :value="tab"
        :fixed="false"
        :bordered="false"
        :split="false"
        :safe-area-inset-bottom="false"
        @change="go"
      >
        <TabBarItem
          v-for="item in tabs"
          :key="item.value"
          class="dock-item"
          :value="item.value"
          :data-tab="item.value"
          tabindex="0"
          :aria-current="item.value === tab ? 'page' : undefined"
          @keydown.enter.prevent="go(item.value)"
          @keydown.space.prevent="go(item.value)"
        >
          <template #icon
            ><span class="dock-icon"><Icon :name="item.icon" /></span></template
          >{{ t(item.label) }}
        </TabBarItem>
      </TabBar>
    </nav>
    <Search v-if="searching" :inert="Boolean(sheet)" />
    <DetailSheet v-model:environment="environment" />
  </div>
</template>
