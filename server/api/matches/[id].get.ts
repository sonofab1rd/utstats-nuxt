import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const id = getRouterParam(event, 'id')

  const match = await queryOne(`
    SELECT m.*, mp.mp_name, t.tp_desc, t.tp_team, t.tp_type, sv.sv_name, sv.sv_shortname, sv.sv_addr
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    WHERE m.gm_num = ?
  `, [id])

  if (!match) throw createError({ statusCode: 404, message: 'Match not found' })

  const players = await query(`
    SELECT gp.*, p.plr_name, p.plr_bot,
           (gp.gp_tscore0 + gp.gp_tscore1 + gp.gp_tscore2 + gp.gp_tscore3) as total_score,
           (gp.gp_kills0 + gp.gp_kills1 + gp.gp_kills2 + gp.gp_kills3) as total_kills,
           (gp.gp_deaths0 + gp.gp_deaths1 + gp.gp_deaths2 + gp.gp_deaths3) as total_deaths,
           (gp.gp_suicides0 + gp.gp_suicides1 + gp.gp_suicides2 + gp.gp_suicides3) as total_suicides,
           (gp.gp_teamkills0 + gp.gp_teamkills1 + gp.gp_teamkills2 + gp.gp_teamkills3) as total_teamkills
    FROM ${dbpre}gplayers gp
    LEFT JOIN ${dbpre}players p ON p.pnum = gp.gp_pnum
    WHERE gp.gp_match = ?
    ORDER BY total_score DESC
  `, [id])

  const kills = await query(`
    SELECT gk.gk_weapon, w.wp_name,
           COUNT(*) as kill_count,
           SUM(gk.gk_headshot) as headshots,
           SUM(gk.gk_teamkill) as teamkills,
           SUM(gk.gk_suicide) as suicides
    FROM ${dbpre}gkills gk
    LEFT JOIN ${dbpre}weapons w ON w.wp_num = gk.gk_weapon
    WHERE gk.gk_match = ?
    GROUP BY gk.gk_weapon, w.wp_name
    ORDER BY kill_count DESC
  `, [id])

  return { match, players, kills }
})
