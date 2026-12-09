-- windows_docker Job

-- CashieringFile - Creates Cashiering file with latest trading data to send to Schwab
-- EXE = E:\Applications\Batch.SelfDirectedBrokerage\Start-Container.ps1
-- Parameters = CreateCashieringFile @DATE_(MM/DD/YYYY) SchwabPCRA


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
        @CondName2       varchar(30),
        @CondType2       char(2),
        
        -- Resources (Quantitative), repeat (Copy/Paste) for each set
        @RscID1          smallint,          -- Unique ID for each Resource (AUTO)
        @RscName1        varchar(20),       -- Additional Resource to apply to job (defaults automatically apply to jobs)
        @RscCount1       smallint,          -- Number of Resources needed for job to execute (usually 1)

        -- Job Email, repeat (Copy/Paste) for each type of email, OK (0) vs Failure (not Zero, usually 255)
        @EmailJobID1      smallint,         -- Unique ID for each EmailJob record (AUTO)
        @EmailBatchID1    smallint,         -- Unique ID for each EmailBatch, Batch of Email Address to send to (AUTO)
        @JobID1           int,              -- Links to Job (AUTO)
        @BatchDesc1       varchar(80),      -- Name of Email Batch to Send email to
        @JobRtnCode1       smallint,         -- 0 = Success, 255 = Failure
        @SysoutTxt1        varchar(80), 
        @SchedGroupInd1    bit,              -- only use email with Schedule Group of Jobs
        @EmailSubjectTxt1  varchar(255),     -- Email Subject Test
        @EmailBodyTxt1     varchar(255),     -- Email Body Text

        -- Email Addresses, repeat (Copy/Paste) for each new Email Address, may reuse existing ones, use same BatchDesc
        @EmailID1         smallint,         -- Unique ID for each Email Address (AUTO)
        @EmailAddress1    varchar(96),      -- Email Addresss (can be individual or Group Mailbox, internal or external)
        @CCInd1           bit,              -- 0 = To, 1 = CC

        -- Custom Job Attributes, repeat for each additional attrib needed, can string multiple together into one
        @AttribID         smallint,          -- Unique ID for each Attribute (AUTO)
        @AttribSeqNo      smallint,          -- Unique ID for each row in set of Attributes (AUTO)
        @AttribCode1      char(1),
        @AttribTypeCode1  char(1),
        @AttribName1      varchar(50),
        @AttribValueTxt1  varchar(1500),

        -- next set of attributes
        @AttribCode2       char(1),
        @AttribTypeCode2   char(1),
        @AttribName2       varchar(50),
        @AttribValueTxt2   varchar(1500),

        -- next set of attributes
        @AttribCode3       char(1),
        @AttribTypeCode3   char(1),
        @AttribName3       varchar(50),
        @AttribValueTxt3   varchar(1500),

        -- Update info
        @UpdtUserID      varchar(12),
        @UpdtDateTime    smalldatetime,
        
        --Version
        @ControlmVersion  char(4)

/************************************************************/
-- DEVELOPER FILLS IN THE  VALUES BELOW
-- setup data extract table data

SELECT @SchTime = 1700,      -- Start time of the job 000 = 12:00 AM and 23 = 11:00 PM
       @JobLabel = 'CashieringFile',
       @NodeID = 'windows_docker',       -- 'DOTNET' for DotNet or 'PCO1' for VB5, '$Ux' for Unix, or 'windows_docker' for Docker
       @Priority = 1,
       @AppGroup = 'SDB_TRADING',
       @SubGroup = 'SchwabPCRA', 
       @RunSheetTitle = 'Schwab Cashiering File',
       @RunSheetFile = 'Schwab Cashiering File.doc',
       @ConfirmJobInd = 1,  -- @ConfirmJobInd = 1 if you do need a manual intervention in your job or @ConfirmJobInd = 0 if you don't
       @UnixJobInd = 0, 
       @DeferJobInd = 0, 
       @HoldJobInd = 0,
       @HoldTimeInd = 0,

        -- ProcParm columns
       @ProcName = NULL,        -- if using a stored procedure, put full name here (i.e. BMCBatch..WygroupBatchData)
       @AppName = 'CashieringFile', 
       @ExeCommand = 'powershell.exe',
       @UseParamNameInd = 0,
       @ReplaceParams = '-Command "E:\Applications\Batch.SelfDirectedBrokerage\Start-Container.ps1 -JobNameSuffix ''CreateCashieringFile'' -JobParameters ''CreateCashieringFile @DATE_(MM/DD/YYYY) SchwabPCRA'' "; exit $LASTEXITCODE',
       @ControlmVersion = '9.0',
       
        -- In/Out Conditions and Resources
       @CondName1 = 'CashieringFile_OK', 
       @CondType1 = 'O',
       @CondName2 = NULL,
       @CondType2 = NULL,
       
       @RscName1 = NULL,
       @RscCount1 = 1,

       -- email data setup
       -- moved to above,      -- Email Addresss (can be individual or Group Mailbox, internal or external)
       @EmailAddress1    = 'whitescrum@ascensus.com',
       @CCInd1           = 0, -- 0 = To, 1 = CC
       @BatchDesc1       = 'Batch.SelfDirectedBrokerage', -- Name of Email Batch to Send email to
       @JobRtnCode1      = 255, -- 0 = Success, 255 = Failure, any # in between is failure as well
       @SysoutTxt1       = '[EROR]', -- looks for this string in the console output (Sysout)
       @SchedGroupInd1   = 0, -- only use email with Schedule Group of Jobs
       @EmailSubjectTxt1 = 'CashieringFile job failed', -- Email Subject Test
       @EmailBodyTxt1    = 'Batch.SelfDirectedBrokerage: CreateCashieringFile process failed unexpectedly'
       
