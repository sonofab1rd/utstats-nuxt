<script setup lang="ts">
const { data, pending, error } = await useFetch('/api/totals')

function fmtNum(n: any) { return n != null ? Number(n).toLocaleString() : '—' }
function fmtTime(secs: number) {
  if (!secs) return '—'
  const h = Math.floor(secs / 3600)
  const d = Math.floor(h / 24)
  return d > 0 ? `${d}d ${h % 24}h` : `${h}h`
}
</script>
<template>
  <div>
    <h1 class="page-title">Global Totals</h1>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Failed to load totals.</div>
    <template v-else-if="data?.totals">
      <div class="grid-3">
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_matches) }}</div><div class="stat-lbl">Total Matches</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_players) }}</div><div class="stat-lbl">Total Players</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_score) }}</div><div class="stat-lbl">Total Score</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_kills) }}</div><div class="stat-lbl">Total Kills</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_deaths) }}</div><div class="stat-lbl">Total Deaths</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_suicides) }}</div><div class="stat-lbl">Total Suicides</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_teamkills) }}</div><div class="stat-lbl">Team Kills</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtNum(data.totals.tl_headshots) }}</div><div class="stat-lbl">Headshots</div></div>
        <div class="stat-box"><div class="stat-val">{{ fmtTime(data.totals.tl_playertime) }}</div><div class="stat-lbl">Player Time</div></div>
      </div>
    </template>
    <div v-else class="card"><p style="color:var(--text-muted)">No totals data available.</p></div>
  </div>
</template>
