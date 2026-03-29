<template>
  <div class="app-wrapper">
    <aside class="sidebar">
      <div class="sidebar-header">
        <h2>UTStatsDB</h2>
        <p>Unreal Tournament Stats</p>
      </div>
      <nav>
        <NuxtLink to="/">&#127968; Main</NuxtLink>
        <div class="nav-section">Stats</div>
        <NuxtLink to="/matches">&#127942; Matches</NuxtLink>
        <NuxtLink to="/players">&#128100; Players</NuxtLink>
        <NuxtLink to="/rankings">&#127941; Rankings</NuxtLink>
        <NuxtLink to="/maps">&#128506; Maps</NuxtLink>
        <NuxtLink to="/servers">&#128421; Servers</NuxtLink>
        <div class="nav-section">Records</div>
        <NuxtLink to="/totals">&#128202; Totals</NuxtLink>
        <NuxtLink to="/career-highs">&#127942; Career Highs</NuxtLink>
        <NuxtLink to="/match-highs">&#127775; Match Highs</NuxtLink>
      </nav>
    </aside>
    <main class="main-content">
      <slot />
    </main>
  </div>
</template>
