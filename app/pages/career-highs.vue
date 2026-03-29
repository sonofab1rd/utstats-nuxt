<script setup lang="ts">
const { data, pending, error } = await useFetch('/api/career-highs')

function fmtVal(key: string, val: any) {
  if (val == null) return '—'
  const n = Number(val)
  if (key === 'efficiency') return n.toFixed(1) + '%'
  if (key === 'fph') return n.toFixed(1)
  if (key === 'time') {
    const h = Math.floor(n / 3600); const m = Math.floor((n % 3600) / 60)
    return `${h}h ${m}m`
  }
  return n.toLocaleString()
}
</script>
<template>
  <div>
    <h1 class="page-title">Career Highs</h1>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Failed to load career highs.</div>
    <template v-else>
      <div class="grid-2">
        <div class="card" v-for="cat in data?.categories" :key="cat.key" style="padding:0;overflow:auto">
          <div class="card-title" style="padding:0.75rem 1rem">{{ cat.label }}</div>
          <table class="stats-table">
            <thead>
              <tr><th class="rank-col">#</th><th>Player</th><th class="num">{{ cat.label }}</th></tr>
            </thead>
            <tbody>
              <tr v-for="(p, i) in data?.highs[cat.key]" :key="p.pnum">
                <td class="rank-col">{{ i + 1 }}</td>
                <td>
                  <NuxtLink :to="`/players/${p.pnum}`">{{ p.plr_name }}</NuxtLink>
                  <span v-if="p.plr_bot" class="bot-tag"> (bot)</span>
                </td>
                <td class="num">{{ fmtVal(cat.key, p.value) }}</td>
              </tr>
              <tr v-if="!data?.highs[cat.key]?.length">
                <td colspan="3" style="text-align:center;color:var(--text-muted);padding:0.75rem">No data</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </template>
  </div>
</template>
