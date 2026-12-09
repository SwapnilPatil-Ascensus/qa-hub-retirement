-- DOTNET FTP Job - FTP Direct Ameritrade ACTIVITY File To Frontier 

/*
  $Log: $
-- 
--    Rev 1.0   08/08/2012 10:00   smccoy
-- Initial revision.
*/
USE BMCBatch
go

declare @JobID           int,               -- Unique ID for every job (AUTO)
        @SchTime         smallint,          -- Schedule Time to execute this job
        @JobLabel        varchar(30),       -- Job will be created in Control-M using this job name
        @NodeID          varchar(50),       -- Where to run the jobs (PCO1 for vb5, Ux$ for Unix, DOTNET for DotNet)
        @AppGroup        varchar(50),       -- Parent Container for Jobs (Trade Partner, DOTNET, etc.)
        @SubGroup        varchar(64),       -- Child Container for Jobs, defaults to MMDD
        @Priority        tinyint,           -- Job's priority compared to all jobs running at same time
        @RunSheetTitle   varchar(255),      -- Runsheet Name/Title
        @RunSheetFile    varchar(255),      -- Runsheet File Name
        @ConfirmJobInd   bit,               -- Force End User to Confirm Job's Execution
        @UnixJobInd      bit,               -- Unix Job
        @DeferJobInd     bit,               -- Deferred Job, Calls BAS to generate additional new jobs
        @HoldJobInd      bit,               -- do not process this job (all sched. times are on hold)
        @HoldTimeInd     bit,               -- do not process this job's Schedule Time (only this time is on hold)

        -- ProcParm, for Windows Executables - EXE and/or Stored Proc Execution, may reuse existing, use same AppName
        @ProcID          smallint,          -- Unique ID for each App (AUTO)
        @AppName         varchar(50),       -- Unique Name of App
        @ProcName        varchar(255),      -- Stored Procedure to execute
        @ExeCommand      varchar(255),      -- Windows Executable Name, Full Path and File Name
        @ReplaceParams   varchar(255),      -- Windows Executable Parameters to Append and/or Replace with Stored Proc data
        @UseParamNameInd bit,               -- Use NAME=VALUE syntax for exe parameters

        -- Calendar, only one
        @CalID           smallint,          -- Unique ID for each Calendar (AUTO)
        @CalName         varchar(10),       -- Name of Calendar to use (probably already exists, if not, notify PCO mananger)
        @CalDescr        varchar(60),       -- Description of Calendar, for New Calendars only
        
        -- In/Out Conditions and Resources, repeat (Copy/Paste) for each set
        @CondID1         smallint,          -- Unique ID for each In or Out Condition (AUTO)
        @CondName1       varchar(30),       -- Unique Condition Name to generate job dependancies (i.e. MATRIX_PLUS_OK)
        @CondType1       char(2),           -- I = In Condition, O = Out Condition
        @CondName2       varchar(30),       -- Unique Condition Name to generate job dependancies (i.e. MATRIX_PLUS_OK)
        @CondType2       char(2),           -- I = In Condition, O = Out Condition
        
        -- Resources (Quantitative), repeat (Copy/Paste) for each set
        @RscID1          smallint,          -- Unique ID for each Resource (AUTO)
        @RscName1        varchar(20),       -- Additional Resource to apply to job (defaults automatically apply to jobs)
        @RscCount1       smallint,          -- Number of Resources needed for job to execute (usually 1)

        -- Job Email, repeat (Copy/Paste) for each type of email, OK (0) vs Failure (not Zero, usually 255)
        @EmailJobID1      smallint,         -- Unique ID for each EmailJob record (AUTO)
        @EmailBatchID1    smallint,         -- Unique ID for each EmailBatch, Batch of Email Address to send to (AUTO)
        @JobID1           int,              -- Links to Job (AUTO)
        @BatchDesc1       varchar(80),      -- Name of Email Batch to Send email to
        @JobRtnCode       smallint,
        @SysoutTxt        varchar(80), 
        @SchedGroupInd    bit,              -- only use email with Schedule Group of Jobs
        @EmailSubjectTxt  varchar(255),     -- Email Subject Test
        @EmailBodyTxt     varchar(255),     -- Email Body Text

        -- Email Addresses, repeat (Copy/Paste) for each new Email Address, may reuse existing ones, use same BatchDesc
        @EmailID1         smallint,         -- Unique ID for each Email Address (AUTO)
        @EmailAddress1    varchar(96),      -- Email Addresss (can be individual or Group Mailbox, internal or external)
        @CCInd1           bit,              -- 0 = To, 1 = CC

        -- Email Batch Link, repeat for each Batch link to Address
        --@EmailBatchID1    smallint,       
        --@EmailID1         smallint,       

        -- -- additional Address for same Batch
        -- @EmailBatchID1    smallint,       
        -- @EmailID1a        smallint,       

        -- -- BASProcess table (Dynamic Job Data, Attribs or Whole Nodes)
        -- @ProcessID       smallint,
        -- @ProcessValue    varchar(200), 

        -- Custom Job Attributes, repeat for each additional attrib needed, can string multiple together into one
        @AttribID         smallint,          -- Unique ID for each Attribute (AUTO)
        @AttribSeqNo      smallint,          -- Unique ID for each row in set of Attributes (AUTO)
        @AttribCode1      char(1),
        @AttribTypeCode1  char(1),
        @AttribName1      varchar(50),
        @AttribValueTxt1  varchar(1500),

        -- Update info
        @UpdtUserID      varchar(12),
        @UpdtDateTime    smalldatetime,
        
        --Version
        @ControlmVersion  char(4),
        @Environment varchar(3)

