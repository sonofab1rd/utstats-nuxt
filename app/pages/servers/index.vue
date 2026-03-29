<script setup lang="ts">
const { data, pending, error } = await useFetch('/api/servers')
function fmtDate(d: string) { return d ? new Date(d).toLocaleDateString() : '—' }
function fmtHours(secs: number) {
  if (!secs) return '—'
  return `${Math.floor(secs/3600)}h`
}
</script>
<template>
  <div>
    <h1 class="page-title">Servers</h1>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Failed to load servers.</div>
    <template v-else>
      <div class="card" style="padding:0;overflow:auto">
        <table class="stats-table">
          <thead>
            <tr>
              <th>Server</th><th>Address</th><th class="num">Matches</th>
              <th class="num">Frags</th><th class="num">Time</th><th>Last Match</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="!data?.servers?.length">
              <td colspan="6" style="text-align:center;padding:1rem;color:var(--text-muted)">No servers found.</td>
            </tr>
            <tr v-for="s in data?.servers" :key="s.sv_num">
              <td><NuxtLink :to="`/servers/${s.sv_num}`">{{ s.sv_name }}</NuxtLink></td>
              <td style="font-size:0.8rem;color:var(--text-muted)">{{ s.sv_addr || '—' }}</td>
              <td class="num">{{ s.sv_matches }}</td>
              <td class="num">{{ Number(s.sv_frags).toLocaleString() }}</td>
              <td class="num">{{ fmtHours(s.sv_time) }}</td>
              <td>{{ fmtDate(s.sv_lastmatch) }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </template>
  </div>
</template>