-- Change environment settings
if (@@servername = 'bps_pro')
    begin
        SELECT @CalName = 'MonFri', @CalDescr = 'Monday to Friday'
    end
else 
    begin
        SELECT @CalName = 'EveryDay', @CalDescr = 'Everyday Including Holidays (365)'
        SELECT @ConfirmJobInd = 1
    end
/************************************************************/


select @UpdtUserID = suser_name(), @UpdtDateTime = getdate() 

-- delete old job, must match all columns in where clause, 
-- customize as needed but be careful not to delete an existing job with same JobLabel.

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
    
/***********************************/
/******  Email Setup  **************/
/***********************************/

-- Email Batch, repeat SQL below (Copy, Paste) for each additional 
IF NOT @BatchDesc1 IS NULL
    BEGIN
    -- add if not exists, otherwise get the ID
    IF NOT EXISTS (SELECT 1
    FROM BASEmailBatch
    WHERE BatchDesc = @BatchDesc1)
            BEGIN
        EXEC JobKeyNextID "EmailBatchID", @EmailBatchID1 output

        INSERT INTO BASEmailBatch
            (EmailBatchID, BatchDesc, UpdtUserID, UpdtDateTime)
        VALUES
            (@EmailBatchID1, @BatchDesc1, @UpdtUserID, @UpdtDateTime)
    END
        ELSE
            SELECT @EmailBatchID1 = EmailBatchID
    FROM BASEmailBatch
    WHERE BatchDesc = @BatchDesc1
END

-- Email Address, repeat SQL below (Copy, Paste) for each additional 
IF NOT @EmailAddress1 IS NULL
    BEGIN
    -- add Resource if not exists, otherwise get the ID
    IF NOT EXISTS (SELECT 1
    FROM BASEmail
    WHERE EmailAddress = @EmailAddress1)
            BEGIN
        EXEC JobKeyNextID "EmailID", @EmailID1 output

        INSERT INTO BASEmail
            (EmailID, EmailAddress, UpdtUserID, UpdtDateTime)
        VALUES
            (@EmailID1, @EmailAddress1, @UpdtUserID, @UpdtDateTime)
    END
        ELSE
            SELECT @EmailID1 = EmailID
    FROM BASEmail
    WHERE EmailAddress = @EmailAddress1

    -- check if email address already in batch
    IF NOT EXISTS (SELECT 1
    FROM BASEmailLink
    WHERE EmailBatchID = @EmailBatchID1 AND EmailID = @EmailID1)
            INSERT INTO BASEmailLink
        (EmailBatchID, EmailID, UpdtUserID, UpdtDateTime)
    VALUES
        (@EmailBatchID1, @EmailID1, @UpdtUserID, @UpdtDateTime)
END

-- Job Email, repeat SQL below (Copy, Paste) for each additional Email to Send
IF NOT @EmailBatchID1 IS NULL AND @EmailBatchID1 != 0 AND NOT @EmailID1 IS NULL AND @EmailID1 != 0
    BEGIN
    IF NOT EXISTS (SELECT 1
    FROM BASEmailLink
    WHERE  EmailBatchID = @EmailBatchID1
        AND EmailID = @EmailID1
        AND CCInd = ISNULL(@CCInd1, 0))
            -- add if not exists, otherwise get the ID
            INSERT INTO BASEmailLink
        (EmailBatchID, EmailID, CCInd, UpdtUserID, UpdtDateTime)
    VALUES
        (@EmailBatchID1, @EmailID1, @CCInd1, @UpdtUserID, @UpdtDateTime)

    EXEC JobKeyNextID "EmailJobID", @EmailJobID1 output

    INSERT INTO BASJobEmail
        (EmailJobID, EmailBatchID, JobID, SchTime, JobRtnCode, SysoutTxt, SchedGroupInd, EmailSubjectTxt, EmailBodyTxt)
    VALUES
        (@EmailJobID1, @EmailBatchID1, @JobID, @SchTime, @JobRtnCode1, @SysoutTxt1, @SchedGroupInd1, @EmailSubjectTxt1, @EmailBodyTxt1)
END