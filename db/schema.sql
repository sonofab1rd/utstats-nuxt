-- UTStatsDB MySQL Schema
-- Generated from /tables/mysql/*.sql
--
-- The placeholder %dbpre% is the table prefix (default: ut_).
-- To import with the default prefix:
--   mysql -u USER -p DATABASE < schema.sql
--
-- To use a custom prefix, substitute before importing:
--   sed 's/%dbpre%/myprefix_/g' schema.sql | mysql -u USER -p DATABASE
--

-- Disable strict mode for this session so that datetime columns with
-- '0000-00-00 00:00:00' defaults are accepted (MySQL 5.7+ strict mode
-- rejects zero dates by default).
SET SESSION sql_mode = 'NO_ENGINE_SUBSTITUTION';

-- ---------------------------------------------------------
-- type.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%type (
  tp_num smallint(5) unsigned NOT NULL auto_increment,
  tp_desc varchar(30) NOT NULL default '',
  tp_type tinyint(3) unsigned NOT NULL default 0,
  tp_team tinyint(1) unsigned NOT NULL default 0,
  tp_played mediumint(8) unsigned NOT NULL default 0,
  tp_gtime bigint(19) unsigned NOT NULL default 0,
  tp_ptime bigint(19) unsigned NOT NULL default 0,
  tp_score int(11) NOT NULL default 0,
  tp_kills int(10) unsigned NOT NULL default 0,
  tp_deaths int(10) unsigned NOT NULL default 0,
  tp_suicides mediumint(8) unsigned NOT NULL default 0,
  tp_teamkills mediumint(8) unsigned NOT NULL default 0,
  UNIQUE KEY tp_tnum (tp_num),
  KEY tp_desc (tp_desc)
) Engine=MyISAM;

INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Deathmatch',1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Capture the Flag',2,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Bombing Run',3,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Team Deathmatch',4,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Assault',5,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Onslaught',6,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Double Domination',7,1);
INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Mutant',8);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Invasion',9,1);
INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Last Man Standing',10);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Instagib CTF',2,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Vehicle CTF',2,1);
INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Log Deathmatch',1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Capture the Flag',2,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Bombing Run',3,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Team Deathmatch',4,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Assault',5,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Onslaught',6,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Double Domination',7,1);
INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Log Mutant',8);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Invasion',9,1);
INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Log Last Man Standing',10);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Log Vehicle CTF',2,1);
INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Tournament DeathMatch',1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Tournament Team Game',4,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Domination',7,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('CTF4',2,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('TeamLastManStanding',10,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('InstaGib TeamLastManStanding',10,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Red Orchestra',4,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Neotokyo Engagement',7,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('DeathBall',18,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Team ArenaMaster',19,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('JailBreak',20,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Warfare',6,1);
INSERT INTO %dbpre%type (tp_desc,tp_type) VALUES('Duel',1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Tactical Ops',21,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Betrayal',11,1);
INSERT INTO %dbpre%type (tp_desc,tp_type,tp_team) VALUES('Greed',12,1);

-- ---------------------------------------------------------
-- weapons.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%weapons (
  wp_num smallint(5) unsigned NOT NULL auto_increment,
  wp_type varchar(60) NOT NULL default '',
  wp_desc varchar(40) NOT NULL default '',
  wp_weaptype tinyint(3) unsigned NOT NULL default 0,
  wp_secondary tinyint(3) unsigned NOT NULL default 0,
  wp_frags int(11) NOT NULL default 0,
  wp_kills int(10) unsigned NOT NULL default 0,
  wp_deaths int(10) unsigned NOT NULL default 0,
  wp_suicides int(10) unsigned NOT NULL default 0,
  wp_nwsuicides int(10) unsigned NOT NULL default 0,
  wp_fired int(10) unsigned NOT NULL default 0,
  wp_hits int(10) unsigned NOT NULL default 0,
  wp_damage bigint(19) unsigned NOT NULL default 0,
  wp_chkills mediumint(8) unsigned NOT NULL default 0,
  wp_chkills_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chkills_gms mediumint(8) unsigned NOT NULL default 0,
  wp_chkills_tm bigint(19) unsigned NOT NULL default 0,
  wp_chdeaths mediumint(8) unsigned NOT NULL default 0,
  wp_chdeaths_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chdeaths_gms mediumint(8) unsigned NOT NULL default 0,
  wp_chdeaths_tm bigint(19) unsigned NOT NULL default 0,
  wp_chdeathshld mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathshld_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathshld_gms mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathshld_tm bigint(19) unsigned NOT NULL default 0,
  wp_chsuicides mediumint(8) unsigned NOT NULL default 0,
  wp_chsuicides_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chsuicides_gms mediumint(8) unsigned NOT NULL default 0,
  wp_chsuicides_tm bigint(19) unsigned NOT NULL default 0,
  wp_chkillssg mediumint(8) unsigned NOT NULL default 0,
  wp_chkillssg_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chkillssg_tm bigint(19) unsigned NOT NULL default 0,
  wp_chkillssg_map mediumint(8) unsigned NOT NULL default 0,
  wp_chkillssg_dt datetime NOT NULL default '0000-00-00 00:00:00',
  wp_chdeathssg mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathssg_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathssg_tm bigint(19) unsigned NOT NULL default 0,
  wp_chdeathssg_map mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathssg_dt datetime NOT NULL default '0000-00-00 00:00:00',
  wp_chdeathshldsg mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathshldsg_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathshldsg_tm bigint(19) unsigned NOT NULL default 0,
  wp_chdeathshldsg_map mediumint(8) unsigned NOT NULL default 0,
  wp_chdeathshldsg_dt datetime NOT NULL default '0000-00-00 00:00:00',
  wp_chsuicidessg mediumint(8) unsigned NOT NULL default 0,
  wp_chsuicidessg_plr mediumint(8) unsigned NOT NULL default 0,
  wp_chsuicidessg_tm bigint(19) unsigned NOT NULL default 0,
  wp_chsuicidessg_map mediumint(8) unsigned NOT NULL default 0,
  wp_chsuicidessg_dt datetime NOT NULL default '0000-00-00 00:00:00',
  UNIQUE KEY wp_num (wp_num),
  UNIQUE KEY wp_type (wp_type),
  KEY wp_weaptype (wp_weaptype)
) Engine=MyISAM;

INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('None','None');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('TransLauncher','Translocator');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeTeleFrag','Translocator');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeTelefragged','Telefragged');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ShieldGun','Shield Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeShieldImpact','Shield Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('AssaultRifle','Assault Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeAssaultBullet','Assault Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeAssaultGrenade','Assault Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('LinkGun','Link Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeLinkPlasma','Link Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeLinkShaft','Link Gun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ShockRifle','Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeShockBeam','Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeShockBall','Shock Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeShockCombo','Shock Rifle',2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BioRifle','Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeBioGlob','Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Minigun','Minigun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeMinigunBullet','Minigun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeMinigunAlt','Minigun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('FlakCannon','Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeFlakChunk','Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeFlakShell','Flak Cannon',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('FlakDeath','Flak Cannon',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RocketLauncher','Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeRocket','Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeRocketHoming','Rocket Launcher',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('RocketDeath','Rocket Launcher',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('LightningGun','Lightning Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('SniperRifle','Lightning Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeSniperShot','Lightning Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeSniperHeadShot','Lightning Gun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Redeemer','Redeemer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeRedeemer','Redeemer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RedeemerDeath','Redeemer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeIonBlast','Ion Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('SuperShockRifle','Super Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamSuperShockRifle','Super Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeSuperShockBeam','Super Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('ZoomSuperShockRifle','Super Shock Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamZoomSuperShockRifle','Super Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BallLauncher','Ball Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamBallLauncher','Ball Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('fell','Fell');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Crushed','Crushed');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('FellLava','Fell Into Lava');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Suicided','Suicided');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Gibbed','Gibbed');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Drowned','Drowned');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Corroded','Corroded');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('SwamTooFar','Swam Too Far');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Depressurized','Depressurized');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('shredded','Shredded');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('jolted','Jolted');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('impact','Impact');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('exploded','Exploded');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('shot','Shot');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ClassicDamTypeEnforcer','Classic Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ClassicDamTypeSniperShot','Classic Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ClassicDamTypeSniperHeadShot','Classic Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamageType','Unknown Weapon',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('TeamChange','Team Change');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeInstaVape','Super Shock Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Painter','Ion Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Colt','Colt Peacemaker');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DualColt','Colt Peacemaker');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeColt','Colt Peacemaker');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeColtHeadshot','Colt Peacemaker',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ArenaColt','Colt Peacemaker');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ONSAVRiL','AVRiL');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeONSAVRiLRocket','AVRiL');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ONSMineLayer','Mine Layer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeONSMine','Mine Layer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ONSGrenadeLauncher','Grenade Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeONSGrenade','Grenade Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ClassicSniperRifle','Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeClassicSniper','Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeClassicHeadshot','Sniper Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ZoomSuperShockBeamDamage','Super Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ConvoyGibbed','Gibbed by Convoy');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Burned','Burned');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('ONSPainter','Target Painter');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeExploBarrel','Exploding Barrel');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeIonVolume','Orbital Ion Satellite');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DB_Hammer','DeathBall Hammer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Ripper','Ripper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeRipper','Ripper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeRipperHeadshot','Ripper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('RipperAltDeath','Ripper',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Impact Hammer','Impact Hammer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Enforcer','Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Double Enforcer','Double Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Double Enforcers','Double Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Chainsaw','Chainsaw');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('GES Bio Rifle','GES Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Pulse Gun','Pulse Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Shock Rifle','ASMD Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Enhanced Shock Rifle','Enhanced Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Flak Cannon','Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Rocket Launcher','Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Sniper Rifle','Sniper Rifle');
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Translocator','UT99 Translocator');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Impact Hammer','UT99 Impact Hammer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Enforcer','UT99 Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Double Enforcer','UT99 Double Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Double Enforcers','UT99 Double Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Chainsaw','UT99 Chainsaw');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 GES Bio Rifle','UT99 GES Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Pulse Gun','UT99 Pulse Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 ASMD Shock Rifle','UT99 ASMD Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Enhanced Shock Rifle','UT99 Enhanced Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Ripper','UT99 Ripper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Minigun','UT99 Minigun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Flak Cannon','UT99 Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Rocket Launcher','UT99 Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Sniper Rifle','UT99 Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99 Redeemer','UT99 Redeemer');
#
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeONSVehicle','Reckless Driving',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeDestroyedVehicleRoadKill','Destroyed Vehicle',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeONSVehicleExplosion','Vehicle Explosion',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSAttackCraft','Raptor',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeAttackCraftPlasma','Raptor',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeAttackCraftMissle','Raptor',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeAttackCraftRoadkill','Raptor',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeAttackCraftPancake','Raptor',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSHoverBike','Manta',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeHoverBikePlasma','Manta',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeHoverBikeHeadshot','Manta',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeHoverBikePancake','Manta',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSRV','Scorpion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeONSWeb','Scorpion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeONSRVBlade','Scorpion',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeRVRoadkill','Scorpion',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeRVPancake','Scorpion',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSPRV','HellBender',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypePRVRoadkill','HellBender',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypePRVPancake','HellBender',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSPRVSideGunPawn','HellBender Side Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeSkyMine','HellBender Side Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypePRVLaser','HellBender Side Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypePRVCombo','HellBender Side Turret',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSPRVRearGunPawn','HellBender Rear Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeChargingBeam','HellBender Rear Turret',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSHoverTank','Goliath',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeTankShell','Goliath',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeTankRoadkill','Goliath',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeTankPancake','Goliath',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSTankSecondaryTurretPawn','Goliath Minigun Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeONSChainGun','Goliath Minigun Turret',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeIonTankBlast','Ion Plasma Tank',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeIonTankRoadkill','Ion Plasma Tank',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeIonTankPancake','Ion Plasma Tank',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSMobileAssaultStation','Leviathan',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeMASRocket','Leviathan',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeMASCannon','Leviathan',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeMASPancake','Leviathan',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeMASRoadkill','Leviathan',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeMASPlasma','Leviathan Side Gunner',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSMASSideGunPawn','Leviathan Side Gunner',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Weapon_SpaceFighter','Space Fighter',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ASVehicle_SpaceFighter','Space Fighter',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Weapon_SpaceFighter_Skaarj','Skaarj Space Fighter',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeSpaceFighterLaser','Space Fighter',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeSpaceFighterLaser_Skaarj','Skaarj Space Fighter',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeSpaceFighterMissile','Space Fighter',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeSpaceFighterMissileSkaarj','Skaarj Space Fighter',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSBomber','DragonFly',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSShockTank','Paladin',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeShockTankShockBall','Paladin',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeShockTankProximityExplosion','Paladin',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeShockTankRoadkill','Paladin',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeShockTankPancake','Paladin',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSArtillery','SPMA',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeArtilleryShell','SPMA',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeArtilleryLaser','SPMA',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeArtilleryCombo','SPMA',1,2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSArtillerySideGunPawn','SPMA Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeArtilleryRoadkill','SPMA',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeArtilleryPancake','SPMA',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSDualAttackCraft','Cicada',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeONSCicadaRocket','Cicada',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSDualACGatlingGunPawn','Cicada Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeONSCicadaLaser','Cicada Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('ONSDualAttackCraftRoadkill','Cicada',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeDualAttackCraftRoadkill','Cicada',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('ONSDualAttackCraftPancake','Cicada',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeDualAttackCraftPancake','Cicada',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeAtakapa50Cal','Atakapa',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeAtakapaMissle','Atakapa',1,1);
#INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeAttackCraftRoadkill','Atakapa',1,4);
#INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeAttackCraftPancake','Atakapa',1,4);
#
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ASTurret','Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeTurretBeam','Energy Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ONSManualGunPawn','Energy Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Weapon_Turret_Minigun','Minigun Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ASTurret_Minigun','Minigun Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeMinigunTurretBullet','Minigun Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeLinkTurretPlasma','Link Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamTypeLinkTurretBeam','Link Turret',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ASTurret_IonCannon','Ion Cannon',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeIonCannonBlast','RobotFactory Ion Cannon',2);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('VCTFManualGunPawn','Energy Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('OLVCTFManualGunPawn','Energy Turret',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Weapon_Sentinel','Sentinel',2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ASVehicle_Sentinel','Sentinel',2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ASVehicle_Sentinel_Ceiling','Sentinel',2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('ASVehicle_Sentinel_Floor','Sentinel',2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeBallTurretPlasma','Mothership Plasma Turret',2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeSentinelLaser','Sentinel Laser',2);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Behemoth','Behemoth',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Brute','Brute',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeBruteRocket','Brute',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('EliteKrall','Elite Krall',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('FireSkaarj','Fire Skaarj',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('GasBag','Gasbag',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeBelch','Gasbag',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('IceSkaarj','Ice Skaarj',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Krall','Krall',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeKrallBolt','Krall',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Manta','Manta Ray',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('RazorFly','Razorfly',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Skaarj','Skaarj',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeSkaarjProj','Skaarj',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('SkaarjPupae','Skaarj Pupae',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('Warlord','Warlord',3);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('DamTypeWarlordRocket','Warlord',3);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Damage','RPG Damage');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Protection','Protection Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Force','Force Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Piercing','Piercing Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Penetrating','Penetrating Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Infinity','Weapon of Infinity');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_NoMomentum','Sturdy Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Luck','Luck Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Poison','Poison');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RW_Energy','Energy/Draining Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RPGWeapon','RPG Weapon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('RPGLinkGun','Link Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeRetaliation','Retaliation');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypePoison','Poison');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeUltima','Ultima');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeLightningRod','Lightning Rod');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('MeleeDamage','Melee Damage');
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Soar','Soar');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeSoar','Soar');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeSoarGrenade','Soar',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Parasite','Parasite');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeParasite','Parasite');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeParasiteAlt','Parasite',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Crispe','Crispe');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeCrispe','Crispe');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeCrispeFire','Crispe',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('CFX','CFX');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeCFX','CFX');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeCFXHeadShot','CFX');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Fyrian','Fyrian Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeFyrian','Fyrian Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('FireChucker','FireChucker');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeFireChucker','FireChucker');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeFireChuckerFireBall','FireChucker',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('PepperPot','PepperPot');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypePepperPot','PepperPot');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Helios','Helios');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeHelios','Helios');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeHeliosHeadShot','Helios');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('PIC','Personal Ion Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypePIC','Personal Ion Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Disturber','Transdimensional Disturber');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeDisturberZap','Transdimensional Disturber',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeDisturberImplosion','Transdimensional Disturber');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UT99SASniperRifle','UT99SASniperRifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamSA2K4BodyShot','UT99SASniperRifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamSA2K4HeadShot','UT99SASniperRifle',1);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPSniperRifle','XMP Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPSniperDam','XMP Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPPistol','XMP Pistol');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPPistolDam','XMP Pistol');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPEnergyRifle','XMP Shock Lance');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPGrenadeLauncherLight','XMP Grenade Launcher (Light)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPDamPhysical','XMP Grenade Launcher (Light)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPHealthPacks','XMP Health Pack');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPAssaultRifle','XMP Assault Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPAssaultDam','XMP Assault Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPShotgun','XMP Shotgun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPShotgunDam','XMP Shotgun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('XMPDamThermalExplosiveRound','XMP Shotgun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPGrenadeLauncherMedium','XMP Grenade Launcher (Medium)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPDamEMP','XMP Grenade Launcher (Medium)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('XMPDamBiologicalGas','XMP Grenade Launcher (Medium)',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPAutoTurretDeploy','XMP Auto Turret');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPAutoTurretDam','XMP Auto Turret');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPRocketTurretDeploy','XMP Rocket Turret');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPRocketTurretDam','XMP Rocket Turret');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPFieldGeneratorDeploy','XMP Field Generator');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPEnergyPacks','XMP Energy Pack');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPRocketLauncher','XMP Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPRocketDam','XMP Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPFlameThrower','XMP Flamethrower');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPDamThermalFlaming','XMP Flamethrower');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPGrenadeLauncherHeavy','XMP Grenade Launcher (Heavy)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPDamThermal','XMP Grenade Launcher (Heavy)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPLandMineDeploy','XMP Flamethrower');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPSmartLandMineDeploy','XMP Land Mine');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPDamLandMine','XMP Land Mine');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPSmartLaserTripMineDeploy','XMP Laser Trip Mine');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPLaserTripMineDeploy','XMP Laser Trip Mine');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPAmmoPacks','XMP Ammo Pack');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPTransLocator','Translocator');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPBioRifle','Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPSuperShockRifle','Super Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPMinigun','Minigun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPMineLayer','Mine Layer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMP2k4GrenadeLauncher','Grenade Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPLinkGun','Link Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPShockRifle','Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPFlakCannon','Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPAVRiL','AVRiL');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMP2k4RocketLauncher','Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPClassicSniperRifle','Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPLightningGun','Lightning Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPJetPainter','XMP Jet Painter');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPDamImpact','XMP Impact');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPMortarDam','XMP Mortar');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPRoundhouseTurretGun','XMP Roundhouse Turret');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPRoundhouseTurretDam','XMP Roundhouse Turret');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('XMPGardenTurretGun','XMP Garden Turret');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('XMPRaptorTurretDam','XMP Raptor Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('XMPWingedTurretDam','XMP Winged Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('XMPJuggernautCannonDam','XMP Juggernaut Cannon',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('XMPVehicularManslaughterDam','XMP Vehicular Manslaughter',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('beretta','Beretta');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damtypeberetta','Beretta');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('damtypeberretahs','Beretta',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('bubblegun','Bubble Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damtypebubble','Bubble Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('damtypebubblealt','Bubble Gun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('reaper','Reaper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damtypereaper','Reaper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypereaperhs','Reaper',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Bfg','BFG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeBfg','BFG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeBfgFire','BFG',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('FleshBombRifle','FleshBomb Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeFleshbombrifle','FleshBomb Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('MoverRifle','I.A.M. (Mover)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damMoverRifle','I.A.M. (Mover)');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Python','.357 Magnum Python');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damtypepython','.357 Magnum Python');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('damtypepythonhs','.357 Magnum Python',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('QSG','QSG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamQSG','QSG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('AirBlast','Airblast');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damAirblast','Airblast');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Phasor','Phasor');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypePhasorBeam','Phasor');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Freezer','Freezer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damFreezer','Freezer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('railgun','Railgun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeRailgun','Railgun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('DamTypeRailgunHS','Railgun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DollBomb','Dollbomb');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeNuke','Dollbomb');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('katana','Katana');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damtypekatana','Katana');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Grenadelauncher','Grenade Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('damtypegrenade','Grenade Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('damtypegrenadeflying','Grenade Launcher',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('damtypegrenadegas','Grenade Launcher',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('damtypegrenadehive','Grenade Launcher',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('damtypegrenadesticky','Grenade Launcher',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Howitzer','Howitzer Lite');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('quicksilver','Quick Silver');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeTomahawk','Tomahawk');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeHellsaw','Hellsaw');
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('OMFG','OMFG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DamTypeOMFG','OMFG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('DamRanOver','Ran Over',1,4);
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_Priest','Neotokyo Priest');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypePriestBullet','Neotokyo Priest');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('nDamTypeHeadshot','Neotokyo Priest',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_FragGrenade','Neotokyo Thermite Grenade');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_FragGrenadeFour','Neotokyo Thermite Grenade');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeFragGrenade','Neotokyo Thermite Grenade');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_SD13G','Neotokyo SD13G');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeSD13GBullet','Neotokyo SD13G');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('nDamTypeSD13Grenade','Neotokyo SD13G',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_BP22','Neotokyo BP22');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeBP22Bullet','Neotokyo BP22');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_ID3','Neotokyo ID3');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeID3Bullet','Neotokyo ID3');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('nWeapon_ID3Secondary','Neotokyo ID3',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_Tachi','Neotokyo Tachi');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeTachiBullet','Neotokyo Tachi');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_UBR','Neotokyo UBR-50');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeUBRBullet','Neotokyo UBR-50');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_CX','Neotokyo CX');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeCXBullet','Neotokyo CX');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_Jitte','Neotokyo Jitte');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeJitteBullet','Neotokyo Jitte');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_PZ252MG','Neotokyo PZ252MG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypePZ252MGBullet','Neotokyo PZ252MG');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_SD11','Neotokyo SD11');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeSD11Bullet','Neotokyo SD11');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_Shotgun','Neotokyo Shotgun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nDamTypeShotgunShell','Neotokyo Shotgun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('Mine Layer','Neotokyo Smoke/Mines');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('nWeapon_SmokeGrenade','Neotokyo Smoke/Mines');
#
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_ImpactHammer','Impact Hammer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_ImpactHammer','Impact Hammer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_Enforcer','Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Enforcer','Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_DualEnforcer','Dual Enforcers');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Grenade','Grenade');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_BioRifle','Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_BioGoo','Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_BioRifle_Content','Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_BioGoo_Charged','Bio Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_BioGooGib','Bio Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_LinkGun','Link Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_LinkPlasma','Link Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_LinkBeam','Link Gun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_ShockRifle','Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_ShockPrimary','Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_InstagibRifle','InstaGib Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_ShockBall','Shock Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_ShockCombo','Shock Rifle',2);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_Stinger','Stinger Minigun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_StingerBullet','Stinger Minigun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_StingerShard','Stinger Minigun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_FlakCannon','Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_FlakShard','Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_FlakShell','Flak Cannon',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_RocketLauncher','Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Rocket','Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_SeekingRocket','Rocket Launcher',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_SniperRifle','Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_SniperPrimary','Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_SniperHeadShot','Sniper Rifle',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_Redeemer','Redeemer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Redeemer','Redeemer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_Redeemer_Content','Redeemer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Telefrag','Telefrag');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_Translocator','Translocator');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_FailedTranslocation','Translocator');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_Avril','AVRiL');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_Avril_Content','Avril');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_AvrilRocket','Avril');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_SpiderMine','Spider Mine');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_SpiderMineDirectHit','Spider Mine',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_ShapedCharge','Shaped Charge');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDeployableShapedCharge','Shaped Charge');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DmgType_Suicided','Suicided');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Instagib','InstaGibbed');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Burning','Burned');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Drowned','Drowned');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Slime','Slimed');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Lava','Fell Into Lava');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DmgType_Fell','Fell');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Fire','Fire');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('DmgType_Crushed','Crushed');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_ScorpionTurret','Scorpion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ScorpionBlade','Scorpion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ScorpionGlob','Scorpion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ScorpionGlobRed','Scorpion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ScorpionSelfDestruct','Scorpion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_MantaGun','Manta',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_MantaBolt','Manta',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_HellBenderPrimary','Hell Bender',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_GoliathTurret','Goliath',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_TankShell','Goliath',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_GoliathMachineGun','Goliath Machine Gun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_GoliathMachineGun','Goliath Machine Gun',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_LeviathanBeam','Leviathan',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_LeviathanBolt','Leviathan',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_LeviathanCollision','Leviathan',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_LeviathanExplosion','Leviathan',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_LeviathanRocket','Leviathan',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_LeviathanShard','Leviathan',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_LeviathanShockBall','Leviathan',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_PaladinGun','Paladin',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_PaladinEnergyBolt','Paladin',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_PaladinProximityExplosion','Paladin',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_RaptorGun','Raptor',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_RaptorBolt','Raptor',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_RaptorRocket','Raptor',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_CicadaMissileLauncher','Cicada',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_CicadaLaser','Cicada',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_CicadaRocket','Cicada',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_FuryBeam','Fury',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_FuryBolt','Fury',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_ScavengerGun','Scavenger',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ScavengerBolt','Scavenger',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ScavengerStabbed','Scavenger',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ScavengerBallCollision','Scavenger',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_DarkWalkerPassGun','Dark Walker',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_DarkWalkerBolt','Dark Walker',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_DarkWalkerTurretBeam','Dark Walker',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_DarkWalkerTurret','Dark Walker',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_NemesisBeam','Nemisis',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_NemesisTurret','Nemisis',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_NightshadeBeam','Nightshade',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_StealthbenderBeam','Stealthbender',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_SPMAShell','SPMA',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_SPMAShockBall','SPMA',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_SPMAShockBeam','SPMA',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_SPMAShockChain','SPMA',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_SPMASmallShell','SPMA',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_SPMACameraCrush','SPMA',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_ViperGun','Viper',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_ViperBolt','Viper',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_ViperSelfDestruct','Viper',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_Pancake','Pancaked',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_RanOver','Ran Over',1,4);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_VehicleCollision','Vehicle Collision',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_VehicleExplosion','Vehicle Explosion',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_VehicleShockBall','Vehicle Shock Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_VehicleShockBeam','Vehicle Shock Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype,wp_secondary) VALUES('UTDmgType_VehicleShockChain','Vehicle Shock Turret',1,1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_TurretPrimary','Laser Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_TurretPrimary','Laser Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_RocketTurret','Rocket Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_TurretRocket','Rocket Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_TurretStinger','Machine Gun Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_TurretShard','Machine Gun Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTVWeap_TurretShock','Shock Turret',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_weaptype) VALUES('UTDmgType_TurretShockBall','Shock Turret',1);
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_NodeDestruction','Node Destruction');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_EMP','EMP');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_Encroached','Encroached');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_OrbReturn','Orb Return');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_SpaceDeath','Space Death');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTWeap_RipperLite','Ripper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_RipperLite','Ripper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('UTDmgType_RipperLiteHeadshot','Ripper');
INSERT INTO %dbpre%weapons (wp_type,wp_desc,wp_secondary) VALUES('UTDmgType_RipperLiteAlt','Ripper',1);
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('KillZDamageType','Fell');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_ImpactHammer','Impact Hammer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_Enforcer','Enforcer');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_BioRifle','Bio Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_ShockRifle','Shock Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_LinkGun','Link Gun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_Stinger','Stinger Minigun');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_FlakCannon','Flak Cannon');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_RocketLauncher','Rocket Launcher');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleWeapon_SniperRifle','Sniper Rifle');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleDamageType_LateEntry','Late Entry');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleDamageType_ReverseFriendlyFire','Reverse Fire');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleDamageType_RoundOvertime','Round Overtime');
INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('BattleDamageType_Camping','Camping');
#
#INSERT INTO %dbpre%weapons (wp_type,wp_desc) VALUES('','');

-- ---------------------------------------------------------
-- items.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%items (
  it_num smallint(5) unsigned NOT NULL auto_increment,
  it_type varchar(40) NOT NULL default '',
  it_desc varchar(40) NOT NULL default '',
  it_pickups mediumint(8) unsigned NOT NULL default 0,
  UNIQUE KEY it_num (it_num),
  UNIQUE KEY it_typ (it_type)
) Engine=MyISAM;

INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ShieldGunPickup','Shield Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AssaultRifle','Assault Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AssaultRiflePickup','Assault Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AssaultAmmoPickup','Assault Rifle Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AssaultGrenadesPickup','Assault Rifle Grenades');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('BioRifle','Bio Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('BioRiflePickup','Bio Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('BioAmmoPickup','Bio Rifle Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ShockRifle','Shock Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ShockRiflePickup','Shock Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ShockAmmoPickup','Shock Rifle Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LinkGun','Link Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LinkGunPickup','Link Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LinkAmmoPickup','Link Gun Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Minigun','Minigun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('MinigunPickup','Minigun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('MinigunAmmoPickup','Minigun Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FlakCannon','Flak Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FlakCannonPickup','Flak Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FlakAmmoPickup','Flak Cannon Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RocketLauncher','Rocket Launcher');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RocketLauncherPickup','Rocket Launcher');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RocketAmmoPickup','Rocket Launcher Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SniperRiflePickup','Lightning Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SniperAmmoPickup','Lightning Gun Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('IonPainterPickup','Ion Painter');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('PainterPickup','Ion Painter');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ONSPainterPickup','Ion Painter');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RedeemerPickup','Redeemer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SuperShockRiflePickup','Super Shock Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AdrenelinPickup','Adrenaline');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ShieldPack','Shield Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LargeShieldPickup','Large Shield Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HealthVialPickup','Health Vial');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HealthPack','Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LargeHealthPack','Large Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LargeHealthPickup','Large Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('neoMiniHealthPack','Mini Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UDamagePickup','Damage Amplifier');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UDamageReward','Damage Amplifier Reward');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ONSAVRiLPickup','AVRiL');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ONSAVRiLAmmoPickup','AVRiL Rockets');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ONSGrenadePickup','Grenade Launcher');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ONSGrenadeAmmoPickup','Grenades');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ONSMineLayerPickup','Mine Layer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ONSMineAmmoPickup','Mines');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('MiniHealthPack','Health Vial');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SuperHealthPack','Super Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AdrenalinePickup','Adrenaline');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('WeaponLocker','Weapon Locker');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UDamagePack','Damage Amplifier');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SuperShieldPack','Super Shield Pack');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicSniperRifle','Classic Sniper Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicSniperRiflePickup','Classic Sniper Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicSniperAmmoPickup','Classic Sniper Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicBioRiflePickup','Classic Bio Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicShockRiflePickup','Classic Shock Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicMinigunPickup','Classic Minigun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicFlakCannonPickup','Classic Flak Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ClassicRocketLauncherPickup','Classic Rocket Launcher');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Enforcer','Enforcer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Double Enforcer','Double Enforcer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Chainsaw','Chainsaw');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('GES Bio Rifle','GES Bio Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Pulse Gun','Pulse Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Shock Rifle','ASMD Shock Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Ripper','Ripper');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Flak Cannon','Flak Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Rocket Launcher','Rocket Launcher');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Sniper Rifle','Sniper Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Redeemer','Redeemer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Large Bullets','Bullets');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Pulse Cell','Energy Cell');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Blade Hopper','Razor Blades');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Shock Core','Shock Core');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Biosludge Ammo','Tarydium Sludge');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Flak Shells','Flak Shells');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RocketPack','Rocket Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Rifle Round','Rifle Round');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Box of Rifle Rounds','Box of Rifle Rounds');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Health Vial','Small Health Vile');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('MedBox','Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LargeMedBox','Large Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Super Health Pack','Big Keg \'O Health');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ThighPads','Thigh Pads');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Body Armor','Body Armor');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ToxinSuit','Toxin Suit');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ShieldBelt','Shield Belt');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AntiGrav Boots','AntiGrav Boots');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Invisibility','Invisibility');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Damage Amplifier','Damage Amplifier');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SCUBAGear','Scuba Gear');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('Translocator','Translocator');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RPGWeaponPickup','Magic Weapon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RPGLinkGunPickup','Magic Link Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ArtifactFlightPickup','Boots of Flight');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ArtifactInvulnerabilityPickup','Globe of Invulnerability');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ArtifactLightningRodPickup','Lightning Rod');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ArtifactMonsterSummonPickup','Summoning Charm');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ArtifactTeleportPickup','Teleporter');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ArtifactTripleDamagePickup','Triple Damage');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RipperPickup','Razorjack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('BootsOfJumpingPickup','Jump Boots');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('InvisibilityPickup','Invisibility');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('LightArmourPickup','Light Armor');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('MolecularShieldPickup','Molecular Shield');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HoloClonePickup','Holo Clone');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SoarPickup','Soar');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SoarAmmoPickup','Soar Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ParasitePickup','Parasite');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ParasiteAmmoPickup','Parasite Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('CrispePickup','Crispe');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('CrispeAmmoPickup','Crispe Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('CFXPickup','CFX');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('CFXAmmoPickup','CFX Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FyrianPickup','Fyrian Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FyrianAmmoPickup','Fyrian Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FireChuckerPickup','FireChucker');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FireChuckerAmmoPickup','FireChucker Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('PepperPotPickup','PepperPot');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('PepperPotAmmoPickup','PepperPot Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HeliosPickup','Helios');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HeliosAmmoPickup','Helios Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('PICPickup','Personal Ion Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('DisturberPickup','Transdimensional Disturber');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AirblastPickup','Airblast');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('AirblastAmmoPickup','Airblast Fuel');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('BfgPickup','BFG');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('BfgAmmoPickup','BFG Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('qs_pickup','Quicksilver');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('qs_ammopickup','Quicksilver Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('QSGPickup','QSG');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('QSGAmmoPickup','QSG Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('beretta_pickup','Beretta');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('beretta_ammo_pickup','9mm Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('bubblegun_pickup','Bubble Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('bubbleammo_pickup','Bioreactive Gas');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FleshBombRifle_pickup','FleshBomb Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FleshBombRifle_ammo_pickup','FBR darts');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FreezerPickup','Freezer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('FreezerAmmoPickup','Freezer Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HowziePickup','Howitzer Lite');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HowzieAmmoPickup','Howitzer Shells');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('PhasorPickup','Phasor');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('PhasorAmmoPickup','Phasor Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('railgun_pickup','Railgun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('railgun_ammo_pickup','Railgun Slugs');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('python_pickup','.357 Magnum Python');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('python_ammo_pickup','.357 Magnum Bullets');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('tomahawk_pickup','Tomahawk');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('tomahawk_ammopickup','Tomahawk Missiles');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('CVTPickup','Compressed Vehicle Transporter');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('CVTAmmoPickup','CVT Pre-paid Card');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('reaper_pickup','Reaper');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('MoverRiflePickup','I.A.M. (Mover)');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('DollBombPickup','Dollbomb');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HellsawPickup','Hellsaw');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RiftPadPickup','Rift Pad');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('ConstructionGunPickup','Construction Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('katana_pickup','Katana');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('NewNet_MiniGunPickup','Minigun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('NewNet_LinkGunPickup','Link Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('NewNet_FlakCannonPickup','Flak Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('NewNet_SniperRiflePickup','Sniper Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('NewNet_RocketLauncherPickup','Rocket Launcher');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('NewNet_ShockRiflePickup','Shock Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('NewNet_BioRiflePickup','Bio Rifle');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RelicDefenseInventory','Defense Relic');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RelicStrengthInventory','Strength Relic');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RelicSpeedInventory','Speed Relic');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RelicRegenInventory','Regen Relic');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RelicRedemptionInventory','Redemption Relic');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('RelicDeathInventory','Death Relic');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('XMPEnergyPickup','XMP Engergy');
#
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_ImpactHammer','Impack Hammer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_BioRifle','Bio Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Enforcer','Enforcer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_LinkGun','Link Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_ShockRifle','Shock Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_InstagibRifle','InstaGib Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Stinger','Stinger Minigun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_FlakCannon','Flak Cannon');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_RocketLauncher','Rocket Launcher');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_SniperRifle','Sniper Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Redeemer','Redeemer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Translocator','Translocator');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Avril','AVRiL');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_Enforcer','Enforcer Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_BioRifle','Bio Rifle Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_BioRifle_Content','Bio Rifle Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_LinkGun','Link Gun Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_ShockRifle','Shock Rifle Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_Stinger','Stinger Minigun Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_FlakCannon','Flak Cannon Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_RocketLauncher','Rocket Launcher Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_SniperRifle','Sniper Rifle Ammo');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('HealthVial','Health Vial');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('MediumHealth','Medium Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('SuperHealth','Super Health Pack');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTArmorPickup_Thighpads','Armor Thigh Pads');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTArmorPickup_Vest','Armor Vest');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTArmorPickup_ShieldBelt','Shield Belt');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTDroppedShieldBelt','Used Shield Belt');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTJumpBoots','Jump Boots');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTUDamage','Damage Amplifier');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Physicsgun','Physics Gun');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeaponLocker_Content','Weapon Locker');
#--------------------------------------------------------------------------------------------------
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_BioRifle_Content','Bio Rifle');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Redeemer_Content','Redeemer');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Translocator_Content','Translocator');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_Avril_Content','AVRiL');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTAmmo_AVRiL','AVRiL Ammo');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTDeployableShapedCharge','Shaped Charge');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTWeap_RipperLite','Ripper');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTArmorPickup_Helmet','Helmet');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTBerserk','Berzerk');
INSERT INTO %dbpre%items (it_type,it_desc) VALUES('UTInvisibility','Invisibility');
#
#INSERT INTO %dbpre%items (it_type,it_desc) VALUES('','');

-- ---------------------------------------------------------
-- special.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%special (
  se_num smallint(5) unsigned NOT NULL auto_increment,
  se_title varchar(30) NOT NULL default '',
  se_desc varchar(175) NOT NULL default '',
  se_trigtype tinyint(3) unsigned NOT NULL default 0,
  se_trignum tinyint(3) unsigned NOT NULL default 0,
  se_total mediumint(8) unsigned NOT NULL default 0,
  UNIQUE KEY se_num (se_num),
  KEY se_title (se_title)
) Engine=MyISAM;

INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Jackhammer','15 kills with the Impact Hammer',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Gunslinger','15 kills with the Enforcer',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Bio Hazard','15 kills with the Bio-Rifle',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Combo King','15 kills with the Shock Rifle\'s combo',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Shaftmaster','15 kills with the Link Gun\'s alt fire',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Blue Streak','15 kills with the Stinger Minigun',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Flak Master','15 kills with the Flak Cannon',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Rocket Scientist','15 kills with the Rocket Launcher',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Headhunter','15 Headshots',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Big Game Hunter','15 kills with the Longbow AVRiL',15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trigtype,se_trignum) VALUES('Road Kill','Running someone over with a vehicle.',2,1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trigtype,se_trignum) VALUES('Road Rampage','Running over 15 people with a vehicle.',3,15);
INSERT INTO %dbpre%special (se_title,se_desc,se_trigtype,se_trignum) VALUES('TransGib','Gibbing someone with a translocator.',4,1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trigtype,se_trignum) VALUES('Headshot','Delivering a killing shot to the head.',5,1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Eagle Eye','Destroying a flying vehicle (Raptor, Cicada, Fury), a speeding Scorpion, or a Viper ready to self-destruct with the Goliath or Paladin.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Bullseye','Killing an enemy with the kamikaze feature of the Scorpion or Viper.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Top Gun','Destroying a flying vehicle using a Raptor\'s missiles.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Pancake','Using a vehicle to crush an enemy player.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Hijacked','Stealing an abandoned enemy vehicle.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Juggernaut','Having two powerups at the same time: Berserk, Double Damage, and Invulnerability, or when you become a Titan or a Behemoth.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Hat Trick','3 successful flag captures in a match. They do not need to be consecutive.',3);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Denied','Destroying an enemy redeemer in flight, killing an enemy orb runner within close range of a powernode, or killing an enemy flag carrier within close range of their flag.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Assassin','Betray one of your teammates in Betrayal or kill a Titan.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Payback','Kill a rogue who betrayed your team in Betrayal.',1);
INSERT INTO %dbpre%special (se_title,se_desc,se_trignum) VALUES('Rejected','Kill an enemy skull carrier just before he captures skulls in Greed.',1);

-- ---------------------------------------------------------
-- specialtypes.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%specialtypes (
  st_type varchar(40) NOT NULL,
  st_snum smallint(5) unsigned NOT NULL,
  KEY st_type (st_type)
) Engine=MyISAM;

INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_ImpactHammer',se_num FROM %dbpre%special WHERE se_title='Jackhammer';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeShieldImpact',se_num FROM %dbpre%special WHERE se_title='Jackhammer';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_Enforcer',se_num FROM %dbpre%special WHERE se_title='Gunslinger';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_DualEnforcer',se_num FROM %dbpre%special WHERE se_title='Gunslinger';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'ClassicDamTypeEnforcer',se_num FROM %dbpre%special WHERE se_title='Gunslinger';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_BioGoo',se_num FROM %dbpre%special WHERE se_title='Bio Hazard';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeBio',se_num FROM %dbpre%special WHERE se_title='Bio Hazard';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_ShockCombo',se_num FROM %dbpre%special WHERE se_title='Combo King';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeShockCombo',se_num FROM %dbpre%special WHERE se_title='Combo King';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_LinkBeam',se_num FROM %dbpre%special WHERE se_title='Shaftmaster';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeLinkShaft',se_num FROM %dbpre%special WHERE se_title='Shaftmaster';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_Stinger',se_num FROM %dbpre%special WHERE se_title='Blue Streak';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeMinigun',se_num FROM %dbpre%special WHERE se_title='Blue Streak';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_Flak',se_num FROM %dbpre%special WHERE se_title='Flak Master';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeFlak',se_num FROM %dbpre%special WHERE se_title='Flak Master';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeFlakChunk',se_num FROM %dbpre%special WHERE se_title='Flak Master';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_Rocket',se_num FROM %dbpre%special WHERE se_title='Rocket Scientist';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_SeekingRocket',se_num FROM %dbpre%special WHERE se_title='Rocket Scientist';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeRocket',se_num FROM %dbpre%special WHERE se_title='Rocket Scientist';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'HeadShot',se_num FROM %dbpre%special WHERE se_title='Headhunter';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'UTDmgType_AvrilRocket',se_num FROM %dbpre%special WHERE se_title='Big Game Hunter';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'DamTypeONSAVRiLRocket',se_num FROM %dbpre%special WHERE se_title='Big Game Hunter';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'Pancake',se_num FROM %dbpre%special WHERE se_title='Pancake';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'RanOver',se_num FROM %dbpre%special WHERE se_title='Road Rampage';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'Impact Hammer',se_num FROM %dbpre%special WHERE se_title='Jackhammer';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'Enforcer',se_num FROM %dbpre%special WHERE se_title='Gunslinger';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'GES BioRifle',se_num FROM %dbpre%special WHERE se_title='Bio Hazard';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'Minigun',se_num FROM %dbpre%special WHERE se_title='Blue Streak';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'Flak Cannon',se_num FROM %dbpre%special WHERE se_title='Flak Master';
INSERT INTO %dbpre%specialtypes (st_type,st_snum) SELECT 'Rocket Launcher',se_num FROM %dbpre%special WHERE se_title='Rocket Scientist';

-- ---------------------------------------------------------
-- eventdesc.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%eventdesc (
  ed_num int(10) unsigned NOT NULL auto_increment,
  ed_desc varchar(32) NOT NULL default '',
  UNIQUE KEY ed_num (ed_num),
  KEY ed_desc (ed_desc)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- objectives.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%objectives (
  obj_num mediumint(8) unsigned NOT NULL auto_increment,
  obj_map mediumint(8) unsigned NOT NULL default 0,
  obj_priority tinyint(4) NOT NULL default 0,
  obj_secondary tinyint(1) unsigned NOT NULL default 0,
  obj_desc varchar(121) NOT NULL default '',
  obj_times mediumint(8) unsigned NOT NULL default 0,
  obj_besttime int(10) unsigned NOT NULL default 0,
  obj_avgtime float NOT NULL default 0,
  UNIQUE KEY obj_num (obj_num),
  KEY obj_desc (obj_desc),
  KEY obj_map (obj_map)
) Engine=MyISAM;

#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_secondary,obj_desc) VALUES(4,0,1,'Open the panel');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(4,0,'Extend the boarding platform');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(4,1,'Place explosives on the door');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(4,2,'Open rear door');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(4,3,'Open the side doors');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(4,4,'Reach the N.E.X.U.S. missile trailer');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(4,5,'Retrieve the N.E.X.U.S. missiles');
#
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(6,0,'Destroy barricade');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(6,1,'Secure forward outpost');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(6,2,'Destroy Gate Lock');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(6,3,'Destroy Command Center');
#
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,0,'Infiltrate the Base');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,1,'Activate the Ion Core');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,2,'Capture the Tank');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,3,'Destroy Access Doors');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,4,'Open Security Gate');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,5,'Shutdown Primary Dam');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,6,'Destroy the Depot Door');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,7,'Shutdown Secondary Dam');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,8,'Destroy the Blast Door');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(7,9,'Escape the Base');
#
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(8,0,'Find the Energy Core');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(8,1,'Return the Core to the vehicle');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(8,2,'Lower the bridge');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(8,3,'Cross the bridge');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(8,4,'Open the checkpoint gate');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(8,5,'Secure the checkpoint');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(8,6,'Proceed to the main gates');
#
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(9,0,'Destroy lower shield generator');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(9,1,'Destroy upper shield generator');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(9,2,'Proceed to landing bay');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(9,3,'Destroy energy bypass');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(9,4,'Destroy sentinel');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(9,5,'Use panel to unlock core hatch');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(9,6,'Destroy the conductor');
#
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(10,0,'Align the satellite dish');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(10,1,'Destroy the gate');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(10,2,'Cut the Data Cables');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(10,3,'Destroy shield component');
#INSERT INTO %dbpre%objectives (obj_map,obj_priority,obj_desc) VALUES(10,4,'Destroy the AI generator');

-- ---------------------------------------------------------
-- players.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%players (
  pnum mediumint(8) unsigned NOT NULL auto_increment,
  plr_name varchar(61) NOT NULL default '',
  plr_bot tinyint(3) unsigned NOT NULL default 0,
  plr_frags mediumint(9) NOT NULL default 0,
  plr_score int(10) NOT NULL default 0,
  plr_kills mediumint(8) unsigned NOT NULL default 0,
  plr_deaths mediumint(8) unsigned NOT NULL default 0,
  plr_suicides mediumint(8) unsigned NOT NULL default 0,
  plr_firstblood mediumint(8) unsigned NOT NULL default 0,
  plr_user varchar(35) NOT NULL default '',
  plr_id varchar(32) NOT NULL default '',
  plr_key varchar(32) NOT NULL default '',
  plr_ip varchar(21) NOT NULL default '',
  plr_netspeed mediumint(8) unsigned NOT NULL default 0,
  plr_rpg tinyint(1) unsigned NOT NULL default 0,
  plr_matches mediumint(8) unsigned NOT NULL default 0,
  plr_time bigint(19) unsigned NOT NULL default 0,
  plr_fph float NOT NULL default 0,
  plr_sph float NOT NULL default 0,
  plr_eff float NOT NULL default 0,
  plr_wins mediumint(8) unsigned NOT NULL default 0,
  plr_teamwins mediumint(8) unsigned NOT NULL default 0,
  plr_losses mediumint(8) unsigned NOT NULL default 0,
  plr_multi1 mediumint(8) unsigned NOT NULL default 0,
  plr_multi2 mediumint(8) unsigned NOT NULL default 0,
  plr_multi3 mediumint(8) unsigned NOT NULL default 0,
  plr_multi4 mediumint(8) unsigned NOT NULL default 0,
  plr_multi5 mediumint(8) unsigned NOT NULL default 0,
  plr_multi6 mediumint(8) unsigned NOT NULL default 0,
  plr_multi7 mediumint(8) unsigned NOT NULL default 0,
  plr_spree1 mediumint(8) unsigned NOT NULL default 0,
  plr_spreet1 int(10) unsigned NOT NULL default 0,
  plr_spreek1 mediumint(8) unsigned NOT NULL default 0,
  plr_spree2 mediumint(8) unsigned NOT NULL default 0,
  plr_spreet2 int(10) unsigned NOT NULL default 0,
  plr_spreek2 mediumint(8) unsigned NOT NULL default 0,
  plr_spree3 mediumint(8) unsigned NOT NULL default 0,
  plr_spreet3 int(10) unsigned NOT NULL default 0,
  plr_spreek3 mediumint(8) unsigned NOT NULL default 0,
  plr_spree4 mediumint(8) unsigned NOT NULL default 0,
  plr_spreet4 int(10) unsigned NOT NULL default 0,
  plr_spreek4 mediumint(8) unsigned NOT NULL default 0,
  plr_spree5 mediumint(8) unsigned NOT NULL default 0,
  plr_spreet5 int(10) unsigned NOT NULL default 0,
  plr_spreek5 mediumint(8) unsigned NOT NULL default 0,
  plr_spree6 mediumint(8) unsigned NOT NULL default 0,
  plr_spreet6 int(10) unsigned NOT NULL default 0,
  plr_spreek6 mediumint(8) unsigned NOT NULL default 0,
  plr_combo1 mediumint(8) unsigned NOT NULL default 0,
  plr_combo2 mediumint(8) unsigned NOT NULL default 0,
  plr_combo3 mediumint(8) unsigned NOT NULL default 0,
  plr_combo4 mediumint(8) unsigned NOT NULL default 0,
  plr_headshots mediumint(8) unsigned NOT NULL default 0,
  plr_transgib mediumint(8) unsigned NOT NULL default 0,
  plr_carjack mediumint(8) unsigned NOT NULL default 0,
  plr_roadkills mediumint(8) unsigned NOT NULL default 0,
  plr_flagcapture mediumint(8) unsigned NOT NULL default 0,
  plr_flagreturn mediumint(8) unsigned NOT NULL default 0,
  plr_flagkill mediumint(8) unsigned NOT NULL default 0,
  plr_cpcapture mediumint(8) unsigned NOT NULL default 0,
  plr_bombcarried mediumint(8) unsigned NOT NULL default 0,
  plr_bombtossed mediumint(8) unsigned NOT NULL default 0,
  plr_bombkill mediumint(8) unsigned NOT NULL default 0,
  plr_nodeconstructed mediumint(8) unsigned NOT NULL default 0,
  plr_nodedestroyed mediumint(8) unsigned NOT NULL default 0,
  plr_nodeconstdestroyed mediumint(8) unsigned NOT NULL default 0,
  UNIQUE KEY pnum (pnum),
  KEY plr_name (plr_name),
  KEY plr_bot (plr_bot,plr_name),
  KEY plr_usrid (plr_user,plr_id),
  KEY plr_sscore (plr_bot,plr_score,plr_frags,plr_deaths),
  KEY plr_skills (plr_bot,plr_kills,plr_frags,plr_deaths),
  KEY plr_sdeaths (plr_bot,plr_deaths,plr_frags),
  KEY plr_ssuicides (plr_bot,plr_suicides,plr_frags,plr_deaths),
  KEY plr_seff (plr_bot,plr_eff,plr_kills,plr_frags,plr_deaths),
  KEY plr_sfph (plr_bot,plr_fph,plr_kills,plr_frags,plr_deaths),
  KEY plr_ssph (plr_bot,plr_sph,plr_kills,plr_frags,plr_deaths),
  KEY plr_smatches (plr_bot,plr_matches,plr_kills,plr_frags,plr_deaths),
  KEY plr_stime (plr_bot,plr_time,plr_kills,plr_frags,plr_deaths),
  KEY plr_sfrags (plr_bot,plr_frags,plr_deaths),
  KEY plr_swins (plr_bot,plr_wins,plr_teamwins,plr_matches,plr_kills,plr_frags,plr_deaths)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- maps.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%maps (
  mp_num mediumint(8) unsigned NOT NULL auto_increment,
  mp_name varchar(32) NOT NULL default '',
  mp_desc varchar(32) NOT NULL default '',
  mp_author varchar(32) NOT NULL default '',
  mp_matches mediumint(8) unsigned NOT NULL default 0,
  mp_score mediumint(9) NOT NULL default 0,
  mp_kills mediumint(8) unsigned NOT NULL default 0,
  mp_deaths mediumint(8) unsigned NOT NULL default 0,
  mp_suicides mediumint(8) unsigned NOT NULL default 0,
  mp_time bigint(19) unsigned NOT NULL default 0,
  mp_lastmatch datetime NOT NULL default '0000-00-00 00:00:00',
  UNIQUE KEY mp_mapnum (mp_num),
  KEY mp_nameauth (mp_name,mp_author)
) Engine=MyISAM;

#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(1,'DM-Rankin','Rankin','Sjoerd De Jong');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(2,'CTF-BridgeOfFate','Bridge of Fate','Bastiaan (Checker) Frank');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(3,'BR-Colossus','Colossus','Dave Ewing');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(4,'AS-Convoy','Convoy','Phil Cole');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(5,'ONS-Torlan','Torlan','Streamline Studios/Hourences');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(6,'AS-FallenCity','Fallen City','Rogelio Olguin');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(7,'AS-Glacier','Glacier','Peter Respondek');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(8,'AS-Junkyard','Junkyard Escape','Phil Cole');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(9,'AS-MotherShip','MotherShip Assault','Rogelio Olguin');
#INSERT INTO %dbpre%maps (mp_num,mp_name,mp_desc,mp_author) VALUES(10,'AS-RobotFactory','Robot Factory','Chris Blundel');

-- ---------------------------------------------------------
-- servers.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%servers (
  sv_num mediumint(8) unsigned NOT NULL auto_increment,
  sv_name varchar(45) NOT NULL default '',
  sv_shortname varchar(30) NOT NULL default '',
  sv_addr varchar(60) NOT NULL default '',
  sv_matches int(10) unsigned NOT NULL default 0,
  sv_frags int(11) NOT NULL default 0,
  sv_score int(11) NOT NULL default 0,
  sv_time bigint(19) unsigned NOT NULL default 0,
  sv_lastmatch datetime NOT NULL default '0000-00-00 00:00:00',
  sv_admin varchar(35) NOT NULL default '',
  sv_email varchar(45) NOT NULL default '',
  sv_address varchar(21) NOT NULL default '',
  UNIQUE KEY sv_num (sv_num),
  KEY sv_name (sv_name),
  KEY sv_shortname (sv_shortname)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- aliases.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%aliases (
  al_pnum mediumint(8) unsigned NOT NULL default 0,
  al_key varchar(32) NOT NULL default '',
  KEY al_numkey (al_pnum,al_key)
) Engine=MyISAM;
-- ---------------------------------------------------------
-- connections.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%connections (
  cn_match int(10) unsigned NOT NULL default 0,
  cn_pnum smallint(5) unsigned NOT NULL default 0,
  cn_ctime TIMESTAMP NOT NULL default 0,
  cn_dtime TIMESTAMP NOT NULL default 0,
  KEY cn_matchplr (cn_match,cn_pnum),
  KEY cn_matchdt (cn_match,cn_dtime),
  KEY cn_times (cn_ctime,cn_dtime)
) Engine=MyISAM;
-- ---------------------------------------------------------
-- matches.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%matches (
  gm_num int(10) unsigned NOT NULL auto_increment,
  gm_server smallint(5) unsigned NOT NULL default 0,
  gm_serverversion varchar(10) NOT NULL default '',
  gm_map mediumint(8) unsigned NOT NULL default 0,
  gm_type tinyint(3) unsigned NOT NULL default 0,
  gm_uttype tinyint(1) unsigned NOT NULL default 0,
  gm_init datetime NOT NULL default '0000-00-00 00:00:00',
  gm_start datetime NOT NULL default '0000-00-00 00:00:00',
  gm_logger tinyint(3) unsigned NOT NULL default 0,
  gm_logname varchar(45) NOT NULL default '',
  gm_timeoffset float unsigned NOT NULL default 100,
  gm_rpg tinyint(1) unsigned NOT NULL default 0,
  gm_maxwave smallint(5) unsigned NOT NULL default 0,
  gm_difficulty tinyint(1) NOT NULL default 0,
  gm_mutators varchar(255) default NULL,
  gm_mapvoting tinyint(1) unsigned NOT NULL default 0,
  gm_kickvoting tinyint(1) unsigned NOT NULL default 0,
  gm_fraglimit smallint(5) unsigned NOT NULL default 0,
  gm_timelimit smallint(5) unsigned NOT NULL default 0,
  gm_overtime smallint(5) unsigned NOT NULL default 0,
  gm_minplayers tinyint(3) unsigned NOT NULL default 0,
  gm_translocator tinyint(1) unsigned NOT NULL default 0,
  gm_endtimedelay float unsigned NOT NULL default 0,
  gm_balanceteams smallint(1) unsigned NOT NULL default 0,
  gm_playersbalanceteams smallint(1) unsigned NOT NULL default 0,
  gm_friendlyfirescale varchar(10) NOT NULL default '',
  gm_linksetup varchar(26) NOT NULL default '',
  gm_gamespeed float unsigned NOT NULL default 0,
  gm_healthforkills tinyint(1) unsigned NOT NULL default 0,
  gm_allowsuperweapons tinyint(1) unsigned NOT NULL default 1,
  gm_camperalarm tinyint(1) unsigned NOT NULL default 0,
  gm_allowpickups tinyint(1) unsigned NOT NULL default 1,
  gm_allowadrenaline tinyint(1) unsigned NOT NULL default 1,
  gm_fullammo tinyint(1) unsigned NOT NULL default 0,
  gm_starttime bigint(19) unsigned NOT NULL default 0,
  gm_length bigint(19) unsigned NOT NULL default 0,
  gm_numplayers smallint(5) unsigned NOT NULL default 0,
  gm_kills smallint(5) unsigned NOT NULL default 0,
  gm_deaths smallint(5) unsigned NOT NULL default 0,
  gm_suicides smallint(5) unsigned NOT NULL default 0,
  gm_numteams tinyint(1) NOT NULL default 0,
  gm_tscore0 smallint(6) NOT NULL default 0,
  gm_tscore1 smallint(6) NOT NULL default 0,
  gm_tscore2 smallint(6) NOT NULL default 0,
  gm_tscore3 smallint(6) NOT NULL default 0,
  gm_firstblood smallint(6) NOT NULL default -1,
  gm_headshots smallint(5) unsigned NOT NULL default 0,
  gm_status tinyint(1) unsigned NOT NULL default 0,
  UNIQUE KEY gm_gnum (gm_num),
  KEY gm_gstart (gm_start),
  KEY gm_svnum (gm_server,gm_num),
  KEY gm_svmap (gm_server,gm_map),
  KEY gm_mapnum (gm_map,gm_num)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- totals.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%totals (
  tl_totals char(6) NOT NULL default 'Totals',
  tl_score int(11) NOT NULL default 0,
  tl_kills int(10) unsigned NOT NULL default 0,
  tl_deaths int(10) unsigned NOT NULL default 0,
  tl_suicides mediumint(8) unsigned NOT NULL default 0,
  tl_teamkills mediumint(8) unsigned NOT NULL default 0,
  tl_teamdeaths mediumint(8) unsigned NOT NULL default 0,
  tl_players mediumint(8) unsigned NOT NULL default 0,
  tl_matches mediumint(8) unsigned NOT NULL default 0,
  tl_time bigint(19) unsigned NOT NULL default 0,
  tl_gametime bigint(19) unsigned NOT NULL default 0,
  tl_playertime bigint(19) unsigned NOT NULL default 0,
  tl_cpcapture mediumint(8) unsigned NOT NULL default 0,
  tl_flagcapture mediumint(8) unsigned NOT NULL default 0,
  tl_flagdrop mediumint(8) unsigned NOT NULL default 0,
  tl_flagpickup mediumint(8) unsigned NOT NULL default 0,
  tl_flagreturn mediumint(8) unsigned NOT NULL default 0,
  tl_flagtaken mediumint(8) unsigned NOT NULL default 0,
  tl_flagkill mediumint(8) unsigned NOT NULL default 0,
  tl_flagassist mediumint(8) unsigned NOT NULL default 0,
  tl_bombcarried mediumint(8) unsigned NOT NULL default 0,
  tl_bombtossed mediumint(8) unsigned NOT NULL default 0,
  tl_bombdrop mediumint(8) unsigned NOT NULL default 0,
  tl_bombpickup mediumint(8) unsigned NOT NULL default 0,
  tl_bombtaken mediumint(8) unsigned NOT NULL default 0,
  tl_bombkill mediumint(8) unsigned NOT NULL default 0,
  tl_bombassist mediumint(8) unsigned NOT NULL default 0,
  tl_nodeconstructed mediumint(8) unsigned NOT NULL default 0,
  tl_nodeconstdestroyed mediumint(8) unsigned NOT NULL default 0,
  tl_nodedestroyed mediumint(8) unsigned NOT NULL default 0,
  tl_coredestroyed mediumint(8) unsigned NOT NULL default 0,
  tl_spkills mediumint(8) unsigned NOT NULL default 0,
  tl_spdeaths mediumint(8) unsigned NOT NULL default 0,
  tl_spsuicides mediumint(8) unsigned NOT NULL default 0,
  tl_spteamkills mediumint(8) unsigned NOT NULL default 0,
  tl_spteamdeaths mediumint(8) unsigned NOT NULL default 0,
  tl_spmatches mediumint(8) unsigned NOT NULL default 0,
  tl_sptime bigint(19) unsigned NOT NULL default 0,
  tl_multi1 mediumint(8) unsigned NOT NULL default 0,
  tl_multi2 mediumint(8) unsigned NOT NULL default 0,
  tl_multi3 mediumint(8) unsigned NOT NULL default 0,
  tl_multi4 mediumint(8) unsigned NOT NULL default 0,
  tl_multi5 mediumint(8) unsigned NOT NULL default 0,
  tl_multi6 mediumint(8) unsigned NOT NULL default 0,
  tl_multi7 mediumint(8) unsigned NOT NULL default 0,
  tl_spree1 mediumint(8) unsigned NOT NULL default 0,
  tl_spreet1 int(10) unsigned NOT NULL default 0,
  tl_spreek1 mediumint(8) unsigned NOT NULL default 0,
  tl_spree2 mediumint(8) unsigned NOT NULL default 0,
  tl_spreet2 int(10) unsigned NOT NULL default 0,
  tl_spreek2 mediumint(8) unsigned NOT NULL default 0,
  tl_spree3 mediumint(8) unsigned NOT NULL default 0,
  tl_spreet3 int(10) unsigned NOT NULL default 0,
  tl_spreek3 mediumint(8) unsigned NOT NULL default 0,
  tl_spree4 mediumint(8) unsigned NOT NULL default 0,
  tl_spreet4 int(10) unsigned NOT NULL default 0,
  tl_spreek4 mediumint(8) unsigned NOT NULL default 0,
  tl_spree5 mediumint(8) unsigned NOT NULL default 0,
  tl_spreet5 int(10) unsigned NOT NULL default 0,
  tl_spreek5 mediumint(8) unsigned NOT NULL default 0,
  tl_spree6 mediumint(8) unsigned NOT NULL default 0,
  tl_spreet6 int(10) unsigned NOT NULL default 0,
  tl_spreek6 mediumint(8) unsigned NOT NULL default 0,
  tl_combo1 mediumint(8) unsigned NOT NULL default 0,
  tl_combo2 mediumint(8) unsigned NOT NULL default 0,
  tl_combo3 mediumint(8) unsigned NOT NULL default 0,
  tl_combo4 mediumint(8) unsigned NOT NULL default 0,
  tl_headshots mediumint(8) unsigned NOT NULL default 0,
  tl_transgib mediumint(8) unsigned NOT NULL default 0,
  tl_carjack mediumint(8) unsigned NOT NULL default 0,
  tl_roadkills mediumint(8) unsigned NOT NULL default 0,
  tl_chfrags mediumint(8) unsigned NOT NULL default 0,
  tl_chfrags_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chfrags_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chfrags_tm bigint(19) unsigned NOT NULL default 0,
  tl_chkills mediumint(8) unsigned NOT NULL default 0,
  tl_chkills_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chkills_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chkills_tm bigint(19) unsigned NOT NULL default 0,
  tl_chdeaths mediumint(8) unsigned NOT NULL default 0,
  tl_chdeaths_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chdeaths_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chdeaths_tm bigint(19) unsigned NOT NULL default 0,
  tl_chsuicides mediumint(8) unsigned NOT NULL default 0,
  tl_chsuicides_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chsuicides_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chsuicides_tm bigint(19) unsigned NOT NULL default 0,
  tl_chfirstblood mediumint(8) unsigned NOT NULL default 0,
  tl_chfirstblood_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chfirstblood_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chfirstblood_tm bigint(19) unsigned NOT NULL default 0,
  tl_chheadshots mediumint(8) unsigned NOT NULL default 0,
  tl_chheadshots_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chheadshots_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chheadshots_tm bigint(19) unsigned NOT NULL default 0,
  tl_chcarjack mediumint(8) unsigned NOT NULL default 0,
  tl_chcarjack_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chcarjack_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chcarjack_tm bigint(19) unsigned NOT NULL default 0,
  tl_chroadkills mediumint(8) unsigned NOT NULL default 0,
  tl_chroadkills_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chroadkills_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chroadkills_tm bigint(19) unsigned NOT NULL default 0,
  tl_chmulti1 mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti1_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti1_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti1_tm bigint(19) unsigned NOT NULL default 0,
  tl_chmulti2 mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti2_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti2_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti2_tm bigint(19) unsigned NOT NULL default 0,
  tl_chmulti3 mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti3_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti3_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti3_tm bigint(19) unsigned NOT NULL default 0,
  tl_chmulti4 mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti4_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti4_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti4_tm bigint(19) unsigned NOT NULL default 0,
  tl_chmulti5 mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti5_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti5_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti5_tm bigint(19) unsigned NOT NULL default 0,
  tl_chmulti6 mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti6_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti6_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti6_tm bigint(19) unsigned NOT NULL default 0,
  tl_chmulti7 mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti7_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti7_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chmulti7_tm bigint(19) unsigned NOT NULL default 0,
  tl_chspree1 mediumint(8) unsigned NOT NULL default 0,
  tl_chspree1_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chspree1_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chspree1_tm bigint(19) unsigned NOT NULL default 0,
  tl_chspree2 mediumint(8) unsigned NOT NULL default 0,
  tl_chspree2_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chspree2_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chspree2_tm bigint(19) unsigned NOT NULL default 0,
  tl_chspree3 mediumint(8) unsigned NOT NULL default 0,
  tl_chspree3_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chspree3_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chspree3_tm bigint(19) unsigned NOT NULL default 0,
  tl_chspree4 mediumint(8) unsigned NOT NULL default 0,
  tl_chspree4_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chspree4_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chspree4_tm bigint(19) unsigned NOT NULL default 0,
  tl_chspree5 mediumint(8) unsigned NOT NULL default 0,
  tl_chspree5_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chspree5_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chspree5_tm bigint(19) unsigned NOT NULL default 0,
  tl_chspree6 mediumint(8) unsigned NOT NULL default 0,
  tl_chspree6_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chspree6_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chspree6_tm bigint(19) unsigned NOT NULL default 0,
  tl_chfph float unsigned NOT NULL default 0,
  tl_chfph_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chfph_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chfph_tm bigint(19) unsigned NOT NULL default 0,
  tl_chcpcapture mediumint(8) unsigned NOT NULL default 0,
  tl_chcpcapture_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chcpcapture_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chcpcapture_tm bigint(19) unsigned NOT NULL default 0,
  tl_chflagcapture mediumint(8) unsigned NOT NULL default 0,
  tl_chflagcapture_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chflagcapture_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chflagcapture_tm bigint(19) unsigned NOT NULL default 0,
  tl_chflagreturn mediumint(8) unsigned NOT NULL default 0,
  tl_chflagreturn_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chflagreturn_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chflagreturn_tm bigint(19) unsigned NOT NULL default 0,
  tl_chflagkill mediumint(8) unsigned NOT NULL default 0,
  tl_chflagkill_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chflagkill_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chflagkill_tm bigint(19) unsigned NOT NULL default 0,
  tl_chbombcarried mediumint(8) unsigned NOT NULL default 0,
  tl_chbombcarried_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chbombcarried_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chbombcarried_tm bigint(19) unsigned NOT NULL default 0,
  tl_chbombtossed mediumint(8) unsigned NOT NULL default 0,
  tl_chbombtossed_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chbombtossed_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chbombtossed_tm bigint(19) unsigned NOT NULL default 0,
  tl_chbombkill mediumint(8) unsigned NOT NULL default 0,
  tl_chbombkill_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chbombkill_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chbombkill_tm bigint(19) unsigned NOT NULL default 0,
  tl_chnodeconstructed mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstructed_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstructed_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstructed_tm bigint(19) unsigned NOT NULL default 0,
  tl_chnodedestroyed mediumint(8) unsigned NOT NULL default 0,
  tl_chnodedestroyed_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chnodedestroyed_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chnodedestroyed_tm bigint(19) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyed mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyed_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyed_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyed_tm bigint(19) unsigned NOT NULL default 0,
  tl_chwins mediumint(8) unsigned NOT NULL default 0,
  tl_chwins_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chwins_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chwins_tm bigint(19) unsigned NOT NULL default 0,
  tl_chteamwins mediumint(8) unsigned NOT NULL default 0,
  tl_chteamwins_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chteamwins_gms mediumint(8) unsigned NOT NULL default 0,
  tl_chteamwins_tm bigint(19) unsigned NOT NULL default 0,
  tl_chfragssg mediumint(8) unsigned NOT NULL default 0,
  tl_chfragssg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chfragssg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chfragssg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chfragssg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chkillssg mediumint(8) unsigned NOT NULL default 0,
  tl_chkillssg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chkillssg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chkillssg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chkillssg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chdeathssg mediumint(8) unsigned NOT NULL default 0,
  tl_chdeathssg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chdeathssg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chdeathssg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chdeathssg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chsuicidessg mediumint(8) unsigned NOT NULL default 0,
  tl_chsuicidessg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chsuicidessg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chsuicidessg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chsuicidessg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chcarjacksg mediumint(8) unsigned NOT NULL default 0,
  tl_chcarjacksg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chcarjacksg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chcarjacksg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chcarjacksg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chroadkillssg mediumint(8) unsigned NOT NULL default 0,
  tl_chroadkillssg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chroadkillssg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chroadkillssg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chroadkillssg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chcpcapturesg mediumint(8) unsigned NOT NULL default 0,
  tl_chcpcapturesg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chcpcapturesg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chcpcapturesg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chcpcapturesg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chflagcapturesg mediumint(8) unsigned NOT NULL default 0,
  tl_chflagcapturesg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chflagcapturesg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chflagcapturesg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chflagcapturesg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chflagreturnsg mediumint(8) unsigned NOT NULL default 0,
  tl_chflagreturnsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chflagreturnsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chflagreturnsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chflagreturnsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chflagkillsg mediumint(8) unsigned NOT NULL default 0,
  tl_chflagkillsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chflagkillsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chflagkillsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chflagkillsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chbombcarriedsg mediumint(8) unsigned NOT NULL default 0,
  tl_chbombcarriedsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chbombcarriedsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chbombcarriedsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chbombcarriedsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chbombtossedsg mediumint(8) unsigned NOT NULL default 0,
  tl_chbombtossedsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chbombtossedsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chbombtossedsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chbombtossedsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chbombkillsg mediumint(8) unsigned NOT NULL default 0,
  tl_chbombkillsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chbombkillsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chbombkillsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chbombkillsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chnodeconstructedsg mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstructedsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstructedsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chnodeconstructedsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstructedsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chnodeconstdestroyedsg mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyedsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyedsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyedsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chnodeconstdestroyedsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  tl_chnodedestroyedsg mediumint(8) unsigned NOT NULL default 0,
  tl_chnodedestroyedsg_plr mediumint(8) unsigned NOT NULL default 0,
  tl_chnodedestroyedsg_tm bigint(19) unsigned NOT NULL default 0,
  tl_chnodedestroyedsg_map mediumint(8) unsigned NOT NULL default 0,
  tl_chnodedestroyedsg_date datetime NOT NULL default '0000-00-00 00:00:00',
  UNIQUE KEY tl_tot (tl_totals)
) Engine=MyISAM;

INSERT INTO %dbpre%totals (tl_totals) VALUES('Totals');

-- ---------------------------------------------------------
-- gplayers.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gplayers (
  gp_match int(10) unsigned NOT NULL default 0,
  gp_num smallint(5) unsigned NOT NULL default 0,
  gp_bot tinyint(3) unsigned NOT NULL default 0,
  gp_pnum mediumint(8) unsigned NOT NULL default 0,
  gp_ip varchar(21) NOT NULL default '',
  gp_netspeed mediumint(8) unsigned NOT NULL default 0,
  gp_ping smallint(5) unsigned NOT NULL default 0,
  gp_packetloss int(10) unsigned NOT NULL default 0,
  gp_tscore0 smallint(6) NOT NULL default 0,
  gp_tscore1 smallint(6) NOT NULL default 0,
  gp_tscore2 smallint(6) NOT NULL default 0,
  gp_tscore3 smallint(6) NOT NULL default 0,
  gp_kills0 smallint(5) unsigned NOT NULL default 0,
  gp_kills1 smallint(5) unsigned NOT NULL default 0,
  gp_kills2 smallint(5) unsigned NOT NULL default 0,
  gp_kills3 smallint(5) unsigned NOT NULL default 0,
  gp_deaths0 smallint(5) unsigned NOT NULL default 0,
  gp_deaths1 smallint(5) unsigned NOT NULL default 0,
  gp_deaths2 smallint(5) unsigned NOT NULL default 0,
  gp_deaths3 smallint(5) unsigned NOT NULL default 0,
  gp_suicides0 smallint(5) unsigned NOT NULL default 0,
  gp_suicides1 smallint(5) unsigned NOT NULL default 0,
  gp_suicides2 smallint(5) unsigned NOT NULL default 0,
  gp_suicides3 smallint(5) unsigned NOT NULL default 0,
  gp_time0 int(10) unsigned NOT NULL default 0,
  gp_time1 int(10) unsigned NOT NULL default 0,
  gp_time2 int(10) unsigned NOT NULL default 0,
  gp_time3 int(10) unsigned NOT NULL default 0,
  gp_rstart decimal(14,8) NOT NULL default 0,
  gp_rchange decimal(14,8) NOT NULL default 0,
  gp_firstblood tinyint(3) unsigned NOT NULL default 0,
  gp_teamkills0 smallint(5) unsigned NOT NULL default 0,
  gp_teamkills1 smallint(5) unsigned NOT NULL default 0,
  gp_teamkills2 smallint(5) unsigned NOT NULL default 0,
  gp_teamkills3 smallint(5) unsigned NOT NULL default 0,
  gp_teamdeaths0 smallint(5) unsigned NOT NULL default 0,
  gp_teamdeaths1 smallint(5) unsigned NOT NULL default 0,
  gp_teamdeaths2 smallint(5) unsigned NOT NULL default 0,
  gp_teamdeaths3 smallint(5) unsigned NOT NULL default 0,
  gp_capcarry0 smallint(5) unsigned NOT NULL default 0,
  gp_capcarry1 smallint(5) unsigned NOT NULL default 0,
  gp_capcarry2 smallint(5) unsigned NOT NULL default 0,
  gp_capcarry3 smallint(5) unsigned NOT NULL default 0,
  gp_tossed0 smallint(5) unsigned NOT NULL default 0,
  gp_tossed1 smallint(5) unsigned NOT NULL default 0,
  gp_tossed2 smallint(5) unsigned NOT NULL default 0,
  gp_tossed3 smallint(5) unsigned NOT NULL default 0,
  gp_drop0 smallint(5) unsigned NOT NULL default 0,
  gp_drop1 smallint(5) unsigned NOT NULL default 0,
  gp_drop2 smallint(5) unsigned NOT NULL default 0,
  gp_drop3 smallint(5) unsigned NOT NULL default 0,
  gp_pickup0 smallint(5) unsigned NOT NULL default 0,
  gp_pickup1 smallint(5) unsigned NOT NULL default 0,
  gp_pickup2 smallint(5) unsigned NOT NULL default 0,
  gp_pickup3 smallint(5) unsigned NOT NULL default 0,
  gp_return0 smallint(5) unsigned NOT NULL default 0,
  gp_return1 smallint(5) unsigned NOT NULL default 0,
  gp_return2 smallint(5) unsigned NOT NULL default 0,
  gp_return3 smallint(5) unsigned NOT NULL default 0,
  gp_taken0 smallint(5) unsigned NOT NULL default 0,
  gp_taken1 smallint(5) unsigned NOT NULL default 0,
  gp_taken2 smallint(5) unsigned NOT NULL default 0,
  gp_taken3 smallint(5) unsigned NOT NULL default 0,
  gp_typekill0 smallint(5) unsigned NOT NULL default 0,
  gp_typekill1 smallint(5) unsigned NOT NULL default 0,
  gp_typekill2 smallint(5) unsigned NOT NULL default 0,
  gp_typekill3 smallint(5) unsigned NOT NULL default 0,
  gp_assist0 smallint(5) unsigned NOT NULL default 0,
  gp_assist1 smallint(5) unsigned NOT NULL default 0,
  gp_assist2 smallint(5) unsigned NOT NULL default 0,
  gp_assist3 smallint(5) unsigned NOT NULL default 0,
  gp_holdtime0 int(10) unsigned NOT NULL default 0,
  gp_holdtime1 int(10) unsigned NOT NULL default 0,
  gp_holdtime2 int(10) unsigned NOT NULL default 0,
  gp_holdtime3 int(10) unsigned NOT NULL default 0,
  gp_extraa0 smallint(5) unsigned NOT NULL default 0,
  gp_extraa1 smallint(5) unsigned NOT NULL default 0,
  gp_extraa2 smallint(5) unsigned NOT NULL default 0,
  gp_extraa3 smallint(5) unsigned NOT NULL default 0,
  gp_extrab0 smallint(5) unsigned NOT NULL default 0,
  gp_extrab1 smallint(5) unsigned NOT NULL default 0,
  gp_extrab2 smallint(5) unsigned NOT NULL default 0,
  gp_extrab3 smallint(5) unsigned NOT NULL default 0,
  gp_extrac0 smallint(5) unsigned NOT NULL default 0,
  gp_extrac1 smallint(5) unsigned NOT NULL default 0,
  gp_extrac2 smallint(5) unsigned NOT NULL default 0,
  gp_extrac3 smallint(5) unsigned NOT NULL default 0,
  gp_multi1 smallint(5) unsigned NOT NULL default 0,
  gp_multi2 smallint(5) unsigned NOT NULL default 0,
  gp_multi3 smallint(5) unsigned NOT NULL default 0,
  gp_multi4 smallint(5) unsigned NOT NULL default 0,
  gp_multi5 smallint(5) unsigned NOT NULL default 0,
  gp_multi6 smallint(5) unsigned NOT NULL default 0,
  gp_multi7 smallint(5) unsigned NOT NULL default 0,
  gp_spree1 smallint(5) unsigned NOT NULL default 0,
  gp_spree2 smallint(5) unsigned NOT NULL default 0,
  gp_spree3 smallint(5) unsigned NOT NULL default 0,
  gp_spree4 smallint(5) unsigned NOT NULL default 0,
  gp_spree5 smallint(5) unsigned NOT NULL default 0,
  gp_spree6 smallint(5) unsigned NOT NULL default 0,
  gp_combo1 smallint(5) unsigned NOT NULL default 0,
  gp_combo2 smallint(5) unsigned NOT NULL default 0,
  gp_combo3 smallint(5) unsigned NOT NULL default 0,
  gp_combo4 smallint(5) unsigned NOT NULL default 0,
  gp_headshots smallint(5) unsigned NOT NULL default 0,
  gp_transgib smallint(5) unsigned NOT NULL default 0,
  gp_carjack smallint(5) unsigned NOT NULL default 0,
  gp_roadkills smallint(5) unsigned NOT NULL default 0,
  gp_rank tinyint(3) unsigned NOT NULL default 0,
  gp_team tinyint(3) NOT NULL default 0,
  KEY gp_match (gp_match),
  KEY gp_pnum (gp_pnum),
  KEY gp_plrgame (gp_pnum,gp_match),
  KEY gp_gnumrank (gp_match,gp_rank)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gkills.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gkills (
  gk_match int(10) unsigned NOT NULL default 0,
  gk_killer smallint(6) NOT NULL default 0,
  gk_victim smallint(6) NOT NULL default 0,
  gk_time int(10) unsigned NOT NULL default 0,
  gk_kweapon smallint(6) NOT NULL default 0,
  gk_vweapon smallint(6) NOT NULL default 0,
  gk_kteam tinyint(4) NOT NULL default 0,
  gk_vteam tinyint(4) NOT NULL default 0,
  KEY gk_gnum (gk_match)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gchat.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gchat (
  gc_num bigint(12) unsigned NOT NULL auto_increment,
  gc_match int(10) unsigned NOT NULL default 0,
  gc_plr smallint(6) NOT NULL default 0,
  gc_team tinyint(3) unsigned NOT NULL default 0,
  gc_time int(10) unsigned NOT NULL default 0,
  gc_text varchar(255) NOT NULL default '',
  UNIQUE KEY gc_cnum (gc_num),
  KEY gc_matchtime (gc_match,gc_time)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gevents.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gevents (
  ge_num bigint(12) unsigned NOT NULL auto_increment,
  ge_match int(10) unsigned NOT NULL default 0,
  ge_plr smallint(6) NOT NULL default 0,
  ge_event tinyint(3) unsigned NOT NULL default 0,
  ge_time int(10) unsigned NOT NULL default 0,
  ge_length int(10) unsigned NOT NULL default 0,
  ge_quant mediumint(9) NOT NULL default 0,
  ge_reason tinyint(3) unsigned NOT NULL default 0,
  ge_opponent smallint(6) NOT NULL default 0,
  ge_item smallint(5) unsigned NOT NULL default 0,
  UNIQUE KEY ge_num (ge_num),
  KEY ge_gnumev (ge_match,ge_event,ge_num),
  KEY ge_kstype (ge_event,ge_match,ge_plr,ge_time)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gitems.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gitems (
  gi_match int(8) unsigned NOT NULL default 0,
  gi_item smallint(5) unsigned NOT NULL default 0,
  gi_plr smallint(6) NOT NULL default 0,
  gi_pickups smallint(5) unsigned NOT NULL default 0,
  KEY gi_gnumit (gi_match,gi_item)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gscores.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gscores (
  gs_match int(10) unsigned NOT NULL default 0,
  gs_player smallint(6) NOT NULL default 0,
  gs_time int(10) unsigned NOT NULL default 0,
  gs_score float NOT NULL default 0,
  gs_team tinyint(4) NOT NULL default 0,
  KEY gs_gnumtime (gs_match,gs_time)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gspecials.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gspecials (
  gs_match int(10) unsigned NOT NULL,
  gs_player smallint(5) unsigned NOT NULL,
  gs_stype smallint(5) unsigned NOT NULL,
  gs_total mediumint(8) unsigned NOT NULL default 0,
  KEY gs_mps (gs_match,gs_player,gs_stype)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gwaccuracy.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gwaccuracy (
  gwa_num int(10) unsigned NOT NULL auto_increment,
  gwa_match mediumint(8) unsigned NOT NULL default 0,
  gwa_player mediumint(8) unsigned NOT NULL default 0,
  gwa_weapon smallint(5) unsigned NOT NULL default 0,
  gwa_fired int(10) unsigned NOT NULL default 0,
  gwa_hits int(10) unsigned NOT NULL default 0,
  gwa_damage int(10) unsigned NOT NULL default 0,
  UNIQUE KEY gwa_num (gwa_num),
  KEY gwa_mplrwp (gwa_match,gwa_player,gwa_weapon)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- gbots.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%gbots (
  gb_match int(10) unsigned NOT NULL default 0,
  gb_bot smallint(5) unsigned NOT NULL default 0,
  gb_skill tinyint(3) NOT NULL default 0,
  gb_alertness float NOT NULL default 0,
  gb_accuracy float NOT NULL default 0,
  gb_aggressive float NOT NULL default 0,
  gb_strafing float NOT NULL default 0,
  gb_style float NOT NULL default 0,
  gb_tactics float NOT NULL default 0,
  gb_transloc float NOT NULL default 0,
  gb_reaction float NOT NULL default 0,
  gb_jumpiness float NOT NULL default 0,
  gb_favorite smallint(5) unsigned NOT NULL default 0,
  KEY gb_mbot (gb_match,gb_bot)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- playersgt.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%playersgt (
  gt_num int(10) unsigned NOT NULL auto_increment,
  gt_pnum mediumint(8) unsigned NOT NULL,
  gt_tnum smallint(5) unsigned NOT NULL default 0,
  gt_type tinyint(3) unsigned NOT NULL default 0,
  gt_score int(10) NOT NULL default 0,
  gt_frags mediumint(9) NOT NULL default 0,
  gt_kills mediumint(8) unsigned NOT NULL default 0,
  gt_deaths mediumint(8) unsigned NOT NULL default 0,
  gt_suicides mediumint(8) unsigned NOT NULL default 0,
  gt_teamkills mediumint(8) unsigned NOT NULL default 0,
  gt_teamdeaths mediumint(8) unsigned NOT NULL default 0,
  gt_sph float NOT NULL default 0,
  gt_eff float NOT NULL default 0,
  gt_wins mediumint(8) unsigned NOT NULL default 0,
  gt_losses mediumint(8) unsigned NOT NULL default 0,
  gt_matches mediumint(8) unsigned NOT NULL default 0,
  gt_time bigint(19) unsigned NOT NULL default 0,
  gt_rank decimal(14,8) NOT NULL default 0,
  gt_capcarry mediumint(8) unsigned NOT NULL default 0,
  gt_tossed mediumint(8) unsigned NOT NULL default 0,
  gt_drop mediumint(8) unsigned NOT NULL default 0,
  gt_pickup mediumint(8) unsigned NOT NULL default 0,
  gt_return mediumint(8) unsigned NOT NULL default 0,
  gt_taken mediumint(8) unsigned NOT NULL default 0,
  gt_typekill mediumint(8) unsigned NOT NULL default 0,
  gt_assist mediumint(8) unsigned NOT NULL default 0,
  gt_holdtime bigint(19) unsigned NOT NULL default 0,
  gt_extraa mediumint(8) unsigned NOT NULL default 0,
  gt_extrab mediumint(8) unsigned NOT NULL default 0,
  gt_extrac mediumint(8) unsigned NOT NULL default 0,
  UNIQUE KEY gt_num (gt_num),
  KEY gt_pnumt (gt_pnum,gt_type),
  KEY gt_rank (gt_rank)
) Engine=MyISAM;
-- ---------------------------------------------------------
-- playerspecial.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%playerspecial (
  ps_pnum mediumint(8) unsigned NOT NULL,
  ps_stype smallint(5) unsigned NOT NULL,
  ps_total mediumint(8) unsigned NOT NULL default 0,
  KEY ps_ptype (ps_pnum,ps_stype)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- pitems.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%pitems (
  pi_plr mediumint(8) unsigned NOT NULL default 0,
  pi_item smallint(5) unsigned NOT NULL default 0,
  pi_pickups mediumint(8) unsigned NOT NULL default 0,
  KEY pi_plritm(pi_plr,pi_item)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- pwkills.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%pwkills (
  pwk_num int(10) unsigned NOT NULL auto_increment,
  pwk_player mediumint(8) unsigned NOT NULL default 0,
  pwk_weapon smallint(5) unsigned NOT NULL default 0,
  pwk_frags mediumint(8) NOT NULL default 0,
  pwk_kills mediumint(8) unsigned NOT NULL default 0,
  pwk_deaths mediumint(8) unsigned NOT NULL default 0,
  pwk_held mediumint(8) unsigned NOT NULL default 0,
  pwk_suicides mediumint(8) unsigned NOT NULL default 0,
  pwk_fired int(10) unsigned NOT NULL default 0,
  pwk_hits int(10) unsigned NOT NULL default 0,
  pwk_damage int(10) unsigned NOT NULL default 0,
  UNIQUE KEY pwk_num (pwk_num),
  KEY pwk_plrwp (pwk_player,pwk_weapon)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- mwkills.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%mwkills (
  mwk_num mediumint(8) unsigned NOT NULL auto_increment,
  mwk_map mediumint(8) unsigned NOT NULL default 0,
  mwk_weapon smallint(5) unsigned NOT NULL default 0,
  mwk_kills mediumint(8) unsigned NOT NULL default 0,
  mwk_deaths mediumint(8) unsigned NOT NULL default 0,
  mwk_held mediumint(8) unsigned NOT NULL default 0,
  mwk_suicides mediumint(8) unsigned NOT NULL default 0,
  UNIQUE KEY mwk_num (mwk_num),
  KEY mwk_mapwp (mwk_map,mwk_weapon)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- tkills.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%tkills (
  tk_match int(10) unsigned NOT NULL default 0,
  tk_team tinyint(3) unsigned NOT NULL default 0,
  tk_score smallint(6) NOT NULL default 0,
  tk_time int(10) unsigned NOT NULL default 0,
  KEY tk_gnumteam (tk_match,tk_team,tk_time)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- config.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%config (
  num smallint(5) unsigned NOT NULL auto_increment,
  conf varchar(20) NOT NULL default '',
  type varchar(120) NOT NULL default '',
  value varchar(60) NOT NULL default '',
  name varchar(30) NOT NULL default '',
  descr varchar(100) NOT NULL default '',
  UNIQUE KEY num (num)
) Engine=MyISAM;

INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('Version','h0','3.10','Version','UTStatsDB version.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('AdminPass','p30','admin','Admin Pass','Administrative password.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('UpdatePass','p30','pass','Update Pass','Password used for running log parser.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('title','s50','UTStatsDB Server Stats','Title Bar','Title displayed on browser window.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('lang','s2','EN','Language','Language (current translations available: EN, DE)');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('php_timelimit','i8','90','PHP Time Limit','Time limit for PHP to time out while processing logs.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('maxmatches','i8','0','Max. Matches','Maximum matches to keep (0 = keep all).');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('lockname','s30','UTStatsDB','Lock Name','Set to unique name if running multiple stats systems on one server. Blank to disable.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('rpgini','s200','','UTRPG Ini','UTRPG .ini file location. Only one per stats server.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('demodir','s200','','Demorec Path','Path to locate or store demorecs into.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('demoext','s10','','Demorec Extension','Extension of demorec files.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('playerspage','i5','30','Players Per Page','Number of players to list per page.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('serverspage','i5','30','Servers Per Page','Number of servers to list per page.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('mapspage','i5','30','Maps Per Page','Number of maps to list per page.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('matchespage','i5','35','Matches Per Page','Number of matches to list per page.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('navbar','b2|Side|Top','0','Navigation Bar','Use standard side or top navigation bar.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('layout','i2','1','Layout','Layout to use: 1=Default ngStats, 2=Smaller fonts, 3=Dark colors/small fonts, 4=Small/Dark/No bold');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('dateformat','b3|US-12hr|US-24hr|Europe','0','Date Format','Date Format');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('minchmatches','i5','5','Min. CH Matches','Minimum matches for player to appear on career highs.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('minchtime','i8','10','Min. CH Time','Minimum time in minutes for player to appear on career highs.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('minrankmatches','i5','0','Min. Rank Matches','Minimum matches for player to be ranked.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('minranktime','i8','0','Min. Rank Time','Minimum time in minutes for player to be ranked.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('useshortname','b2|Disabled|Enabled','0','Use Short Name','Use server short name instead of full name.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('ranksystem','b2|Disabled|Enabled','1','Rank System','Enable ranking system.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('rankbots','b2|Disabled|Enabled','0','Rank Bots','Include bots in ranking system.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('savesingle','b3|Two Humans|Two Humans/Bots|One','2','Minimum Players','Save matches with single players.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('allowincomplete','b4|None|Map Change|Unknown/Map Change|Server Quit/Unknown/Map Change','1','Allow Incomplete','Allow incomplete matches.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('discardscoreless','b2|Disabled|Enabled','1','Discard Scoreless','Discard matches without positive scores.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('skipinsession','b2|Disabled|Enabled','0','Skip In-Session','Enable if matches in session do not use temporary extensions.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('ignorelogtype','b2|Disabled|Enabled','1','Ignore Log Type','Enable to remove \'Log\' from beginning of game types.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('usestatsname','b2|Disabled|Enabled','1','Use Stats Name','Enable to track users by global stats name and password instead of player name.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('playersearch','b2|Disabled|Enabled','1','Player Search','Enable player search function in player list.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('mapsearch','b3|Disabled|Enabled|Multiple Pages Only','1','Map Search','Enable map search function in map list.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('showbots','b2|Disabled|Enabled','1','Show Bots','Enable to display bots in player list.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('plistall','b2|Disabled|Enabled','0','Player List All','Enable to include bots in player list by default.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('fullvehiclestats','b2|Disabled|Enabled','1','Full Vehicle Stats','Enable if using OLStats to display full vehicle/turret stats.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('allowswitches','b2|Disabled|Enabled','1','Allow Switches','Enable to allow debug switches log parser.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('serverlist','b2|Disabled|Enabled','1','Server List','Server list option shown on main menu.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('invasiontotals','b2|Disabled|Enabled','0','Invasion Totals','Enable to include Invasion match info in totals and player totals.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('bothighs','b2|Disabled|Enabled','0','Bot Highs','Enable to include bots in totals, match highs, and career highs.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('criticalfix','b2|Disabled|Enabled','1','Critical Fix','Fix for UT2004 bug with critical frags not granting enough points.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('ut99weapons','b2|Disabled|Enabled','0','UT99 Weap Prefix','Add prefix to UT99 weapons to separate from non-UT99 weapons.');
INSERT INTO %dbpre%config (conf,type,value,name,descr) VALUES('AutoParse','b2|Disabled|Enabled','0','Auto-parse','Set to true to have OLSendLog automatically parse after receiving a new log.');

-- ---------------------------------------------------------
-- configset.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%configset (
  cnfs_num smallint(5) NOT NULL default 0,
  title_msg text NOT NULL,
  title_msgDesc varchar(150) NOT NULL default '',
  UNIQUE KEY cnfs_num (cnfs_num)
) Engine=MyISAM;

INSERT INTO %dbpre%configset VALUES(0,'Welcome to UTStatsDB.<br /><br />This site is running the Unreal Tournament local stats database program.<br />For more information on UTStatsDB visit the homepage at <a href=\"https://utstatsdb.com\">https://utstatsdb.com</a>.','Main page text.');

-- ---------------------------------------------------------
-- configlogs.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%configlogs (
  num smallint(5) unsigned NOT NULL auto_increment,
  logpath varchar(200) NOT NULL default '',
  backuppath varchar(200) NOT NULL default '',
  prefix varchar(60) NOT NULL default '',
  chatprefix varchar(60) NOT NULL default '',
  chatrequire tinyint(1) NOT NULL default 0,
  noport tinyint(1) NOT NULL default 0,
  ftpserver varchar(100) NOT NULL default '',
  ftppath varchar(200) NOT NULL default '',
  passive tinyint(1) NOT NULL default 1,
  alllogs tinyint(1) NOT NULL default 1,
  ftpuser varchar(30) NOT NULL default '',
  ftppass varchar(30) NOT NULL default '',
  deftype tinyint(1) NOT NULL default 0,
  defteam tinyint(1) NOT NULL default 0,
  demoftppath varchar(200) NOT NULL default '',
  multicheck tinyint(1) NOT NULL default 0,
  UNIQUE KEY num (num)
) Engine=MyISAM;

INSERT INTO %dbpre%configlogs (logpath,prefix) VALUES('./Logs/','Stats_');
#INSERT INTO %dbpre%configlogs (logpath,prefix) VALUES('./Logs/','Unreal.ngLog.');

-- ---------------------------------------------------------
-- configmenu.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%configmenu (
  num smallint(5) unsigned NOT NULL auto_increment,
  url varchar(200) NOT NULL default '',
  descr varchar(30) NOT NULL default '',
  UNIQUE KEY num (num)
) Engine=MyISAM;

-- ---------------------------------------------------------
-- configquery.sql
-- ---------------------------------------------------------
CREATE TABLE %dbpre%configquery (
  num smallint(5) unsigned NOT NULL auto_increment,
  server varchar(200) NOT NULL default '',
  port smallint(5) unsigned NOT NULL default 7777,
  query smallint(5) unsigned NOT NULL default 7778,
  type tinyint(1) NOT NULL default 0,
  password varchar(40) NOT NULL default '',
  link varchar(200) NOT NULL default '',
  spectators tinyint(1) NOT NULL default 1,
  bots tinyint(1) NOT NULL default 1,
  UNIQUE KEY num (num)
) Engine=MyISAM;

