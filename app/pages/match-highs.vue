<script setup lang="ts">
const { data, pending, error } = await useFetch('/api/match-highs')

function fmtDate(d: string) { return d ? new Date(d).toLocaleDateString() : '—' }
function fmtLen(secs: number) {
  if (!secs) return '—'
  const m = Math.floor(secs / 60); const s = secs % 60
  return `${m}:${String(s).padStart(2,'0')}`
}
</script>
<template>
  <div>
    <h1 class="page-title">Match Highs</h1>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Failed to load match highs.</div>
    <template v-else>
      <div v-for="[title, matches] in [['Most Kills', data?.mostKills], ['Most Players', data?.mostPlayers], ['Longest Matches', data?.longestMatches]]" :key="title as string" class="card" style="padding:0;overflow:auto;margin-bottom:1rem">
        <div class="card-title" style="padding:0.75rem 1rem">{{ title }}</div>
        <table class="stats-table">
          <thead>
            <tr>
              <th>#</th><th>Date</th><th>Map</th><th>Type</th><th>Server</th>
              <th class="num">Players</th><th class="num">Kills</th><th class="num">Time</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(m, i) in (matches as any[])" :key="m.gm_num">
              <td><NuxtLink :to="`/matches/${m.gm_num}`">{{ m.gm_num }}</NuxtLink></td>
              <td>{{ fmtDate(m.gm_start) }}</td>
              <td>{{ m.mp_name || '—' }}</td>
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
