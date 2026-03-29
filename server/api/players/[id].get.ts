import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const id = getRouterParam(event, 'id')

  const player = await queryOne(`SELECT * FROM ${dbpre}players WHERE pnum = ?`, [id])
  if (!player) throw createError({ statusCode: 404, message: 'Player not found' })

  const gametypes = await query(`
    SELECT pg.*, t.tp_desc, t.tp_type, t.tp_team
    FROM ${dbpre}playersgt pg
    LEFT JOIN ${dbpre}type t ON t.tp_num = pg.gt_tnum
    WHERE pg.gt_pnum = ?
    ORDER BY pg.gt_score DESC
  `, [id])

  const recentMatches = await query(`
    SELECT gp.gp_match, gp.gp_tscore0, gp.gp_tscore1, gp.gp_tscore2, gp.gp_tscore3,
           gp.gp_kills0, gp.gp_kills1, gp.gp_kills2, gp.gp_kills3,
           gp.gp_deaths0, gp.gp_deaths1, gp.gp_deaths2, gp.gp_deaths3,
           m.gm_start, m.gm_length, mp.mp_name, t.tp_desc, sv.sv_name,
           (gp.gp_tscore0+gp.gp_tscore1+gp.gp_tscore2+gp.gp_tscore3) as total_score,
           (gp.gp_kills0+gp.gp_kills1+gp.gp_kills2+gp.gp_kills3) as total_kills,
           (gp.gp_deaths0+gp.gp_deaths1+gp.gp_deaths2+gp.gp_deaths3) as total_deaths
    FROM ${dbpre}gplayers gp
    JOIN ${dbpre}matches m ON m.gm_num = gp.gp_match
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    WHERE gp.gp_pnum = ?
    ORDER BY m.gm_start DESC
    LIMIT 10
  `, [id])

  const weaponKills = await query(`
    SELECT w.wp_name, COUNT(*) as kills, SUM(gk.gk_headshot) as headshots
    FROM ${dbpre}gkills gk
    LEFT JOIN ${dbpre}weapons w ON w.wp_num = gk.gk_weapon
    WHERE gk.gk_killer = ?
    GROUP BY gk.gk_weapon, w.wp_name
    ORDER BY kills DESC
  `, [id])

  return { player, gametypes, recentMatches, weaponKills }
})
