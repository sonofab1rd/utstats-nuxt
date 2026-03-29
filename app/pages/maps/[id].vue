<script setup lang="ts">
const route = useRoute()
const { data, pending, error } = await useFetch(`/api/maps/${route.params.id}`)
function fmtDate(d: string) { return d ? new Date(d).toLocaleString() : '—' }
function fmtLen(secs: number) {
  if (!secs) return '—'
  const m = Math.floor(secs / 60); const s = secs % 60
  return `${m}:${String(s).padStart(2,'0')}`
}
</script>
<template>
  <div>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Map not found.</div>
    <template v-else-if="data">
      <h1 class="page-title">{{ data.map.mp_name }}</h1>
      <div class="grid-2">
        <div class="card">
          <div class="card-title">Map Info</div>
          <table class="stats-table">
            <tbody>
              <tr><td>Name</td><td>{{ data.map.mp_name }}</td></tr>
              <tr><td>Description</td><td>{{ data.map.mp_desc || '—' }}</td></tr>
              <tr><td>Author</td><td>{{ data.map.mp_author || '—' }}</td></tr>
              <tr><td>Total Matches</td><td>{{ data.map.mp_matches }}</td></tr>
              <tr><td>Total Kills</td><td>{{ Number(data.map.mp_kills).toLocaleString() }}</td></tr>
              <tr><td>Last Match</td><td>{{ fmtDate(data.map.mp_lastmatch) }}</td></tr>
            </tbody>
          </table>
        </div>
      </div>
      <div class="card" v-if="data.recentMatches?.length" style="padding:0;overflow:auto">
        <div class="card-title" style="padding:0.75rem 1rem">Recent Matches</div>
        <table class="stats-table">
          <thead>
            <tr>
              <th>#</th><th>Date</th><th>Type</th><th>Server</th>
              <th class="num">Players</th><th class="num">Kills</th><th class="num">Time</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="m in data.recentMatches" :key="m.gm_num">
              <td><NuxtLink :to="`/matches/${m.gm_num}`">{{ m.gm_num }}</NuxtLink></td>
              <td>{{ fmtDate(m.gm_start) }}</td>
              <td>{{ m.tp_desc || '—' }}</td>
              <td>{{ m.sv_name || '—' }}</td>
              <td class="num">{{ m.gm_numplayers }}</td>
              <td class="num">{{ m.gm_kills }}</td>
              <td class="num">{{ fmtLen(m.gm_length) }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </template>
  </div>
</template>
