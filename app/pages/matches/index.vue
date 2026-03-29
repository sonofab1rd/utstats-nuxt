<script setup lang="ts">
const route = useRoute()
const page = computed(() => Number(route.query.page) || 1)
const { data, pending, error } = await useFetch('/api/matches', {
  query: computed(() => ({ page: page.value, perPage: 20 }))
})

function fmtDate(d: string) {
  return d ? new Date(d).toLocaleString() : '—'
}
function fmtLen(secs: number) {
  if (!secs) return '—'
  const m = Math.floor(secs / 60); const s = secs % 60
  return `${m}:${String(s).padStart(2, '0')}`
}
</script>
<template>
  <div>
    <h1 class="page-title">Matches</h1>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Failed to load matches.</div>
    <template v-else>
      <p style="color:var(--text-muted);margin-bottom:0.5rem">
        {{ data?.total?.toLocaleString() }} total matches &mdash; Page {{ data?.page }} of {{ data?.pages }}
      </p>
      <div class="card" style="padding:0;overflow:auto">
        <table class="stats-table">
          <thead>
            <tr>
              <th>#</th><th>Date</th><th>Server</th><th>Type</th><th>Map</th>
              <th class="num">Players</th><th class="num">Kills</th><th class="num">Time</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="!data?.matches?.length">
              <td colspan="8" style="text-align:center;padding:1rem;color:var(--text-muted)">No matches found.</td>
            </tr>
            <tr v-for="m in data?.matches" :key="m.gm_num">
              <td><NuxtLink :to="`/matches/${m.gm_num}`">{{ m.gm_num }}</NuxtLink></td>
              <td>{{ fmtDate(m.gm_start) }}</td>
              <td>{{ m.sv_shortname || m.sv_name || '—' }}</td>
              <td>{{ m.tp_desc || '—' }}</td>
              <td>{{ m.mp_name || '—' }}</td>
              <td class="num">{{ m.gm_numplayers }}</td>
              <td class="num">{{ m.gm_kills }}</td>
              <td class="num">{{ fmtLen(m.gm_length) }}</td>
            </tr>
          </tbody>
        </table>
      </div>
      <Pagination :page="data?.page ?? 1" :pages="data?.pages ?? 1" base-url="/matches" />
    </template>
  </div>
</template>
