<script setup lang="ts">
const route = useRoute()
const page = computed(() => Number(route.query.page) || 1)
const { data, pending, error } = await useFetch('/api/maps', {
  query: computed(() => ({ page: page.value, perPage: 30 }))
})
function fmtDate(d: string) { return d ? new Date(d).toLocaleDateString() : '—' }
</script>
<template>
  <div>
    <h1 class="page-title">Maps</h1>
    <div v-if="pending" class="loading">Loading...</div>
    <div v-else-if="error" class="error-msg">Failed to load maps.</div>
    <template v-else>
      <p style="color:var(--text-muted);margin-bottom:0.5rem">
        {{ data?.total?.toLocaleString() }} maps &mdash; Page {{ data?.page }} of {{ data?.pages }}
      </p>
      <div class="card" style="padding:0;overflow:auto">
        <table class="stats-table">
          <thead>
            <tr>
              <th>Map</th><th>Description</th>
              <th class="num">Matches</th><th class="num">Kills</th>
              <th class="num">Score</th><th>Last Match</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="!data?.maps?.length">
              <td colspan="6" style="text-align:center;padding:1rem;color:var(--text-muted)">No maps found.</td>
            </tr>
            <tr v-for="m in data?.maps" :key="m.mp_num">
              <td><NuxtLink :to="`/maps/${m.mp_num}`">{{ m.mp_name }}</NuxtLink></td>
              <td style="color:var(--text-muted)">{{ m.mp_desc || '—' }}</td>
              <td class="num">{{ m.mp_matches }}</td>
              <td class="num">{{ Number(m.mp_kills).toLocaleString() }}</td>
              <td class="num">{{ Number(m.mp_score).toLocaleString() }}</td>
              <td>{{ fmtDate(m.mp_lastmatch) }}</td>
            </tr>
          </tbody>
        </table>
      </div>
      <Pagination :page="data?.page ?? 1" :pages="data?.pages ?? 1" base-url="/maps" />
    </template>
  </div>
</template>
