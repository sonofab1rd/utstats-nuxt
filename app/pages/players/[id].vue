<script setup lang="ts">
const route = useRoute()
const { data, pending, error } = await useFetch(`/api/players/${route.params.id}`)

function fmtTime(secs: number) {
  if (!secs) return '—'
  const h = Math.floor(secs / 3600)
  const m = Math.floor((secs % 3600) / 60)
  return `${h}h ${m}m`
}
function fmtDate(d: string) { return d ? new Date(d).toLocaleString() : '—' }
function fmtLen(secs: number) {
  if (!secs) return '—'
  const m = Math.floor(secs / 60); const s = secs % 60
  return `${m}:${String(s).padStart(2,'0')}`
}
</script>
<template>
  <div>
    <div v-if="pending" class="loading">Loading player...</div>
    <div v-else-if="error" class="error-msg">Player not found.</div>
    <template v-else-if="data">
      <h1 class="page-title">
        {{ data.player.plr_name }}
        <span v-if="data.player.plr_bot" class="bot-tag">(bot)</span>
      </h1>

      <!-- Overall Stats -->
      <div class="card">
        <div class="card-title">Career Stats</div>
        <div class="grid-3">
          <div class="stat-box"><div class="stat-val">{{ Number(data.player.plr_score).toLocaleString() }}</div><div class="stat-lbl">Score</div></div>
          <div class="stat-box"><div class="stat-val">{{ Number(data.player.plr_frags).toLocaleString() }}</div><div class="stat-lbl">Frags</div></div>
          <div class="stat-box"><div class="stat-val">{{ Number(data.player.plr_kills).toLocaleString() }}</div><div class="stat-lbl">Kills</div></div>
          <div class="stat-box"><div class="stat-val">{{ Number(data.player.plr_deaths).toLocaleString() }}</div><div class="stat-lbl">Deaths</div></div>
          <div class="stat-box"><div class="stat-val">{{ Number(data.player.plr_eff).toFixed(1) }}%</div><div class="stat-lbl">Efficiency</div></div>
          <div class="stat-box"><div class="stat-val">{{ Number(data.player.plr_fph).toFixed(1) }}</div><div class="stat-lbl">FPH</div></div>
          <div class="stat-box"><div class="stat-val">{{ data.player.plr_matches }}</div><div class="stat-lbl">Matches</div></div>
          <div class="stat-box"><div class="stat-val">{{ data.player.plr_wins }} / {{ data.player.plr_losses }}</div><div class="stat-lbl">W / L</div></div>
          <div class="stat-box"><div class="stat-val">{{ fmtTime(data.player.plr_time) }}</div><div class="stat-lbl">Time Played</div></div>
          <div class="stat-box"><div class="stat-val">{{ data.player.plr_headshots }}</div><div class="stat-lbl">Headshots</div></div>
          <div class="stat-box"><div class="stat-val">{{ data.player.plr_suicides }}</div><div class="stat-lbl">Suicides</div></div>
          <div class="stat-box"><div class="stat-val">{{ Number(data.player.plr_sph).toFixed(1) }}</div><div class="stat-lbl">SPH</div></div>
        </div>
      </div>

      <!-- Per-Gametype -->
      <div class="card" v-if="data.gametypes?.length" style="padding:0;overflow:auto">
        <div class="card-title" style="padding:0.75rem 1rem">Per Gametype</div>
        <table class="stats-table">
          <thead>
            <tr>
              <th>Gametype</th>
              <th class="num">Score</th><th class="num">Frags</th><th class="num">Kills</th>
              <th class="num">Deaths</th><th class="num">Suicides</th><th class="num">Matches</th>
              <th class="num">W/L</th><th class="num">Time</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="gt in data.gametypes" :key="gt.gt_tnum">
              <td>{{ gt.tp_desc || `Type ${gt.gt_tnum}` }}</td>
              <td class="num">{{ Number(gt.gt_score).toLocaleString() }}</td>
              <td class="num">{{ Number(gt.gt_frags).toLocaleString() }}</td>
              <td class="num">{{ Number(gt.gt_kills).toLocaleString() }}</td>
              <td class="num">{{ Number(gt.gt_deaths).toLocaleString() }}</td>
              <td class="num">{{ gt.gt_suicides }}</td>
              <td class="num">{{ gt.gt_matches }}</td>
              <td class="num">{{ gt.gt_wins }}/{{ gt.gt_losses }}</td>
              <td class="num">{{ fmtTime(gt.gt_time) }}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Weapon stats -->
      <div class="card" v-if="data.weaponKills?.length" style="padding:0;overflow:auto">
        <div class="card-title" style="padding:0.75rem 1rem">Weapon Kills</div>
        <table class="stats-table">
          <thead><tr><th>Weapon</th><th class="num">Kills</th><th class="num">Headshots</th></tr></thead>
          <tbody>
            <tr v-for="w in data.weaponKills" :key="w.wp_name">
              <td>{{ w.wp_name || 'Unknown' }}</td>
              <td class="num">{{ w.kills }}</td>
              <td class="num">{{ w.headshots }}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Recent matches -->
      <div class="card" v-if="data.recentMatches?.length" style="padding:0;overflow:auto">
        <div class="card-title" style="padding:0.75rem 1rem">Recent Matches</div>
        <table class="stats-table">
          <thead>
            <tr>
              <th>#</th><th>Date</th><th>Map</th><th>Type</th><th>Server</th>
              <th class="num">Score</th><th class="num">K</th><th class="num">D</th><th class="num">Time</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="m in data.recentMatches" :key="m.gp_match">
              <td><NuxtLink :to="`/matches/${m.gp_match}`">{{ m.gp_match }}</NuxtLink></td>
              <td>{{ fmtDate(m.gm_start) }}</td>
              <td>{{ m.mp_name }}</td>
              <td>{{ m.tp_desc }}</td>
              <td>{{ m.sv_name }}</td>
              <td class="num">{{ m.total_score }}</td>
              <td class="num">{{ m.total_kills }}</td>
              <td class="num">{{ m.total_deaths }}</td>
              <td class="num">{{ fmtLen(m.gm_length) }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </template>
  </div>
</template>
