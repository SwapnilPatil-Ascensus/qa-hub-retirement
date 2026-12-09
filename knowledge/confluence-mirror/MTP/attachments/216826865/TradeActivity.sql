-- Overview of TRGROUP, TRTXN
-- Trade Activity: ActType = 0 - Contributions
select * from TRADE..TRGROUP
where ProcessNum = 374002146 
and GlobFundID = 'SDBAS' 

select * from TRADE..TRTXN
where TSetNum = 122191 and FundCode = '70'

select * from PLANS..FINDTL
where IID = 23385511 and ProcessStepNum = 374002146 and Fund = '70'

--####################################################################################
-- Trade Activity: ActType = 4 - Loan Repayments
select * from TRADE..TRGROUP
where ProcessNum = 374002607
and GlobFundID = 'SDBAS' 

select * from TRADE..TRTXN
where TSetNum in (196948,196950) and FundCode = '70'
order by RkType,MTNumber

select * from PLANS..FINDTL
where IID = 23385511 and ProcessStepNum = 374002607 and Fund = '70'
order by RkType,MT 

--####################################################################################
-- Trade Activity: ActType = 2 - Transfers, Transfer from SDB fund
select * from WHOUSE..TXN
where IID = 29405930 and ProcStepNum = 373417098

select * from TRADE..TRGROUP
where GlobFundID = 'SDBAS' and ActType = 2
and XfrFromFund = '--' 

-- Processed, not posted
select * from TRADE..TRGROUP
where ProcessNum = 373417098 
and GlobFundID = 'SDBAS' 
and (XfrFromFund = '--' or XfrFromFund is null)

select * from TRADE..TRTXN
where TSetNum = 909038 and FundCode = '40'

-- Transaction posted
select * from TRADE..TRGROUP
where ProcessNum = 373417098 
and XfrFromFund = '40'

select * from TRADE..TRTXN
where TSetNum = 909038 and XfrFromFund = '40'

select * from PLANS..FINDTL
where IID = 29405930
and ProcessStepNum = 373417098 
order by Fund,MT 

--####################################################################################
-- Trade Activity: ActType = 2 - Transfers, Transfer to SDB fund
select * from WHOUSE..TXN
where IID = 23873977 and TxnType = 330 and ProcStepNum = 373588608

-- Transaction processed, not posted
select * from TRADE..TRGROUP
where ProcessNum  = 373588608 
and GlobalLinkFund = 'SDBAS' 
and (XfrFromFund = '--' or XfrFromFund is null)

select * from TRADE..TRTXN
where TSetNum = 372099 and FundCode = '25'

-- Transaction posted
select * from TRADE..TRGROUP
where ProcessNum  = 373588608 
and (GlobFundID like 'SDB%' or GlobalLinkFund like 'SDB%')
and XfrFromFund = '25'

select * from TRADE..TRTXN
where TSetNum = 372099 and LinkFundCode = '36'

select * from PLANS..FINDTL
where IID = 23873977 and ProcessStepNum = 373588608 --and Fund = '36'
order by Fund,MT 

select * from TRADE..GPRICE
where GlobFundID = 'VWUAX' and GlobFundDate = '03/27/2023'

--####################################################################################
select * from TRADE..XMIT_PARTNER
where (PartnerName like 'VMS%' or PartnerName like 'MS%')

select * from TRADE..XMIT_PLAN_FUND_PARTNER
where GenPlanIDSys = '233897'
and GlobFundID like 'SDB%'

select * from TRADE..XMIT_PARTNER_PROCESS
where ProcessNum in (373417098,374002146,374002607,373588608)

select * from TRADE..TRGROUP
where ProcessNum in (373417098,374002146,374002607,373588608)

update TRADE..XMIT_PARTNER_PROCESS set GatherDateTime = '08/10/2023 2:00 PM',Stage = 'S'
where ProcessNum = 
update TRADE..XMIT_PARTNER_PROCESS set GatherDateTime = '08/10/2023 2:10 PM',Stage = 'S'
where ProcessNum = 
update TRADE..XMIT_PARTNER_PROCESS set GatherDateTime = '08/10/2023 4:14 PM',Stage = 'S'
where ProcessNum = 
update TRADE..XMIT_PARTNER_PROCESS set GatherDateTime = '08/10/2023 4:35 PM',Stage = 'S'
where ProcessNum = 

update TRADE..PROCESS set ProcessDate = '08/10/2023 2:00 PM'
where ProcessNum = 
update TRADE..PROCESS set ProcessDate = '08/10/2023 2:10 PM'
where ProcessNum = 
update TRADE..PROCESS set ProcessDate = '08/10/2023 4:14 PM'
where ProcessNum = 
update TRADE..PROCESS set ProcessDate = '08/10/2023 4:35 PM'
where ProcessNum = 


update TRADE..TRGROUP set TradeDate = '08/10/2023'
where ProcessNum in (373417098,374002146,374002607,373588608)

select * from TRADE..PROCESS
where ProcessNum in (373417098,374002146,374002607,373588608)