/************************************************************/
-- DEVELOPER FILLS IN THE VALUES BELOW
SELECT @SchTime = 1700, 
       @JobLabel = 'FTP_CashieringFile',
       @NodeID = 'DOTNET',       -- 'DOTNET' for DotNet or 'PCO1' for VB5 or '$Ux' for Unix
       @Priority = 1,
       @AppGroup = 'SDB_TRADING',
       @SubGroup = 'SchwabPCRA', 
       @RunSheetTitle = 'FTP Send Schwab Cashiering File',
       @RunSheetFile = 'FTP Send Schwab Cashiering File.doc',
       @ConfirmJobInd = 1, -- @ConfirmJobInd = 1 if you do need a manual intervention in your job or @ConfirmJobInd = 0 if you don't
       @UnixJobInd = 0, 
       @DeferJobInd = 0, 
       @HoldJobInd = 0, 
       @HoldTimeInd = 0,
       @ControlmVersion = '9.0',
       
        -- ProcParm columns
       @ProcName = NULL,        -- if using a stored procedure, put full name here (i.e. BMCBatch..WygroupBatchData)
       @AppName = 'FTP_CashieringFile', 
       @ExeCommand = 'E:\Applications\BRS.Batch.FTP\BRS.Batch.FTP.exe',
       @UseParamNameInd = 0,
       @ReplaceParams = 'FTP_CashieringFile, Y, 0',
           -- FTP Command Line Params are as follows:
           --    BatchName - matches BatchName used in FTPFiles table
           --    DeleteAfterSend - Y = Yes, any other value = No
           --    DoNotArchiveFiles - 1 = Yes do not archive, any other value = No, archive files if specified otherplaces

       -- In/Out Conditions and Resources
       @CondName1 = 'CashieringFile_OK', 
       @CondType1 = 'I',
       @CondName2 = NULL, 
       @CondType2 = NULL,
       
       @RscName1 = NULL,
       @RscCount1 = 1
  
