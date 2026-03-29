<script setup lang="ts">
defineProps<{
  headers: Array<{ key: string; label: string; numeric?: boolean }>
  rows: any[]
  emptyMessage?: string
}>()
</script>
<template>
  <table class="stats-table">
    <thead>
      <tr>
        <th v-for="h in headers" :key="h.key" :class="h.numeric ? 'num' : ''">{{ h.label }}</th>
      </tr>
    </thead>
    <tbody>
      <tr v-if="rows.length === 0">
        <td :colspan="headers.length" style="text-align:center;color:var(--text-muted);padding:1.5rem">
          {{ emptyMessage || 'No data found.' }}
        </td>
      </tr>
      <tr v-for="(row, i) in rows" :key="i">
        <td v-for="h in headers" :key="h.key" :class="h.numeric ? 'num' : ''">
          <slot :name="h.key" :row="row" :val="row[h.key]">{{ row[h.key] ?? '—' }}</slot>
        </td>
      </tr>
    </tbody>
  </table>
</template>
