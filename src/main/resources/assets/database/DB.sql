USE master;
GO
-- Xóa database cũ nếu có để tạo lại cho sạch
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'ASM_Java4')
    DROP DATABASE ASM_Java4;
GO

CREATE DATABASE ASM_Java4;
GO
USE ASM_Java4;
GO

-- 1. Bảng User
CREATE TABLE Users (
    Id          NVARCHAR(50) PRIMARY KEY,
    Password    NVARCHAR(50) NOT NULL,
    Email       NVARCHAR(100) NOT NULL,
    Fullname    NVARCHAR(100) NOT NULL,
    Admin       BIT DEFAULT 0
);

-- 2. Bảng Video
CREATE TABLE Videos (
    Id          NVARCHAR(50) PRIMARY KEY,
    Title       NVARCHAR(255) NOT NULL,
    Poster      NVARCHAR(255),
    Views       INT DEFAULT 0,
    Description NVARCHAR(MAX),
    Active      BIT DEFAULT 1
);

-- 3. Bảng Favorite
CREATE TABLE Favorites (
    Id          BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserId      NVARCHAR(50),
    VideoId     NVARCHAR(50),
    LikeDate    DATE DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (VideoId) REFERENCES Videos(Id)
);

-- 4. Bảng Share
CREATE TABLE Shares (
    Id          BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserId      NVARCHAR(50),
    VideoId     NVARCHAR(50),
    Emails      NVARCHAR(MAX),
    ShareDate   DATE DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (VideoId) REFERENCES Videos(Id)
);

-- --- DỮ LIỆU MẪU ---

-- Users
INSERT INTO Users VALUES (N'admin', N'123', N'admin@fpt.edu.vn', N'Admin Dep Trai', 1);
INSERT INTO Users VALUES (N'user', N'123', N'user@fpt.edu.vn', N'Nguyen Van Teo', 0);
INSERT INTO Users VALUES (N'hao137', N'123', N'hao@gmail.com', N'Tran Minh Hao', 1);


-- 6 VIDEO HÀI MỚI
INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) 
VALUES (N'emGhh871BSg', N'FAPtv Cơm Nguội: Tập 268 - Con Là Tất Cả', N'https://img.youtube.com/vi/emGhh871BSg/maxresdefault.jpg', 7300000, N'Phim hài tình cảm cha con cực ý nghĩa của FAPTV', 1);

INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) 
VALUES (N'5V39cdKw9fc', N'1977 Vlog - Chí Phèo - Hồi Ký Của Một Dân Chơi', N'https://img.youtube.com/vi/5V39cdKw9fc/maxresdefault.jpg', 16000000, N'Vlog hài đen trắng Parody văn học Việt Nam cực chất', 1);

INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) 
VALUES (N'3mR_pRuEVQo', N'Tấm Cám Chuyện Huỳnh Lập Kể - Tập 1', N'https://img.youtube.com/vi/3mR_pRuEVQo/maxresdefault.jpg', 18000000, N'Phim hài cổ trang đầu tư hoành tráng, cười bể bụng', 1);

INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) 
VALUES (N'AEjv3tFncGQ', N'Hài Kịch: Giải Hạn - Trấn Thành & Anh Đức', N'https://img.youtube.com/vi/AEjv3tFncGQ/maxresdefault.jpg', 42000000, N'Tiểu phẩm hài sân khấu kinh điển của Trấn Thành', 1);

INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) 
VALUES (N'SYJRMhL5gMg', N'Hài Thách Thức Danh Hài - Những Tiết Mục Triệu View', N'https://img.youtube.com/vi/SYJRMhL5gMg/maxresdefault.jpg', 12000000, N'Tổng hợp các thánh hài lầy lội nhất gameshow', 1);

INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) 
VALUES (N'pOnlSqOByMQ', N'FAPtv Cơm Nguội: Tập 235 - Cục Nợ (The Spoiled Brat)', N'https://img.youtube.com/vi/pOnlSqOByMQ/maxresdefault.jpg', 40000000, N'Phim hài học đường, tình huống dở khóc dở cười', 1);

UPDATE Users SET Admin = 1 WHERE Id = 'admin';

USE ASM_Java4;
GO