-- You must populate BISYS..FTPSites and FTPFiles tables here for FTP jobs
DECLARE @SiteID int, @BatchName varchar(30), @FolderSelect varchar(50)
    
    
-- Change environment settings
if (@@servername = 'bps_pro')
    begin
        SELECT @Environment = 'PRO'
        SELECT @FolderSelect = '/Inbound/Custody/'
        SELECT @CalName = 'MonFri', @CalDescr = 'Monday to Friday'
    end
else if @@servername = 'bps_test'
    begin
        SELECT @Environment = 'QA'
        SELECT @FolderSelect = '/Inbound/Custody/'
        SELECT @CalName = 'EveryDay', @CalDescr = 'Everyday Including Holidays (365)'
        SELECT @ConfirmJobInd = 1
    end
else
    begin
        SELECT @Environment = 'DEV'
        SELECT @FolderSelect = '/users/twschwab/Inbound/Custody/'
        SELECT @CalName = 'EveryDay', @CalDescr = 'Everyday Including Holidays (365)'
        SELECT @ConfirmJobInd = 1
    end
/************************************************************/
  
   
-- TODO: Get SiteName for existing FTP from Operations Support         
SELECT @SiteID = SiteID FROM BISYS..FTPSites
WHERE SiteName = 'SchwabSFTP'  


delete BISYS..FTPFiles WHERE BatchName = 'FTP_CashieringFile' 

-- TODO: Specify which file pattern we are looking for, where the file lives, and where the file should be placed
    INSERT INTO BISYS..FTPFiles
    (BatchName, BatchDesc, SiteID, FTPCmdTxt, SrcFileTxt, DestFileTxt, AscOrBinCode, ArchivePath)
    VALUES ('FTP_CashieringFile','FTP Cashiering File to Schwab',@SiteID, 'MPUT', '\\nt1.rsd.crumprsd.com\bisys\Trading Group\SelfDirectedBrokerage\' + @Environment + '\SchwabPCRA\CashieringFile\TI??????.???', @FolderSelect, 'A', '\\nt1\bisys\Computer_Ops_Logs\Transmissions\#ENVIRONMENT#\#DATE_(yyyyMMdd)#\')

/************************************************************/
/************************************************************/

SELECT @UpdtUserID = suser_name(), @UpdtDateTime = getdate()

-- delete old job, must match all columns in where clause, 
-- customize as needed but be careful no to delete an existing job with same JobLabel.
-- 
SELECT @JobID = MAX(JobID)
FROM BMCBatch..BASJobs
WHERE JobLabel = @JobLabel
 AND NodeID = @NodeID
 AND AppGroup = @AppGroup

IF @JobID IS NOT NULL
    EXEC BMCBatch..JobDelete @JobID

-- reset unique ids
EXEC JobKeyReset

-- retrieve unique IDs for various tables
EXEC JobKeyNextID "JobID", @JobID output 
   
-- ProcParm Data
IF NOT @AppName IS NULL
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM BASProcParm WHERE AppName = @AppName)
            BEGIN
                EXEC JobKeyNextID "ProcID", @ProcID output 

                INSERT INTO BASProcParm
                (ProcID, ProcName, AppName, ExeCommand, UseParamNameInd, ReplaceParams, UpdtUserID, UpdtDateTime)
                VALUES (@ProcID, @ProcName, @AppName,@ExeCommand,@UseParamNameInd,@ReplaceParams,@UpdtUserID,@UpdtDateTime)
            END
        ELSE
            SELECT @ProcID = ProcID FROM BASProcParm WHERE AppName = @AppName
    END

-- Job's Main Data
INSERT INTO BASJobs
(JobID, ProcID, JobName, JobLabel, NodeID, Priority, AppGroup, RunShtName, RunShtFile, ConfirmJobInd, UnixJobInd, DeferJobInd, HoldJobInd, UpdtUserID, UpdtDateTime, ControlmVersion)
VALUES (@JobID,@ProcID,@SubGroup,@JobLabel,@NodeID,@Priority, @AppGroup, @RunSheetTitle, @RunSheetFile, @ConfirmJobInd, @UnixJobInd, @DeferJobInd, @HoldJobInd, @UpdtUserID, @UpdtDateTime, @ControlmVersion)

