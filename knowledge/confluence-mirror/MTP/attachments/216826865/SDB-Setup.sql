-- 1. Global set up 
select * from  BISYS..BrokerageAccount 
where BrokerID = 'DIRSCHWAB' --'SchwabPCRA'

select * from BISYS..SelfDirectBrokerage
--where BrokerID = 'DIRSCHWAB' 

select * from GLOBAL..BROKERAGE
where BrokerID = 'DIRSCHWAB' 

-- GroupID definition
-- GroupType: 
-- 0 - regular GroupID, used to assign to plans in RULES..PRGEN
-- 2 - BOB GroupID, used for Loans, Models, SDB
select * from GLOBAL..GROUPS 
where GroupType = 0

select GroupID,GenPlanIDSys,GenPlanName,GenClientName,GenClientPlanStatus from RULES..PRGEN 
where GenPlanIDSys = '224785' 

select * from GLOBAL..GROUPS 
where GroupID = 'VANADVPLAT'

select * from GLOBAL..PLANGROUP
where GroupID = 'VANADVPLAT'

select * from GLOBAL..GROUPS 
where GroupType = 2 order by GroupID

select * from GLOBAL..GROUPS 
where GroupID = 'DirSchwabBOB'

-- Assign BrokerID to BOB GroupID
select * from GLOBAL..BOB_BROKERAGE
where BrokerID = 'DIRSCHWAB' 

-- Defines BOB
select * from GLOBAL..BOBDEF
where GroupID = 'DirSchwabBOB' 

-- 
select * from BISYS..ProductName
where FundType = 'S' and BrokerID = 'DIRSCHWAB'

select * from BISYS..ProductName
where FundType = 'S' and BrokerID = 'SchwabPCRA'

select BrokerID,GlobFundID,GlobFundLongName,GlobFundCUSIP,GlobFundClass,GlobFundShortName 
from GLOBAL..GFUND 
where BrokerID --= 'DIRSCHWAB' 
in ('DIRSCHWAB','SchwabPCRA','SwbMatPCRA')

select * from Profiles..FundClass
where GroupID = 'VANADVPLAT'

select * from BISYS..SDBFundAccountMapping
where BrokerID = 'DIRSCHWAB' --'SchwabPCRA'

-- Plan set up
select * from RULES..PRBROKERAGE
where BrokerID = 'DIRSCHWAB' --'SchwabPCRA' --'SwbMatPCRA'

select * from RULES..PRBROKERAGE -- DIRAMERTRD, BrokerPlanID = 746BRK
where GenPlanIDSys = '224785'

-- Change BrokerID and BrokerPlanID
update RULES..PRBROKERAGE set BrokerID = 'DIRSCHWAB' ,BrokerPlanID = '4785' -- provided by Schwab
where GenPlanIDSys = '224785'

-- Change BOB from TD Ameritrade to Direct to Schwab PCRA BOB
select * from RULES..PRGROUP
where GenPlanIDSys = '224785'

update RULES..PRGROUP set GroupID = 'DirSchwabBOB'
where GenPlanIDSys = '224785' and  GroupID = 'DirAmerBOB'

-- Set number of allowed SMA accounts. 
-- This number must be equal to number of SDB fund sets in RULES..PRFUND
select * from Reporting..ClientRptOptions 
where GenPlanIDSys = '224785' 

update Reporting..ClientRptOptions set NumOfSMAAccounts = 1
where GenPlanIDSys = '224785'

-- Set up funds
select GenPlanIDSys,FundID,FundCode,FundLongName,FundStatus,FundShortName from RULES..PRFUND
where GenPlanIDSys = '224785'
and (FundID like '%SDB%' or FundID like '%PCRA%')

-- Add Direct to Schwab PCRA funds
select * into #Funds from RULES..PRFUND
where GenPlanIDSys = '224785' 
and FundID like '%SDB%' 

update #Funds set FundID = 'PCRA', FundLongName = 'Schwab Self-Direct Cash Fund S',FundShortName = 'PCRA',FundCode = '20' -- assign next available fund code
where FundID = 'SDBAA' 
update #Funds set FundID = 'PCRAINV', FundLongName = 'Schwab Self-Direct Invest Fund S',FundShortName = 'PCRA2',FundCode = '21'
where FundID = 'SDBAINV' 

insert RULES..PRFUND
select * from #Funds

-- Close TD Ameritrade funds
update RULES..PRFUND set FundStatus = 2
where GenPlanIDSys = '224785' 
and FundID in ('SDBAA','SDBAINV') 

-- Set SMAInd for 
select * from BISYS..PlanFund 
where GenPlanIDSys = '224785' and SMAInd = 1

insert BISYS..PlanFund (GenPlanIDSys, FundID, FundCode, CoStkInd, SMAInd, InvFund, FundAccountNum)
values ('224785', 'PCRA', '20', 0, 1, 'PCRAINV', '111111111')

-- Change FundIDs from TD Ameritrade to Direct to Schwab PCRA funds
select * from TRADE..XMIT_PLAN_FUND_PARTNER
where GenPlanIDSys = '224785' and GlobFundID like '%PCRA%'

update TRADE..XMIT_PLAN_FUND_PARTNER set GlobFundID = 'PCRA', PartnerFundID = 'PCRA'
where GenPlanIDSys = '224785' and GlobFundID = 'SDBAA'
update TRADE..XMIT_PLAN_FUND_PARTNER set GlobFundID = 'PCRAINV', PartnerFundID = 'PCRAINV'
where GenPlanIDSys = '224785' and GlobFundID = 'SDBAINV'
   
select * from PLANS..SMAINFO 
where GenPlanIDSys = '224785' 

-- Close existing  account
-- 21696755, 21696810, 21696811, 21696829
update PLANS..SMAINFO set SMAStatusInd = 0, SMACloseDate = '07/31/2023'
where IID = 21696829 and SMANumber = '746008369'

update BISYS..SMAInfo set SMAStatusInd = 1, SMACloseDate = '07/31/2023'
where IID = 21696829  and SMANumber = '746008369'

-- Open new account
insert PLANS..SMAINFO (BrokerID, GenPlanIDSys, IID, SMAInitXfrInd, SMANumber, SMAOpenDate,SMAStatusInd, AccountTypeID, OriginID, LPOACompletedInd)
values ('DIRSCHWAB', '224785', 21696829, 1, '46008369', '07/31/2023', 1, 1, 3, 1)

insert BISYS..SMAInfo (SMANumber,IID,SMAOpenDate,SMAStatusInd)
values ('46008369',21696829,'07/31/2023',1)




