<script setup lang="ts">
const { data, pending, error } = await useFetch('/api/stats')

function formatTime(secs: number) {
  if (!secs) return '0:00'
  const h = Math.floor(secs / 3600)
  const m = Math.floor((secs % 3600) / 60)
  const s = secs % 60
  return h > 0 ? `${h}h ${m}m` : `${m}m ${s}s`
}

function fmtNum(n: any) {
  return n != null ? Number(n).toLocaleString() : '—'
}

const maxActivity = computed(() => {
  if (!data.value?.hourlyActivity) return 1
  return Math.max(...data.value.hourlyActivity, 1)
})
</script>

<template>
  <div>
    <h1 class="page-title">Dashboard</h1>
    <div v-if="pending" class="loading">Loading stats...</div>
    <div v-else-if="error" class="error-msg">Failed to load stats.</div>
    <template v-else>
      <!-- Global Stats -->
      <div class="card">
        <div class="card-title">Global Statistics</div>
        <div class="grid-3" style="margin-bottom:0.5rem">
          <div class="stat-box">
            <div class="stat-val">{{ fmtNum(data?.totals?.tl_matches) }}</div>
            <div class="stat-lbl">Total Matches</div>
          </div>
          <div class="stat-box">
            <div class="stat-val">{{ fmtNum(data?.totals?.tl_players) }}</div>
            <div class="stat-lbl">Total Players</div>
          </div>
          <div class="stat-box">
            <div class="stat-val">{{ fmtNum(data?.servers) }}</div>
            <div class="stat-lbl">Servers</div>
          </div>
        </div>
        <table class="stats-table" style="margin-top:0.75rem">
          <thead>
            <tr>
              <th>Score</th><th>Kills</th><th>Team Kills</th>
              <th>Suicides</th><th>Headshots</th><th>Hours Played</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td class="num">{{ fmtNum(data?.totals?.tl_score) }}</td>
              <td class="num">{{ fmtNum(data?.totals?.tl_kills) }}</td>
              <td class="num">{{ fmtNum(data?.totals?.tl_teamkills) }}</td>
              <td class="num">{{ fmtNum(data?.totals?.tl_suicides) }}</td>
              <td class="num">{{ fmtNum(data?.totals?.tl_headshots) }}</td>
              <td class="num">{{ fmtNum(Math.floor((data?.totals?.tl_playertime || 0) / 3600)) }}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Last Match -->
      <div class="card" v-if="data?.lastMatch">
        <div class="card-title">Last Match Logged</div>
        <p>
          <NuxtLink :to="`/matches/${data.lastMatch.gm_num}`">
            Match #{{ data.lastMatch.gm_num }}
          </NuxtLink>
          on <strong>{{ data.lastMatch.mp_name }}</strong>
          ({{ data.lastMatch.tp_desc }})
          via <em>{{ data.lastMatch.sv_name }}</em>
          &mdash; {{ new Date(data.lastMatch.gm_start).toLocaleString() }}
        </p>
      </div>

      <!-- Hourly Activity -->
      <div class="card">
        <div class="card-title">Hourly Match Activity (UTC)</div>
        <div class="activity-chart">
          <div class="activity-bar-wrap" v-for="(count, hour) in data?.hourlyActivity" :key="hour">
            <div
              class="activity-bar"
              :style="{ height: Math.max(2, Math.round((count / maxActivity) * 64)) + 'px' }"
              :title="`${hour}:00 — ${count} matches`"
            />
            <span class="activity-label">{{ hour }}</span>
          </div>
        </div>
      </div>
    </template>
  </div>
</template>
