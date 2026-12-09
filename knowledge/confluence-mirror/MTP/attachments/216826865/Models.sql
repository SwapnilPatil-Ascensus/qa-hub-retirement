-- Table stores values for all GroupIDs
-- GroupType:
-- 0 - GroupIDs assigned to plans in RULES..PRGEN
-- 2 - Book of business GroupIDs (Loans, Models Self Directed Brokerage)
select * from GLOBAL..GROUPS --where GroupType = 2
where GroupID in ('VanGuardBOB','MLEBOB')

select * from RULES..PRGROUP
 where GenPlanIDSys in ('266037','215805')

-- 3 types of Models, defined in GLOBAL..BOBDEF
-- 1 - Exclusive to One Model only
-- 2 - Single Model Plus Core Funds
-- 3 - Multiple Models Plus Core Funds - currently not used
select * from GLOBAL..BOBDEF
where GroupID in ('VanGuardBOB','MLEBOB')

-- Query to get model type
select B.GroupID,G.GenPlanIDSys,B.ModelFundOption
  from GLOBAL..BOBDEF B
inner join RULES..PRGROUP P on P.GroupID = B.GroupID 
inner join RULES..PRGEN G on G.GenPlanIDSys = P.GenPlanIDSys
 where G.GenPlanIDSys in ('266037','215805')

-- Plan Models
select * from RULES..PRMODELFUND
where GenPlanIDSys = '215805'

select * from RULES..PRMODELFUND
where ModelFundID like 'FishIRA%' --'ENT%'

-- Model Types
select * from BISYS..ModelType
where ModelTypeID in (300053,300232,300082,300233,300042)

-- Maps ModelTypeID to ModelFundID
select * from BISYS..ModelSelection 
where ModelFundID like 'SS215805%' 
order by ModelTypeID

-- Model definition
-- Usde by Model Rebalance service for automated scheduled model rebalance
-- Model is rebalanced if model new calculated variance is greater VariancePct and model market value is greater Threshold Amount  
select * from GLOBAL..GMODELFUND
where ModelFundID like 'ML266037%' 

select * from GLOBAL..GMODELFUND
where ModelFundID like 'FishIRA%' 

-- 1 - Exclusive to One Model only
-- Plan has 1 set of funds which play dual roles: 
-- Core funds - participant not enrolled in model
-- Model Sub funds - participant enrolled in model
-- Participant can have investment elections and balances either in Core funds or Model Subfunds
select GenPlanIDSys,FundID,FundCode,FundLongName,FundStatus,FundLimitPct,ModelOnlyInd
  from RULES..PRFUND
where GenPlanIDSys = '215805' and FundStatus < 2 

-- 2 - Single Model Plus Core Funds
-- Plan has Core Funds + separate set of model sub funds. These funds have the same CUSIPs as Core Funds
-- Participant can have investment elections and balances in both Core funds and Model Subfunds
select GenPlanIDSys,FundID,FundCode,FundLongName,FundStatus,FundLimitPct,ModelOnlyInd
  from RULES..PRFUND
where GenPlanIDSys = '266037' and FundStatus < 2 -- Merrill Lynch with Single model plus Core Funds models
order by ModelOnlyInd,FundCode

-- Core and Model Subfunds (Mirror funds) have FundID as Core funds prefixed by 2 letters (GM, FM etc) and the same CUSIP
select GenPlanIDSys,FundID,FundCode,FundLongName,FundStatus,FundLimitPct,ModelOnlyInd 
  from RULES..PRFUND
where GenPlanIDSys = '265741' and FundID like '%NEFRX'

select GlobFundID,GlobFundLongName,GlobFundCUSIP  
  from GLOBAL..GFUND 
where GlobFundID like '%NEFRX'

-- Model rebalance frequency definition
select * from BISYS..AssetRebalFreq

-- Threshold Amount
select * --ThresholdAmt = convert(money,ProcessValue)
  from BISYS..ProcessKey
 where ProcessName = 'REBALANCE'
   and ProcessSection = 'RebalProcess'
   and ProcessKey = 'RebalThresholdAmt'
   
-- Model definitions, table holds historical data, need to get model info for the latest EffectiveDate
select GM.EffectiveDate, GM.ModelFundID, GM.GlobFundID, GM.ModelFundPct 
  from GLOBAL..GMODELDEF GM
where GM.ModelFundID = 'SS21580501' -- ModelFundID from PRMODELFUND
and GM.EffectiveDate = (select max(GM1.EffectiveDate) from GLOBAL..GMODELDEF GM1
                         where GM1.ModelFundID = GM.ModelFundID)

select GM.EffectiveDate, GM.ModelFundID, GM.GlobFundID, GM.ModelFundPct 
  from GLOBAL..GMODELDEF GM
where GM.ModelFundID = 'ML26574101' -- ModelFundID from PRMODELFUND
and GM.EffectiveDate = (select max(GM1.EffectiveDate) from GLOBAL..GMODELDEF GM1
                         where GM1.ModelFundID = GM.ModelFundID)

select GM.EffectiveDate, GM.ModelFundID, GM.GlobFundID, GM.ModelFundPct 
  from GLOBAL..GMODELDEF GM
 inner join RULES..PRMODELFUND PM on PM.ModelFundID = GM.ModelFundID
 inner join RULES..PRFUND PF on PF.FundID = GM.GlobFundID and PF.GenPlanIDSys = PM.GenPlanIDSys
where PM.GenPlanIDSys = '215805' --'265741'
and GM.EffectiveDate = (select max(GM1.EffectiveDate) from GLOBAL..GMODELDEF GM1
                         where GM1.ModelFundID = GM.ModelFundID)
order by GM.ModelFundID, GM.GlobFundID

select * from BISYS..PartModelHistory
where IID = 29184753
in (select IID from EE..EE_MASTER where GenPlanIDSys = '215805')

-- Participant Model Enrollment
select PMH.IID,PMH.ModelFundID
  from BISYS..PartModelHistory PMH
 inner join RULES..PRMODELFUND PM on PM.ModelFundID = PMH.ModelFundID
 where PM.GenPlanIDSys = '215805'
   and PMH.Activity in ('ADD','CHANGE')   
   and PMH.EffectiveDate = (select max(B.EffectiveDate)
                              from BISYS..PartModelHistory B
                             where B.IID = PMH.IID) 

select * from BISYS..PartModelHistory
where IID = 29184753

select * from GLOBAL..GMODELDEF
where ModelFundID = 'ML26603705'
and EffectiveDate = '1/17/2022'
              
exec RKPlatformMT..GetFundInfo @GenPlanIDSys = '215805', @IID = 27529367