select * from TRADE..TRGROUP
where ProcessNum in (373417098,374002146,374002607,373588608)
and (GlobFundID like 'SDB%' or GlobalLinkFund like 'SDB%')
and (XfrFromFund = '--' or XfrFromFund is null)

select * from BISYS..TrdMap 
where TranCode in (15,20,25, 27)

select distinct ActType,TradeType,TranCode from BISYS..TrdMap
where ActType in (0,2,4) and TranCode in (15,20,25,27)
order by TranCode

--####################################################################################

select distinct XPF.GenPlanIDSys, TP.ProcessNum, TGRP.ActType, TGRP.TradeType, TGRP.TSetNum, TGRP.GlobFundID, TGRP.FundCode, XfrToFundID = TGRP.GlobalLinkFund, 
       XfrToFundCode = TGRP.LinkFundCode, TradeDate = convert(smalldatetime,convert(char(10), XPP.GatherDateTime, 101)), TGRP.Cash, TGRP.Units, TM.TranCode
  into #Trgroup
  from TRADE..TRGROUP TGRP
 inner join TRADE..PROCESS TP on TP.ProcessNum = TGRP.ProcessNum and TP.GenPlanIDSys = TGRP.GenPlanIDSys
 inner join TRADE..XMIT_PARTNER_PROCESS XPP on XPP.ProcessNum = TGRP.ProcessNum 
 inner join TRADE..XMIT_PLAN_FUND_PARTNER XPF on XPF.GenPlanIDSys = TGRP.GenPlanIDSys and XPF.GlobFundID = TGRP.GlobFundID
 inner join BISYS..TrdMap TM on TM.ActType = TGRP.ActType
 inner join GLOBAL..GFUND GF on (GF.GlobFundID = TGRP.GlobFundID or GF.GlobFundID = TGRP.GlobalLinkFund) -- XPF.GlobFundID
 where convert(smalldatetime,convert(char(10), XPP.GatherDateTime, 101)) = '03/28/2023' 
   and TGRP.TradeStatus = 0
   and XPF.SuppressXmitInd = 0
   and (TGRP.XfrFromFund = '--' or TGRP.XfrFromFund is null)
   and XPF.PartnerName = XPP.PartnerName
   and XPP.Stage  in ('S', 'G')
   and GF.BrokerID = 'SchwabPCRA'
   and GF.GlobFundClass = 10
   and TGRP.TradeType = TM.TradeType

-- Contributions and Loan Repayments
select T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, 1, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, 
        Amount = sum(TX.Amount)
  from TRADE..TRTXN TX
 inner join #Trgroup T on T.TSetNum = TX.TSetNum
 inner join PLANS..SMAINFO SMA on SMA.IID = TX.IID
 inner join BISYS..SDBFundAccountMapping AM on AM.AccountTypeID = SMA.AccountTypeID
 where T.FundCode = TX.FundCode 
   and T.ActType in (0, 4)
   and SMA.SMAStatusInd = 1
   and T.GlobFundID = AM.FundID
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType

-- Transfers from SDB fund
select T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, 2, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, 
        Amount = sum(TX.Amount)
  from TRADE..TRTXN TX
 inner join #Trgroup T on T.TSetNum = TX.TSetNum
 inner join PLANS..SMAINFO SMA on SMA.IID = TX.IID
 inner join BISYS..SDBFundAccountMapping AM on AM.AccountTypeID = SMA.AccountTypeID
 where T.FundCode = TX.FundCode 
   and T.XfrToFundCode = TX.LinkFundCode 
   and T.ActType = 2
   and SMA.SMAStatusInd = 1
   and T.GlobFundID = AM.FundID
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType 

-- Transfer to SDB fund in Cash
select T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, 1, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, 
        Amount = sum(TX.Amount)
  from TRADE..TRTXN TX
 inner join #Trgroup T on T.TSetNum = TX.TSetNum
 inner join PLANS..SMAINFO SMA on SMA.IID = TX.IID
 inner join BISYS..SDBFundAccountMapping AM on AM.AccountTypeID = SMA.AccountTypeID
 where T.XfrToFundCode = TX.LinkFundCode
   and T.ActType = 2
   and SMA.SMAStatusInd = 1
   and T.Cash != 0
   and T.XfrToFundID = AM.FundID
   and TX.FundCode = T.FundCode
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType

-- Transfer to SDB fund in Units
select T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, 1, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, 0.00, T.Units
  from TRADE..TRTXN TX
 inner join #Trgroup T on T.TSetNum = TX.TSetNum
 inner join PLANS..SMAINFO SMA on SMA.IID = TX.IID
 inner join BISYS..SDBFundAccountMapping AM on AM.AccountTypeID = SMA.AccountTypeID
 where T.XfrToFundCode = TX.LinkFundCode
   and T.ActType = 2
   and SMA.SMAStatusInd = 1
   and T.Units != 0
   and T.XfrToFundID = AM.FundID
   and TX.FundCode = T.FundCode
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, T.Units

-- Amount is calculated as: round((T.Units * GP.GlobFundPrice), 2)
select * from TRADE..GPRICE
where GlobFundID = 'VWUAX'
and GlobFundDate = '3/28/2023'
