<script setup lang="ts">
const route = useRoute()
const { data, pending, error } = await useFetch(`/api/servers/${route.params.id}`)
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
    <div v-else-if="error" class="error-msg">Server not found.</div>
    <template v-else-if="data">
      <h1 class="page-title">{{ data.server.sv_name }}</h1>
      <div class="card">
        <div class="card-title">Server Info</div>
        <table class="stats-table">
          <tbody>
            <tr><td>Name</td><td>{{ data.server.sv_name }}</td></tr>
            <tr><td>Address</td><td>{{ data.server.sv_addr || '—' }}</td></tr>
            <tr><td>Admin</td><td>{{ data.server.sv_admin || '—' }}</td></tr>
            <tr><td>Total Matches</td><td>{{ data.server.sv_matches }}</td></tr>
            <tr><td>Total Frags</td><td>{{ Number(data.server.sv_frags).toLocaleString() }}</td></tr>
            <tr><td>Last Match</td><td>{{ fmtDate(data.server.sv_lastmatch) }}</td></tr>
          </tbody>
        </table>
      </div>
      <div class="card" v-if="data.recentMatches?.length" style="padding:0;overflow:auto">
        <div class="card-title" style="padding:0.75rem 1rem">Recent Matches</div>
        <table class="stats-table">
          <thead>
            <tr>
              <th>#</th><th>Date</th><th>Map</th><th>Type</th>
              <th class="num">Players</th><th class="num">Kills</th><th class="num">Time</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="m in data.recentMatches" :key="m.gm_num">
              <td><NuxtLink :to="`/matches/${m.gm_num}`">{{ m.gm_num }}</NuxtLink></td>
              <td>{{ fmtDate(m.gm_start) }}</td>
              <td>{{ m.mp_name || '—' }}</td>
              <td>{{ m.tp_desc || '—' }}</td>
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
