<script setup lang="ts">
const route = useRoute()
const { data, pending, error } = await useFetch(`/api/chatlog/${route.params.matchId}`)

const teamColors = ['var(--team-red)', 'var(--team-blue)', 'var(--team-green)', 'var(--team-gold)', 'var(--text)']

function fmtTime(cs: number) {
  const secs = cs > 1000 ? Math.floor(cs / 100) : cs
  const m = Math.floor(secs / 60); const s = secs % 60
  return `${m}:${String(s).padStart(2,'0')}`
}
</script>
<template>
  <div>
    <div v-if="pending" class="loading">Loading chat log...</div>
    <div v-else-if="error" class="error-msg">Chat log not found.</div>
    <template v-else>
      <h1 class="page-title">
        Chat Log &mdash; Match #{{ data?.match?.gm_num }}
        <span v-if="data?.match">
          ({{ data.match.mp_name }} / {{ data.match.tp_desc }})
        </span>
      </h1>
      <NuxtLink :to="`/matches/${route.params.matchId}`" style="color:var(--text-muted);font-size:0.85rem">
        &larr; Back to match
      </NuxtLink>
      <div class="card" style="margin-top:1rem;max-height:600px;overflow-y:auto">
        <div v-if="!data?.messages?.length" style="color:var(--text-muted);padding:1rem;text-align:center">
          No chat messages recorded for this match.
        </div>
        <div
          v-for="(msg, i) in data?.messages"
          :key="i"
          style="padding:0.3rem 0.5rem;border-bottom:1px solid var(--border);font-size:0.85rem;font-family:monospace"
        >
          <span style="color:var(--text-muted);margin-right:0.5rem">[{{ fmtTime(msg.gc_time) }}]</span>
          <span :style="{ color: teamColors[msg.gc_team] ?? 'var(--text)', fontWeight: '600', marginRight: '0.3rem' }">
            {{ msg.gc_name }}:
          </span>
          <span>{{ msg.gc_msg }}</span>
        </div>
      </div>
    </template>
  </div>
</template>