-- Users (10 records)
INSERT INTO Users (Id, Password, Email, Fullname, Admin) VALUES
('user01', 'pass123',   'nguyen.an@gmail.com',     N'Nguyễn Văn An',      0),
('user02', 'pass456',   'tran.binh@gmail.com',     N'Trần Thị Bình',      0),
('user03', 'pass789',   'le.cuong@gmail.com',      N'Lê Văn Cường',       0),
('user04', 'pass321',   'pham.dung@gmail.com',     N'Phạm Thị Dung',      0),
('user05', 'pass654',   'hoang.em@gmail.com',      N'Hoàng Văn Em',       0),
('user06', 'pass987',   'do.phuong@gmail.com',     N'Đỗ Thị Phương',      0),
('user07', 'admin123',  'vu.giang@gmail.com',      N'Vũ Văn Giang',       1),
('user08', 'pass111',   'bui.hoa@gmail.com',       N'Bùi Thị Hoa',        0),
('user09', 'pass222',   'duong.hung@gmail.com',    N'Dương Văn Hùng',     0),
('user10', 'admin456',  'ngo.lan@gmail.com',       N'Ngô Thị Lan',        1);

-- Videos (10 records)
INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) VALUES
('vid01', N'Lập trình Java cơ bản',         'poster_java.jpg',    1500, N'Khóa học Java từ A đến Z dành cho người mới bắt đầu.',          1),
('vid02', N'Spring Boot thực chiến',         'poster_spring.jpg',  3200, N'Xây dựng REST API chuyên nghiệp với Spring Boot.',              1),
('vid03', N'Hibernate ORM toàn tập',         'poster_hibernate.jpg', 980, N'Hướng dẫn sử dụng Hibernate ORM với SQL Server.',             1),
('vid04', N'HTML & CSS cơ bản',              'poster_html.jpg',    2100, N'Thiết kế giao diện web chuẩn với HTML5 và CSS3.',               1),
('vid05', N'JavaScript nâng cao',            'poster_js.jpg',      4500, N'Closures, Promises, Async/Await và ES6+ trong thực tế.',        1),
('vid06', N'React JS cho người mới',         'poster_react.jpg',   3800, N'Xây dựng ứng dụng SPA hiện đại với React và Hooks.',           1),
('vid07', N'SQL Server thực hành',           'poster_sql.jpg',     1200, N'Truy vấn, stored procedure và tối ưu hóa SQL Server.',          1),
('vid08', N'Docker và Kubernetes cơ bản',    'poster_docker.jpg',   870, N'Container hóa ứng dụng và triển khai lên Kubernetes.',          1),
('vid09', N'Git và GitHub workflow',         'poster_git.jpg',     2700, N'Quản lý source code và cộng tác nhóm chuyên nghiệp với Git.',   1),
('vid10', N'Design Pattern trong Java',      'poster_dp.jpg',       650, N'Áp dụng 23 Gang of Four patterns vào dự án thực tế.',           0);

-- Favorites (10 records)
INSERT INTO Favorites (UserId, VideoId, LikeDate) VALUES
('user01', 'vid01', '2026-01-05'),
('user01', 'vid03', '2026-01-10'),
('user02', 'vid02', '2026-01-15'),
('user02', 'vid05', '2026-01-20'),
('user03', 'vid04', '2026-02-01'),
('user04', 'vid06', '2026-02-10'),
('user05', 'vid07', '2026-02-14'),
('user06', 'vid05', '2026-02-20'),
('user07', 'vid09', '2026-03-01'),
('user08', 'vid10', '2026-03-05');

-- Shares (10 records)
INSERT INTO Shares (UserId, VideoId, Emails, ShareDate) VALUES
('user01', 'vid02', 'friend1@gmail.com;friend2@gmail.com',         '2026-01-06'),
('user02', 'vid01', 'coworker@company.com',                        '2026-01-16'),
('user03', 'vid05', 'sister@gmail.com;brother@gmail.com',          '2026-02-02'),
('user04', 'vid03', 'mentor@university.edu',                       '2026-02-11'),
('user05', 'vid06', 'team1@gmail.com;team2@gmail.com',             '2026-02-15'),
('user06', 'vid04', 'designer@studio.com',                         '2026-02-21'),
('user07', 'vid07', 'dba@company.com;dev@company.com',             '2026-03-02'),
('user08', 'vid09', 'newbie@gmail.com',                            '2026-03-06'),
('user09', 'vid08', 'devops@cloud.com;ops@cloud.com',              '2026-03-10'),
('user10', 'vid10', 'junior1@gmail.com;junior2@gmail.com',         '2026-03-15');
