import { query, dbpre } from '../utils/db'

export default defineEventHandler(async () => {
  const mostKills = await query(`
    SELECT m.gm_num, m.gm_start, m.gm_kills, m.gm_numplayers, m.gm_length,
           mp.mp_name, t.tp_desc, sv.sv_name
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    ORDER BY m.gm_kills DESC LIMIT 10
  `)

  const mostPlayers = await query(`
    SELECT m.gm_num, m.gm_start, m.gm_kills, m.gm_numplayers, m.gm_length,
           mp.mp_name, t.tp_desc, sv.sv_name
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    ORDER BY m.gm_numplayers DESC LIMIT 10
  `)

  const longestMatches = await query(`
    SELECT m.gm_num, m.gm_start, m.gm_kills, m.gm_numplayers, m.gm_length,
           mp.mp_name, t.tp_desc, sv.sv_name
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    ORDER BY m.gm_length DESC LIMIT 10
  `)

  return { mostKills, mostPlayers, longestMatches }
})
