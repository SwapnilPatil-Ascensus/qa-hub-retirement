
-- CreateACHFile
exec BISYS..ACHGetContacts @Trust = 'Frontier'

exec BISYS..ACHCheckForMoney @PkgNo = 53096130

-- if ACHCheckForMoney returns PkgID call ACHMarkHold  
exec BISYS..ACHMarkHold @PkgID = 22851961

exec BISYS..ACHGetMessage @MsgCode = 115 -- Frontier
--Call WebCSU..ACHCSUAutomation to write comments

exec BISYS..ACHGetHighestPkg @PkgNo = 53278861

exec BISYS..ACHGetTrustInfo @PkgNo = 53278861

exec BISYS..ACHGetSiteInfo @PkgNo = 53278861

exec BISYS..ACHGetFinancial @PkgID = 22908872

exec BISYS..ACHConUpdateDone @ContactID = 44315990 -- ProcessTrack..DBDContact, set DeleteInd to 1

exec BISYS..ACHProcessDone @ContactID = 44315990 -- ProcessTrack..DBDContact, set DoneInd to 1

exec BISYS..ACHCheckHoldForMoney @Trust = 'Frontier'
-- If ACHCheckHoldForMoney returns info, create missing site message, insert record into BISYS..MailBarrel 

-- ProcessFrontierFO
exec BISYS..ACHGetUnDoneTrust

exec BISYS..ACHGetHighestPkg @PkgNo = 53284118

exec BISYS..ACHGetTrustInfo2 @GroupID = 'LEGACYRIA'

exec BISYS..ACHGetFinancial2 @PkgID = 22904235

exec BISYS..ACHGetFinancial @PkgID = 22904235

exec BISYS..ACHGetMoneyType @GenPlanIDSys = '257554', @MTNumber = 3

exec BISYS..ACHTrustDone @PkgID = 22904235 -- ProcessTrack..DBDPackage, set DoneInd to 1

exec BISYS..ACHPacDoneUpdate @PkgID = 22904235 -- ProcessTrack..DBDPackage, set InformTrustInd to 0

