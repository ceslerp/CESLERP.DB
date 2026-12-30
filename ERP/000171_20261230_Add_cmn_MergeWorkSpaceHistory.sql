USE [ERP]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.objects
    WHERE object_id = OBJECT_ID(N'[dbo].[cmn_MergeWorkSpaceHistory]')
      AND type IN (N'U')
)
BEGIN
    CREATE TABLE [dbo].[cmn_MergeWorkSpaceHistory](
        [MergeHistoryId] [uniqueidentifier] NOT NULL CONSTRAINT [DF_cmn_MergeWorkSpaceHistory_Id] DEFAULT (newid()),
        [MergeId] [uniqueidentifier] NOT NULL,
        [EmployeeId] [uniqueidentifier] NOT NULL,
        [WorkSpaceId] [uniqueidentifier] NOT NULL,
        [EffectiveDate] [datetime] NOT NULL CONSTRAINT [DF_cmn_MergeWorkSpaceHistory_EffectiveDate] DEFAULT (getdate()),
        [CreatedUserId] [uniqueidentifier] NOT NULL CONSTRAINT [DF_cmn_MergeWorkSpaceHistory_CreatedUserId] DEFAULT ('00000000-0000-0000-0000-000000000000'),
        [IsActive] [bit] NOT NULL CONSTRAINT [DF_cmn_MergeWorkSpaceHistory_IsActive] DEFAULT ((1)),
        CONSTRAINT [PK_cmn_MergeWorkSpaceHistory] PRIMARY KEY CLUSTERED
        (
            [MergeHistoryId] ASC
        ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
    ) ON [PRIMARY]
END
GO