-- insert Sched. Time data, if same job, different time, just repeat tables that have SchTime column
INSERT INTO BASJobTime
(JobID, SchTime, HoldTimeInd, UpdtUserID, UpdtDateTime)
VALUES (@JobID, @SchTime, @HoldTimeInd, @UpdtUserID, @UpdtDateTime)

-- Calendar - only one permitted
IF NOT @CalName IS NULL
    BEGIN
        -- add Calendar if not exists, otherwise get the CalID
        IF NOT EXISTS (SELECT 1 FROM BASCalendar WHERE CalName = @CalName)
            BEGIN
                EXEC JobKeyNextID "CalID", @CalID output 
                --select @CalID = max(CalID) + 1 from BMCBatch..BASCalendar

                INSERT INTO BASCalendar
                (CalID, CalName, CalDescr, UpdtUserID, UpdtDateTime)
                VALUES (@CalID, @CalName, @CalDescr, @UpdtUserID, @UpdtDateTime)
            END
        ELSE
            SELECT @CalID = CalID FROM BASCalendar WHERE CalName = @CalName

        INSERT INTO BASJobCalendar
        (JobID, CalID, SchTime, UpdtUserID, UpdtDateTime)
        VALUES (@JobID, @CalID, @SchTime, @UpdtUserID, @UpdtDateTime)

    END

-- add Condition if not exists, otherwise get the CondID
IF NOT @CondName1 IS NULL
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM BASCondition WHERE CondName = @CondName1)
            BEGIN
                EXEC JobKeyNextID "CondID", @CondID1 output 

                INSERT INTO BASCondition
                (CondID, CondName, UpdtUserID, UpdtDateTime)
                VALUES (@CondID1, @CondName1, @UpdtUserID, @UpdtDateTime)
            END
        ELSE
            SELECT @CondID1 = CondID FROM BASCondition WHERE CondName = @CondName1

        INSERT INTO BASJobCondType
        (JobID, SchTime, CondID, CondTypeID, UpdtUserID, UpdtDateTime)
        VALUES (@JobID, @SchTime, @CondID1, @CondType1, @UpdtUserID, @UpdtDateTime)

    END

IF NOT @CondName2 IS NULL
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM BASCondition WHERE CondName = @CondName2)
            BEGIN
                EXEC JobKeyNextID "CondID", @CondID1 output 

                INSERT INTO BASCondition
                (CondID, CondName, UpdtUserID, UpdtDateTime)
                VALUES (@CondID1, @CondName2, @UpdtUserID, @UpdtDateTime)
            END
        ELSE
            SELECT @CondID1 = CondID FROM BASCondition WHERE CondName = @CondName2

        INSERT INTO BASJobCondType
        (JobID, SchTime, CondID, CondTypeID, UpdtUserID, UpdtDateTime)
        VALUES (@JobID, @SchTime, @CondID1, @CondType2, @UpdtUserID, @UpdtDateTime)

    END


-- Resources, repeat SQL below (Copy, Paste) for each additional Resource needed.
IF NOT @RscName1 IS NULL
    BEGIN
        -- add Resource if not exists, otherwise get the ID
        IF NOT EXISTS (SELECT 1 FROM BASResource WHERE RscName = @RscName1)
            BEGIN
                EXEC JobKeyNextID "RscID", @RscID1 output 

                INSERT INTO BASResource 
                (RscID, RscName, RscCount, UpdtUserID, UpdtDateTime)
                VALUES (@RscID1, @RscName1, @RscCount1, @UpdtUserID, @UpdtDateTime)
            END
        ELSE
            SELECT @RscID1 = RscID FROM BASResource WHERE RscName = @RscName1

        INSERT INTO BASJobResource
        (JobID, RscID, UpdtUserID, UpdtDateTime)
        VALUES (@JobID, @RscID1, @UpdtUserID, @UpdtDateTime)

    END

