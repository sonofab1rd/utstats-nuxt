import { query, dbpre } from '../../utils/db'

export default defineEventHandler(async () => {
  const servers = await query(`
    SELECT sv_num, sv_name, sv_shortname, sv_addr, sv_matches,
           sv_frags, sv_score, sv_time, sv_lastmatch, sv_admin
    FROM ${dbpre}servers
    ORDER BY sv_matches DESC
  `)
  return { servers }
})
