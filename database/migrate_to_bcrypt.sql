USE DataPirates;
GO

-- 1. Add the PasswordResets table used by "Forgot Password".
IF OBJECT_ID('dbo.PasswordResets', 'U') IS NULL
BEGIN
    CREATE TABLE PasswordResets (
        ResetID INT IDENTITY(1,1) PRIMARY KEY,
        UserID INT NOT NULL,
        Token NVARCHAR(255) NOT NULL UNIQUE,
        ExpiresAt DATETIME NOT NULL,
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
        CONSTRAINT FK_PasswordResets_SiteUsers FOREIGN KEY (UserID) REFERENCES SiteUsers(UserID) ON DELETE CASCADE
    );
END
GO


