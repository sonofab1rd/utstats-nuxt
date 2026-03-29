<script setup lang="ts">
const route = useRoute()
const { data, pending, error } = await useFetch(`/api/matches/${route.params.id}`)

function fmtDate(d: string) { return d ? new Date(d).toLocaleString() : '—' }
function fmtLen(secs: number) {
  if (!secs) return '—'
  const h = Math.floor(secs / 3600)
  const m = Math.floor((secs % 3600) / 60)
  const s = secs % 60
  return h > 0 ? `${h}:${String(m).padStart(2,'0')}:${String(s).padStart(2,'0')}` : `${m}:${String(s).padStart(2,'0')}`
}
const teamNames = ['Red', 'Blue', 'Green', 'Gold']
const teamClasses = ['badge-red', 'badge-blue', 'badge-green', 'badge-gold']

const isTeamGame = computed(() => data.value?.match?.tp_team === 1)

const playersByTeam = computed(() => {
  const players = data.value?.players ?? []
  if (!isTeamGame.value) return { '-1': players }
  const groups: Record<string, any[]> = {}
  for (const p of players) {
    let t = 0
    for (let i = 0; i < 4; i++) {
      if (p[`gp_time${i}`] > 0) { t = i; break }
    }
    if (!groups[t]) groups[t] = []
    groups[t].push(p)
  }
  return groups
})
</script>
<template>
  <div>
    <div v-if="pending" class="loading">Loading match...</div>
    <div v-else-if="error" class="error-msg">Match not found.</div>
    <template v-else-if="data">
      <h1 class="page-title">Match #{{ data.match.gm_num }}</h1>

      <!-- Match Info -->
      <div class="grid-2">
        <div class="card">
          <div class="card-title">Match Info</div>
          <table class="stats-table">
            <tbody>
              <tr><td>Map</td><td><NuxtLink :to="`/maps/${data.match.gm_map}`">{{ data.match.mp_name }}</NuxtLink></td></tr>
              <tr><td>Server</td><td><NuxtLink :to="`/servers/${data.match.gm_server}`">{{ data.match.sv_name }}</NuxtLink></td></tr>
              <tr><td>Type</td><td>{{ data.match.tp_desc }}</td></tr>
              <tr><td>Date</td><td>{{ fmtDate(data.match.gm_start) }}</td></tr>
              <tr><td>Duration</td><td>{{ fmtLen(data.match.gm_length) }}</td></tr>
              <tr><td>Players</td><td>{{ data.match.gm_numplayers }}</td></tr>
            </tbody>
          </table>
        </div>
        <div class="card">
          <div class="card-title">Kill Stats</div>
          <table class="stats-table">
            <tbody>
              <tr><td>Kills</td><td class="num">{{ data.match.gm_kills }}</td></tr>
              <tr><td>Deaths</td><td class="num">{{ data.match.gm_deaths }}</td></tr>
              <tr><td>Suicides</td><td class="num">{{ data.match.gm_suicides }}</td></tr>
              <tr><td>Headshots</td><td class="num">{{ data.match.gm_headshots }}</td></tr>
              <tr><td>Frag Limit</td><td class="num">{{ data.match.gm_fraglimit || '—' }}</td></tr>
              <tr><td>Time Limit</td><td class="num">{{ data.match.gm_timelimit ? data.match.gm_timelimit + 'm' : '—' }}</td></tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Players Scoreboard -->
      <div class="card" style="padding:0;overflow:auto">
        <div class="card-title" style="padding:0.75rem 1rem">Scoreboard</div>
        <table class="stats-table">
          <thead>
            <tr>
              <th>Player</th>
              <th class="num">Score</th><th class="num">Frags</th>
              <th class="num">Kills</th><th class="num">Deaths</th>
              <th class="num">Suicides</th><th class="num">TKs</th>
              <th class="num">Ping</th>
            </tr>
          </thead>
          <tbody>
            <template v-for="(teamPlayers, teamIdx) in playersByTeam" :key="teamIdx">
              <tr class="team-header" v-if="isTeamGame">
                <td :colspan="8">
                  <span class="badge" :class="teamClasses[Number(teamIdx)]">{{ teamNames[Number(teamIdx)] ?? `Team ${teamIdx}` }}</span>
                  &nbsp;Score: {{ data.match[`gm_tscore${teamIdx}`] ?? '?' }}
                </td>
              </tr>
              <tr v-for="p in teamPlayers" :key="p.gp_num">
                <td>
                  <NuxtLink v-if="p.gp_pnum" :to="`/players/${p.gp_pnum}`">{{ p.plr_name || `Player ${p.gp_num}` }}</NuxtLink>
                  <span v-else>{{ p.plr_name || `Player ${p.gp_num}` }}</span>
                  <span v-if="p.plr_bot" class="bot-tag"> (bot)</span>
                  <span v-if="p.gp_firstblood" title="First blood" style="color:var(--highlight)"> &#9763;</span>
                </td>
                <td class="num">{{ p.total_score }}</td>
                <td class="num">{{ (p.gp_tscore0||0)+(p.gp_tscore1||0)+(p.gp_tscore2||0)+(p.gp_tscore3||0) }}</td>
                <td class="num">{{ p.total_kills }}</td>
                <td class="num">{{ p.total_deaths }}</td>
                <td class="num">{{ p.total_suicides }}</td>
                <td class="num">{{ p.total_teamkills }}</td>
                <td class="num">{{ p.gp_ping }}</td>
              </tr>
            </template>
          </tbody>
        </table>
      </div>

      <!-- Weapon kills -->
      <div class="card" v-if="data.kills?.length" style="padding:0;overflow:auto">
        <div class="card-title" style="padding:0.75rem 1rem">Weapon Summary</div>
        <table class="stats-table">
          <thead>
            <tr>
              <th>Weapon</th><th class="num">Kills</th>
              <th class="num">Headshots</th><th class="num">Teamkills</th><th class="num">Suicides</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="w in data.kills" :key="w.gk_weapon">
              <td>{{ w.wp_name || `Weapon ${w.gk_weapon}` }}</td>
              <td class="num">{{ w.kill_count }}</td>
              <td class="num">{{ w.headshots }}</td>
              <td class="num">{{ w.teamkills }}</td>
              <td class="num">{{ w.suicides }}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Chat log link -->
      <div class="card">
        <NuxtLink :to="`/chatlog/${data.match.gm_num}`">&#128172; View Chat Log</NuxtLink>
      </div>
    </template>
  </div>
</template>