/***********************************/
/******  Email Setup  **************/
/***********************************/

-- Email Batch, repeat SQL below (Copy, Paste) for each additional 
IF NOT @BatchDesc1 IS NULL
    BEGIN
        -- add if not exists, otherwise get the ID
        IF NOT EXISTS (SELECT 1 FROM BASEmailBatch WHERE BatchDesc = @BatchDesc1)
            BEGIN
                EXEC JobKeyNextID "EmailBatchID", @EmailBatchID1 output 

                INSERT INTO BASEmailBatch 
                (EmailBatchID, BatchDesc, UpdtUserID, UpdtDateTime)
                VALUES (@EmailBatchID1, @BatchDesc1, @UpdtUserID, @UpdtDateTime)
            END
        ELSE
            SELECT @EmailBatchID1 = EmailBatchID FROM BASEmailBatch WHERE BatchDesc = @BatchDesc1
    END

-- Email Address, repeat SQL below (Copy, Paste) for each additional 
IF NOT @EmailAddress1 IS NULL
    BEGIN
        -- add Resource if not exists, otherwise get the ID
        IF NOT EXISTS (SELECT 1 FROM BASEmail WHERE EmailAddress = @EmailAddress1)
            BEGIN
                EXEC JobKeyNextID "EmailID", @EmailID1 output 

                INSERT INTO BASEmail 
                (EmailID, EmailAddress, UpdtUserID, UpdtDateTime)
                VALUES (@EmailID1, @EmailAddress1, @UpdtUserID, @UpdtDateTime)
            END
        ELSE
            SELECT @EmailID1 = EmailID FROM BASEmail WHERE EmailAddress = @EmailAddress1

        -- check if email address already in batch
        IF NOT EXISTS (SELECT 1 FROM BASEmailLink WHERE EmailBatchID = @EmailBatchID1 AND EmailID = @EmailID1)
            INSERT INTO BASEmailLink 
            (EmailBatchID, EmailID, UpdtUserID, UpdtDateTime)
            VALUES (@EmailBatchID1, @EmailID1, @UpdtUserID, @UpdtDateTime)
    END

-- Job Email, repeat SQL below (Copy, Paste) for each additional Email to Send
IF NOT @EmailBatchID1 IS NULL AND @EmailBatchID1 != 0 AND NOT @EmailID1 IS NULL AND @EmailID1 != 0
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM BASEmailLink
                       WHERE  EmailBatchID = @EmailBatchID1
                         AND  EmailID = @EmailID1
                         AND  CCInd = ISNULL(@CCInd1, 0))
            -- add if not exists, otherwise get the ID
            INSERT INTO BASEmailLink
            (EmailBatchID, EmailID, CCInd, UpdtUserID, UpdtDateTime)
            VALUES (@EmailBatchID1, @EmailID1, @CCInd1, @UpdtUserID, @UpdtDateTime)
    END

/********************************************/
/******  BAS Attributes Setup  **************/
/********************************************/

-- BAS Attributes, repeat SQL below (Copy, Paste) for each additional 
IF NOT @AttribName1 IS NULL
    BEGIN
        -- always add
        EXEC JobKeyNextID "AttribID", @AttribID output 

        SELECT @AttribSeqNo = @AttribSeqNo + 1

        INSERT INTO BASAttribute
        (AttribID, JobID, SchTime, AttribSeqNo, AttribCode, AttribTypeCode, AttribName, AttribValueTxt, UpdtUserID, UpdtDateTime)
        VALUES (@AttribID, @JobID, @SchTime, @AttribSeqNo, @AttribCode1, @AttribTypeCode1, @AttribName1, @AttribValueTxt1, @UpdtUserID, @UpdtDateTime)
    END

