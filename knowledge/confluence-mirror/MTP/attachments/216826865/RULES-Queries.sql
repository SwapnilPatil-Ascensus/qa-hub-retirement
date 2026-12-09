-- Master table
select GroupID,GenPlanIDSys,GenPlanName,GenClientName,GenClientPlanStatus,BrokerNum,DealerNum,DedType,GenTeamName,GenBegPlanYrDay,GenBegPlanYrMo,GenEndPlanYrDay,GenEndPlanYrMo,
ModelFundOption,ModelRebalancing,QDROLimitLoanInd,QDROLimitPayoutInd,XfrDollarsInd,XfrPctInd,XfrResultantInd
 from RULES..PRGEN 
where GenPlanIDSys = '232049'

-- Plan is assigned GroupID from this table
select * from GLOBAL..PLANGROUP
order by GroupID

-- When plan is in set up by New Business field ConvInd is set to 1
select GenPlanIDSys,ConvInd from Client..StmtDriver 
where GenPlanIDSys = '425370'

-- Money Type Groups
select * from RULES..PRMTG
where GenPlanIDSys = '205465' -- Single MTG

select * from RULES..PRMTG
where GenPlanIDSys = '217868' -- Restricted MTG

select * from RULES..PRMTG
where GenPlanIDSys = '380048' -- Multiple MTGs

select * from RULES..PRMTG
where GenPlanIDSys = '232049' -- Single MTG, Merrill Lynch

-- Money Types
select * from RULES..PRMT
where GenPlanIDSys = '205465' 

select * from RULES..PRMT
where GenPlanIDSys = '217868' 

select * from RULES..PRMT
where GenPlanIDSys = '380048' 

-- Funds
select GenPlanIDSys,FundID,FundCode,FundLongName,FundStatus,FundLimitPct,ModelOnlyInd,FundManagerID from RULES..PRFUND
where GenPlanIDSys = '380048' and FundStatus < 2

select GenPlanIDSys,FundID,FundCode,FundLongName,FundStatus,FundLimitPct,ModelOnlyInd,FundManagerID from RULES..PRFUND
where GenPlanIDSys = '232049' and FundStatus < 2 -- Merrill Lynch with Single model plus Core Funds models
order by ModelOnlyInd,FundCode

-- Fund Transfer directions, number of records must be equal to number of funds in RULES..PRFUND multiple by number of unrestricted MTGs in RULES..PRMTG
select * from RULES..PRMTGF
where GenPlanIDSys = '232049'

select * from RULES..PRMTGF
where GenPlanIDSys = '380048' 

-- Defines transfer restrictions for FromFund/ToFund
select * from RULES..PRFUNDRESTRICT 
where GenPlanIDSys = '743159'
and FromFundCode = '28'

-- Drawdown options, used for loans and distributions
select * from RULES..PRDWDN
where GenPlanIDSys = '217868'

-- defines order for funds in which money are withdrawn when PPT takes loan or distributions
select * from RULES..PRDWFN
where GenPlanIDSys = '217868'

-- defines order for money types in which money are withdrawn when PPT takes loan or distributions
select * from RULES..PRDWMT
where GenPlanIDSys = '217868'

-- For new plans records must exist in 3 tables below before any records are inserted into EE..EE_MASTER
-- Holds definition of employment status, values used in EE_MASTER.EmplStatus
select * from RULES..PRESTAT
where GenPlanIDSys = '217868'

-- Source for CurStdUnitID field in EE..EE_MASTER
select * from RULES..PRSTDUNIT
where GenPlanIDSys = '217868'

-- Source for CurExtraUnitID field in EE..EE_MASTER
select * from RULES..PRXTRUNIT
where GenPlanIDSys = '217868'

-- Plan definition for PPT status for EE..EE_PLAN.StatusPart
select * from RULES..PRPSTAT 
where GenPlanIDSys = '217868'

-- Global definition for PPT status
select * from GLOBAL..GPSTAT 

-- Defines Rk Types
select * from RULES..PRRKT 
where GenPlanIDSys = '217868'

-- 2 tables below are used to check for activity limits for Investment Elections, Deferrals and Transfers 
select * from RULES..PRWHOUSE  
where GenPlanIDSys = '227458' and TxnType = 0 -- Investment Elections

-- Defines number of allowed transactions within the specified timeframe
-- If PendInd = 1 in PRWHOUSE check number of allowed transactions
select * from RULES..PRACTLIMITS
where GenPlanIDSys = '227458' and ActivityCode = 0 -- Investment Elections

select * from RULES..PRWHOUSE  
where GenPlanIDSys = '222769' and TxnType in (3, 4, 5) -- Resultant, Percent, Dollar Transfers

select * from RULES..PRACTLIMITS
where GenPlanIDSys = '222769' and ActivityCode = 2 -- Transfers

-- Defines rules for loans
select * from RULES..PRLOAN
where GenPlanIDSys = '217868' 
