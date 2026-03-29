<script setup lang="ts">
const route = useRoute()
const router = useRouter()

const search = ref((route.query.search as string) || '')
const searchId = ref((route.query.searchId as string) || '')
const type = ref((route.query.type as string) || 'humans')
const sort = ref((route.query.sort as string) || 'score')
const page = computed(() => Number(route.query.page) || 1)

const queryParams = computed(() => ({
  page: page.value, perPage: 50, type: type.value,
  sort: sort.value, search: search.value, searchId: searchId.value
}))

const { data, pending, error, refresh } = await useFetch('/api/players', { query: queryParams })

function doSearch() {
  router.push({ query: { ...queryParams.value, page: 1 } })
}

function fmtTime(secs: number) {
  if (!secs) return '—'
  const h = Math.floor(secs / 3600)
  const m = Math.floor((secs % 3600) / 60)
  return `${h}h ${m}m`
}
</script>
<template>
  <div>
    <h1 class="page-title">Players</h1>
    <div class="card">
      <div class="form-row">
        <input v-model="search" placeholder="Search by name..." @keyup.enter="doSearch" />
        <input v-model="searchId" placeholder="Player ID..." style="width:100px" @keyup.enter="doSearch" />
        <select v-model="type">
          <option value="humans">Humans</option>
          <option value="bots">Bots</option>
          <option value="all">All</option>
        </select>
        <select v-model="sort">
          <option value="score">Score</option>
          <option value="frags">Frags</option>
          <option value="kills">Kills</option>
          <option value="efficiency">Efficiency</option>
          <option value="fph">FPH</option>
          <option value="matches">Matches</option>
          <option value="time">Time</option>
          <option value="headshots">Headshots</option>
          <option value="wins">Wins</option>
        </select>
        <button class="btn" @click="doSearch">Search</button>
      </div>
    </div>

    <div v-if="pending" class="loading">Loading players...</div>
    <div v-else-if="error" class="error-msg">Failed to load players.</div>
    <template v-else>
      <p style="color:var(--text-muted);margin-bottom:0.5rem">
        {{ data?.total?.toLocaleString() }} players &mdash; Page {{ data?.page }} of {{ data?.pages }}
      </p>
      <div class="card" style="padding:0;overflow:auto">
        <table class="stats-table">
          <thead>
            <tr>
              <th class="rank-col">#</th>
              <th>Player</th>
              <th class="num">Score</th><th class="num">Frags</th><th class="num">Kills</th>
              <th class="num">Deaths</th><th class="num">Eff%</th><th class="num">FPH</th>
              <th class="num">Matches</th><th class="num">Time</th><th class="num">HS</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="!data?.players?.length">
              <td colspan="11" style="text-align:center;padding:1rem;color:var(--text-muted)">No players found.</td>
            </tr>
            <tr v-for="(p, i) in data?.players" :key="p.pnum">
              <td class="rank-col">{{ ((data?.page ?? 1) - 1) * (data?.perPage ?? 50) + i + 1 }}</td>
              <td>
                <NuxtLink :to="`/players/${p.pnum}`">{{ p.plr_name }}</NuxtLink>
                <span v-if="p.plr_bot" class="bot-tag"> (bot)</span>
              </td>
              <td class="num">{{ Number(p.plr_score).toLocaleString() }}</td>
              <td class="num">{{ Number(p.plr_frags).toLocaleString() }}</td>
              <td class="num">{{ Number(p.plr_kills).toLocaleString() }}</td>
              <td class="num">{{ Number(p.plr_deaths).toLocaleString() }}</td>
              <td class="num">{{ Number(p.plr_eff).toFixed(1) }}%</td>
              <td class="num">{{ Number(p.plr_fph).toFixed(1) }}</td>
              <td class="num">{{ p.plr_matches }}</td>
              <td class="num">{{ fmtTime(p.plr_time) }}</td>
              <td class="num">{{ p.plr_headshots }}</td>
            </tr>
          </tbody>
        </table>
      </div>
      <Pagination
        :page="data?.page ?? 1"
        :pages="data?.pages ?? 1"
        base-url="/players"
        :query="{ type: type, sort: sort, search: search, searchId: searchId }"
      />
    </template>
  </div>
</template>
