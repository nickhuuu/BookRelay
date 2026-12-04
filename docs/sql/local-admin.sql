INSERT OR IGNORE INTO AspNetUserRoles (UserId, RoleId)
SELECT AspNetUsers.Id, AspNetRoles.Id
FROM AspNetUsers
CROSS JOIN AspNetRoles
WHERE AspNetUsers.NormalizedUserName = 'LOCALADMIN'
  AND AspNetRoles.NormalizedName IN ('ADMIN', 'MODERATOR');
