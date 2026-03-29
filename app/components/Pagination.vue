<script setup lang="ts">
const props = defineProps<{
  page: number
  pages: number
  baseUrl: string
  query?: Record<string, any>
}>()

function pageUrl(p: number) {
  const params = new URLSearchParams({ ...props.query, page: String(p) })
  return `${props.baseUrl}?${params.toString()}`
}

const visiblePages = computed(() => {
  const range: number[] = []
  const start = Math.max(1, props.page - 3)
  const end = Math.min(props.pages, props.page + 3)
  for (let i = start; i <= end; i++) range.push(i)
  return range
})
</script>

<template>
  <div class="pagination" v-if="pages > 1">
    <NuxtLink :class="['', page <= 1 ? 'disabled' : '']" :to="pageUrl(page - 1)">&laquo;</NuxtLink>
    <NuxtLink v-if="visiblePages[0] > 1" :to="pageUrl(1)">1</NuxtLink>
    <span v-if="visiblePages[0] > 2">…</span>
    <NuxtLink
      v-for="p in visiblePages"
      :key="p"
      :class="p === page ? 'active' : ''"
      :to="pageUrl(p)"
    >{{ p }}</NuxtLink>
    <span v-if="visiblePages[visiblePages.length - 1] < pages - 1">…</span>
    <NuxtLink v-if="visiblePages[visiblePages.length - 1] < pages" :to="pageUrl(pages)">{{ pages }}</NuxtLink>
    <NuxtLink :class="page >= pages ? 'disabled' : ''" :to="pageUrl(page + 1)">&raquo;</NuxtLink>
  </div>
</template>
