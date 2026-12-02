import { ref, shallowRef, toValue, watch } from "vue";

// Each navigation has its own abortable request, including when a sheet changes record.
export function useFixture(source) {
  const data = shallowRef(null);
  const failed = ref(false);
  const attempt = ref(0);
  watch(
    [() => toValue(source), attempt],
    async ([path], previous, onCleanup) => {
      const controller = new AbortController();
      let timer;
      onCleanup(() => {
        controller.abort();
        clearTimeout(timer);
      });
      data.value = null;
      failed.value = false;
      if (!path) return;
      try {
        const response = await fetch(
          import.meta.env.BASE_URL + "mock/" + path + ".json",
          { signal: controller.signal },
        );
        if (!response.ok) throw new Error(String(response.status));
        const result = await response.json();
        if (controller.signal.aborted) return;
        timer = setTimeout(() => {
          data.value = result;
        }, 280);
      } catch {
        if (!controller.signal.aborted) failed.value = true;
      }
    },
    { immediate: true, flush: "sync" },
  );
  return {
    data,
    failed,
    retry: () => {
      attempt.value++;
    },
  };
}
