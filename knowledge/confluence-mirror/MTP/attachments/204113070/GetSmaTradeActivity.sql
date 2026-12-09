USE BISYS
go
IF OBJECT_ID('dbo.GetSmaTradeActivity') IS NOT NULL
BEGIN
    DROP PROCEDURE dbo.GetSmaTradeActivity
    IF OBJECT_ID('dbo.GetSmaTradeActivity') IS NOT NULL
        PRINT '<<< FAILED DROPPING PROCEDURE dbo.GetSmaTradeActivity >>>'
    ELSE
        PRINT '<<< DROPPED PROCEDURE dbo.GetSmaTradeActivity >>>'
END
go
Create Proc dbo.GetSmaTradeActivity 
( 
    @BrokerID char(10),
    @AsOfDate smalldatetime
) 

As
  Begin

create table #TradeActivity 
(
    PlanID char(10) null,
    IID int null,
    SMANumber char(9) null, 
    AccountTypeID int null,
    CashMovementAction int null,
    FundID char(10) null,
    FundCode char(2) null,
    XfrToFundID char(10) null,
    ProcessNum int null,
    TradeDate smalldatetime null,
    ActivityType int null,
    TradeType int null,
    TranCode int null,
    RkType int null,
    Amount money null,
    Units money null
)

select GlobFundID
  into #SdbFunds
  from GLOBAL..GFUND
 where BrokerID = @BrokerID
   and GlobFundClass = 10
   
