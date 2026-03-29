<script setup lang="ts">
const props = defineProps<{ team: number }>()
const labels = ['Red', 'Blue', 'Green', 'Gold']
const classes = ['badge-red', 'badge-blue', 'badge-green', 'badge-gold']
</script>
<template>
  <span class="badge" :class="classes[team] || 'badge-red'">{{ labels[team] ?? `T${team}` }}</span>
</template>
