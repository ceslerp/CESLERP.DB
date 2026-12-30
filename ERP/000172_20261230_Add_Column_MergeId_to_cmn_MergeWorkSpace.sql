IF NOT EXISTS (
    SELECT 1
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = 'cmn_MergeWorkSpace'
      AND COLUMN_NAME = 'MergeId'
)
BEGIN
    ALTER TABLE [dbo].[cmn_MergeWorkSpace]
    ADD [MergeId] [uniqueidentifier] NOT NULL
        CONSTRAINT [DF_cmn_MergeWorkSpace_MergeId] DEFAULT (newid())
        WITH VALUES;
END