select distinct XPF.GenPlanIDSys, TP.ProcessNum, TGRP.ActType, TGRP.TradeType, TGRP.TSetNum, TGRP.GlobFundID, TGRP.FundCode, XfrToFundID = TGRP.GlobalLinkFund, 
       XfrToFundCode = TGRP.LinkFundCode, TradeDate = convert(smalldatetime,convert(char(10), XPP.GatherDateTime, 101)), TGRP.Cash, TGRP.Units, TM.TranCode
  into #Trgroup
  from TRADE..TRGROUP TGRP
 inner join TRADE..PROCESS TP on TP.ProcessNum = TGRP.ProcessNum and TP.GenPlanIDSys = TGRP.GenPlanIDSys
 inner join TRADE..XMIT_PARTNER_PROCESS XPP on XPP.ProcessNum = TGRP.ProcessNum 
 inner join TRADE..XMIT_PLAN_FUND_PARTNER XPF on XPF.GenPlanIDSys = TGRP.GenPlanIDSys and XPF.GlobFundID = TGRP.GlobFundID
 inner join BISYS..TrdMap TM on TM.ActType = TGRP.ActType
 where convert(smalldatetime,convert(char(10), XPP.GatherDateTime, 101)) = @AsOfDate 
   and TGRP.TradeStatus = 0
   and XPF.SuppressXmitInd = 0
   and (TGRP.XfrFromFund = '--' or TGRP.XfrFromFund is null)
   and XPF.PartnerName = XPP.PartnerName
   and XPP.Stage  in ('S', 'G')
   and TGRP.TradeType = TM.TradeType
   and exists (select 1 from #SdbFunds SF where (SF.GlobFundID = TGRP.GlobFundID or SF.GlobFundID = TGRP.GlobalLinkFund))

-- 1. Get trade activity for Contributions and Loan Repayments
insert #TradeActivity (PlanID, IID, SMANumber, AccountTypeID, CashMovementAction, FundID, FundCode, XfrToFundID, ProcessNum, TradeDate, ActivityType, TradeType, TranCode, RkType, Amount)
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
   and exists (select 1 from #SdbFunds SF where SF.GlobFundID = T.GlobFundID)
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType

-- 2. Get trade activity for transfers from SDB fund
insert #TradeActivity (PlanID, IID, SMANumber, AccountTypeID, CashMovementAction, FundID, FundCode, XfrToFundID, ProcessNum, TradeDate, ActivityType, TradeType, TranCode, RkType, Amount)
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
   and exists (select 1 from #SdbFunds SF where SF.GlobFundID = T.GlobFundID)
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType 

-- 3. Get trade activity for transfers to SDB fund TradeType = 3 (Cash)
insert #TradeActivity (PlanID, IID, SMANumber, AccountTypeID, CashMovementAction, FundID, FundCode, XfrToFundID, ProcessNum, TradeDate, ActivityType, TradeType, TranCode, RkType, Amount)
select T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, 1, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, 
        Amount = sum(TX.Amount)
  from TRADE..TRTXN TX
 inner join #Trgroup T on T.TSetNum = TX.TSetNum
 inner join PLANS..SMAINFO SMA on SMA.IID = TX.IID
 inner join BISYS..SDBFundAccountMapping AM on AM.AccountTypeID = SMA.AccountTypeID
 where T.XfrToFundCode = TX.LinkFundCode
   and T.ActType = 2
   and SMA.SMAStatusInd = 1
   and T.TradeType = 3
   and T.XfrToFundID = AM.FundID
   and exists (select 1 from #SdbFunds SF where SF.GlobFundID = T.XfrToFundID)
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType

-- 4. Get trade activity for transfers to SDB fund TradeType = 1 (Units)
insert #TradeActivity (PlanID, IID, SMANumber, AccountTypeID, CashMovementAction, FundID, FundCode, XfrToFundID, ProcessNum, TradeDate, ActivityType, TradeType, TranCode, RkType, Amount, Units)
select T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, 1, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, 0.00, T.Units
  from TRADE..TRTXN TX
 inner join #Trgroup T on T.TSetNum = TX.TSetNum
 inner join PLANS..SMAINFO SMA on SMA.IID = TX.IID
 inner join BISYS..SDBFundAccountMapping AM on AM.AccountTypeID = SMA.AccountTypeID
 where T.XfrToFundCode = TX.LinkFundCode
   and T.ActType = 2
   and SMA.SMAStatusInd = 1
   and T.TradeType = 1
   and T.XfrToFundID = AM.FundID
   and exists (select 1 from #SdbFunds SF where SF.GlobFundID = T.XfrToFundID)
 group by T.GenPlanIDSys, TX.IID, SMA.SMANumber, SMA.AccountTypeID, T.GlobFundID, TX.FundCode, T.XfrToFundID, T.ProcessNum, T.TradeDate, T.ActType, T.TradeType, T.TranCode, TX.RkType, T.Units

-- Calculate amounts using fund prices for @AsOfDate
update #TradeActivity 
   set Amount = round((T.Units * GP.GlobFundPrice), 2)
  from #TradeActivity T
 inner join TRADE..GPRICE GP on GP.GlobFundID = T.FundID 
 where T.ActivityType = 2
   and T.TradeType = 1
    and GP.GlobFundDate = @AsOfDate and T.Units is not null

select GroupName = PG.GroupLongName, ClientNumber = T.PlanID, PlanId = PB.BrokerPlanID, E.SSN, T.IID, ParticipantName = rtrim(E.LastName) + ', ' + rtrim(E.FirstName), 
       AccountNumber = T.SMANumber, T.CashMovementAction, FundId = T.FundID, T.FundCode, XfrToFundId = T.XfrToFundID, T.ProcessNum, T.TradeDate, 
       T.ActivityType, T.TradeType, TransactionCode = T.TranCode, CashAmount = T.Amount
  from #TradeActivity T
 inner join EE..EE_MASTER E on E.IID = T.IID  
 inner join RULES..PRBROKERAGE PB on PB.GenPlanIDSys = T.PlanID
 inner join RULES..PRGEN G on G.GenPlanIDSys = T.PlanID 
 inner join GLOBAL..PLANGROUP PG on PG.GroupID = G.GroupID
 order by PG.GroupLongName, T.PlanID, E.SSN


End
go
EXEC sp_procxmode 'dbo.GetSmaTradeActivity', 'unchained'
go
IF OBJECT_ID('dbo.GetSmaTradeActivity') IS NOT NULL
    PRINT '<<< CREATED PROCEDURE dbo.GetSmaTradeActivity >>>'
ELSE
    PRINT '<<< FAILED CREATING PROCEDURE dbo.GetSmaTradeActivity >>>'
go
GRANT EXECUTE ON dbo.GetSmaTradeActivity TO Wystar
go
