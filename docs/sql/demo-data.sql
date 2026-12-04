BEGIN;

INSERT OR IGNORE INTO AspNetRoles (Id, Name, NormalizedName)
VALUES ('local-user', 'User', 'USER'),
       ('local-moderator', 'Moderator', 'MODERATOR'),
       ('local-admin', 'Admin', 'ADMIN');

INSERT INTO Settings (BorrowLimit, BorrowDurationDays)
SELECT 20, 30
WHERE NOT EXISTS (SELECT 1 FROM Settings);

WITH DemoBooks (Title, Author, Publisher, PublishedDate, Identifier, Inventory) AS (
    VALUES ('星空观测入门', '演示作者', '演示出版社', '2024', 'P01/DEMO-1', 3),
           ('软件设计笔记', '演示作者', '演示出版社', '2024', 'TP31/DEMO-2', 4),
           ('图书馆的一天', '演示作者', '演示出版社', '2024', 'G25/DEMO-3', 2)
)
INSERT INTO Books (Title, Author, Publisher, PublishedDate, Identifier, Inventory, InboundDate, Borrowed)
SELECT Title, Author, Publisher, PublishedDate, Identifier, Inventory, CURRENT_TIMESTAMP, 0
FROM DemoBooks
WHERE NOT EXISTS (SELECT 1 FROM Books WHERE Books.Identifier = DemoBooks.Identifier);

COMMIT;
