<script setup lang="ts">
const route = useRoute()
const router = useRouter()
const selectedType = ref(route.query.type ? Number(route.query.type) : null)
const page = computed(() => Number(route.query.page) || 1)

const queryParams = computed(() => ({
  type: selectedType.value ?? undefined,
  page: page.value
}))

const { data, pending, error } = await useFetch('/api/rankings', { query: queryParams })

function selectType(id: number) {
  selectedType.value = id
  router.push({ query: { type: id, page: 1 } })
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
    <h1 class="page-title">Rankings</h1>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Failed to load rankings.</div>
    <template v-else>
      <!-- Gametype selector -->
      <div class="card">
        <div class="card-title">Select Gametype</div>
        <div class="form-row">
          <select v-model="selectedType" @change="selectedType !== null && selectType(selectedType)">
            <option :value="null">-- Select --</option>
            <option v-for="gt in data?.gametypes" :key="gt.tp_num" :value="gt.tp_num">
              {{ gt.tp_desc }}
            </option>
          </select>
        </div>
      </div>

      <template v-if="selectedType && data?.rankings?.length">
        <p style="color:var(--text-muted);margin-bottom:0.5rem">
          {{ data?.total?.toLocaleString() }} players ranked &mdash; Page {{ data?.page }} of {{ data?.pages }}
        </p>
        <div class="card" style="padding:0;overflow:auto">
          <table class="stats-table">
            <thead>
              <tr>
                <th class="rank-col">Rank</th><th>Player</th>
                <th class="num">Score</th><th class="num">Frags</th><th class="num">Kills</th>
                <th class="num">Deaths</th><th class="num">Matches</th>
                <th class="num">W/L</th><th class="num">Time</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(p, i) in data?.rankings" :key="p.gt_pnum">
                <td class="rank-col">{{ ((data?.page ?? 1) - 1) * 50 + i + 1 }}</td>
                <td>
                  <NuxtLink :to="`/players/${p.gt_pnum}`">{{ p.plr_name }}</NuxtLink>
                  <span v-if="p.plr_bot" class="bot-tag"> (bot)</span>
                </td>
                <td class="num">{{ Number(p.gt_score).toLocaleString() }}</td>
                <td class="num">{{ Number(p.gt_frags).toLocaleString() }}</td>
                <td class="num">{{ Number(p.gt_kills).toLocaleString() }}</td>
                <td class="num">{{ Number(p.gt_deaths).toLocaleString() }}</td>
                <td class="num">{{ p.gt_matches }}</td>
                <td class="num">{{ p.gt_wins }}/{{ p.gt_losses }}</td>
                <td class="num">{{ fmtTime(p.gt_time) }}</td>
              </tr>
            </tbody>
          </table>
        </div>
        <Pagination
          :page="data?.page ?? 1"
          :pages="data?.pages ?? 1"
          base-url="/rankings"
          :query="{ type: selectedType }"
        />
      </template>
      <div v-else-if="selectedType" class="card">
        <p style="color:var(--text-muted)">No rankings data for this gametype.</p>
      </div>
    </template>
  </div>
</template>
