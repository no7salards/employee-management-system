USE [master]
GO
/****** Object:  Database [EmployeeDB]    Script Date: 12/17/26 3:21:30 AM ******/
CREATE DATABASE [EmployeeDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'EmployeeDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\EmployeeDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'EmployeeDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\EmployeeDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [EmployeeDB] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [EmployeeDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [EmployeeDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [EmployeeDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [EmployeeDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [EmployeeDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [EmployeeDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [EmployeeDB] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [EmployeeDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [EmployeeDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [EmployeeDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [EmployeeDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [EmployeeDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [EmployeeDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [EmployeeDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [EmployeeDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [EmployeeDB] SET  ENABLE_BROKER 
GO
ALTER DATABASE [EmployeeDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [EmployeeDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [EmployeeDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [EmployeeDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [EmployeeDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [EmployeeDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [EmployeeDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [EmployeeDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [EmployeeDB] SET  MULTI_USER 
GO
ALTER DATABASE [EmployeeDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [EmployeeDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [EmployeeDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [EmployeeDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [EmployeeDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [EmployeeDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [EmployeeDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [EmployeeDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [EmployeeDB]
GO
/****** Object:  Table [dbo].[Departments]    Script Date: 12/17/26 3:21:30 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Departments](
	[DepartmentId] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[Location] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[DepartmentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employees]    Script Date: 12/17/26 3:21:30 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employees](
	[EmployeeId] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [nvarchar](60) NOT NULL,
	[LastName] [nvarchar](60) NOT NULL,
	[Email] [nvarchar](150) NOT NULL,
	[Phone] [nvarchar](30) NULL,
	[DateOfBirth] [date] NULL,
	[HireDate] [date] NOT NULL,
	[JobTitle] [nvarchar](100) NOT NULL,
	[Salary] [decimal](12, 2) NOT NULL,
	[DepartmentId] [int] NOT NULL,
	[Status] [nvarchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[EmployeeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LeaveRequests]    Script Date: 12/17/26 3:21:30 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LeaveRequests](
	[LeaveId] [int] IDENTITY(1,1) NOT NULL,
	[EmployeeId] [int] NOT NULL,
	[LeaveType] [nvarchar](20) NOT NULL,
	[StartDate] [date] NOT NULL,
	[EndDate] [date] NOT NULL,
	[Reason] [nvarchar](500) NULL,
	[Status] [nvarchar](20) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[LeaveId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SalaryHistory]    Script Date: 12/17/26 3:21:30 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SalaryHistory](
	[HistoryId] [int] IDENTITY(1,1) NOT NULL,
	[EmployeeId] [int] NOT NULL,
	[OldSalary] [decimal](12, 2) NOT NULL,
	[NewSalary] [decimal](12, 2) NOT NULL,
	[ChangedAt] [datetime2](7) NOT NULL,
	[ChangedBy] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[HistoryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 12/17/26 3:21:30 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserId] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[PasswordHash] [nvarchar](300) NOT NULL,
	[Role] [nvarchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Departments] ON 

INSERT [dbo].[Departments] ([DepartmentId], [Name], [Location]) VALUES (1, N'Human Resources', N'Lagos HQ')
INSERT [dbo].[Departments] ([DepartmentId], [Name], [Location]) VALUES (2, N'Engineering', N'Lagos HQ')
INSERT [dbo].[Departments] ([DepartmentId], [Name], [Location]) VALUES (3, N'Finance', N'Abuja')
INSERT [dbo].[Departments] ([DepartmentId], [Name], [Location]) VALUES (4, N'Marketing', N'Lagos HQ')
INSERT [dbo].[Departments] ([DepartmentId], [Name], [Location]) VALUES (5, N'Operations', N'Port Harcourt')
SET IDENTITY_INSERT [dbo].[Departments] OFF
GO
SET IDENTITY_INSERT [dbo].[Employees] ON 

INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (1, N'Amara', N'Okafor', N'amara.okafor@example.com', N'+234 801 000 0001', CAST(N'1988-04-12' AS Date), CAST(N'2017-02-01' AS Date), N'HR Manager', CAST(72000.00 AS Decimal(12, 2)), 1, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (2, N'Tunde', N'Bakare', N'tunde.bakare@example.com', N'+234 801 000 0002', CAST(N'1993-09-30' AS Date), CAST(N'2021-06-14' AS Date), N'HR Officer', CAST(38000.00 AS Decimal(12, 2)), 1, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (3, N'Chidi', N'Eze', N'chidi.eze@example.com', N'+234 801 000 0003', CAST(N'1985-01-22' AS Date), CAST(N'2016-03-07' AS Date), N'Engineering Lead', CAST(110000.00 AS Decimal(12, 2)), 2, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (4, N'Ngozi', N'Adeyemi', N'ngozi.adeyemi@example.com', N'+234 801 000 0004', CAST(N'1991-07-05' AS Date), CAST(N'2018-10-25' AS Date), N'Senior Developer', CAST(92000.00 AS Decimal(12, 2)), 2, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (5, N'Ibrahim', N'Musa', N'ibrahim.musa@example.com', N'+234 801 000 0005', CAST(N'1996-11-18' AS Date), CAST(N'2022-08-01' AS Date), N'Junior Developer', CAST(48000.00 AS Decimal(12, 2)), 2, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (6, N'Fatima', N'Bello', N'fatima.bello@example.com', N'+234 801 000 0006', CAST(N'1994-03-09' AS Date), CAST(N'2020-10-19' AS Date), N'QA Engineer', CAST(61000.00 AS Decimal(12, 2)), 2, N'ON_LEAVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (7, N'Emeka', N'Nwosu', N'emeka.nwosu@example.com', N'+234 801 000 0007', CAST(N'1982-12-02' AS Date), CAST(N'2015-05-18' AS Date), N'Finance Director', CAST(125000.00 AS Decimal(12, 2)), 3, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (8, N'Sade', N'Williams', N'sade.williams@example.com', N'+234 801 000 0008', CAST(N'1990-06-27' AS Date), CAST(N'2019-01-14' AS Date), N'Accountant', CAST(54000.00 AS Decimal(12, 2)), 3, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (9, N'Kelechi', N'Obi', N'kelechi.obi@example.com', N'+234 801 000 0009', CAST(N'1992-02-14' AS Date), CAST(N'2023-03-20' AS Date), N'Marketing Executive', CAST(45000.00 AS Decimal(12, 2)), 4, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (10, N'Zainab', N'Lawal', N'zainab.lawal@example.com', N'+234 801 000 0010', CAST(N'1987-08-19' AS Date), CAST(N'2018-09-03' AS Date), N'Marketing Manager', CAST(78000.00 AS Decimal(12, 2)), 4, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (11, N'Oluwaseun', N'Ajayi', N'oluwaseun.ajayi@example.com', N'+234 801 000 0011', CAST(N'1989-10-10' AS Date), CAST(N'2016-10-12' AS Date), N'Operations Manager', CAST(82000.00 AS Decimal(12, 2)), 5, N'ACTIVE')
INSERT [dbo].[Employees] ([EmployeeId], [FirstName], [LastName], [Email], [Phone], [DateOfBirth], [HireDate], [JobTitle], [Salary], [DepartmentId], [Status]) VALUES (12, N'Blessing', N'Udoh', N'blessing.udoh@example.com', N'+234 801 000 0012', CAST(N'1995-05-23' AS Date), CAST(N'2020-02-10' AS Date), N'Logistics Officer', CAST(42000.00 AS Decimal(12, 2)), 5, N'TERMINATED')
SET IDENTITY_INSERT [dbo].[Employees] OFF
GO
SET IDENTITY_INSERT [dbo].[LeaveRequests] ON 

INSERT [dbo].[LeaveRequests] ([LeaveId], [EmployeeId], [LeaveType], [StartDate], [EndDate], [Reason], [Status], [CreatedAt]) VALUES (1, 6, N'ANNUAL', CAST(N'2026-10-05' AS Date), CAST(N'2026-10-23' AS Date), N'Family trip', N'APPROVED', CAST(N'2026-11-18T07:59:31.2814643' AS DateTime2))
INSERT [dbo].[LeaveRequests] ([LeaveId], [EmployeeId], [LeaveType], [StartDate], [EndDate], [Reason], [Status], [CreatedAt]) VALUES (2, 4, N'ANNUAL', CAST(N'2026-03-02' AS Date), CAST(N'2026-03-06' AS Date), N'Rest', N'APPROVED', CAST(N'2026-11-18T07:59:31.2814643' AS DateTime2))
INSERT [dbo].[LeaveRequests] ([LeaveId], [EmployeeId], [LeaveType], [StartDate], [EndDate], [Reason], [Status], [CreatedAt]) VALUES (3, 5, N'SICK', CAST(N'2026-09-14' AS Date), CAST(N'2026-09-16' AS Date), N'Malaria', N'APPROVED', CAST(N'2026-11-18T07:59:31.2814643' AS DateTime2))
INSERT [dbo].[LeaveRequests] ([LeaveId], [EmployeeId], [LeaveType], [StartDate], [EndDate], [Reason], [Status], [CreatedAt]) VALUES (4, 2, N'ANNUAL', CAST(N'2026-12-21' AS Date), CAST(N'2026-12-31' AS Date), N'Christmas break', N'PENDING', CAST(N'2026-11-18T07:59:31.2814643' AS DateTime2))
INSERT [dbo].[LeaveRequests] ([LeaveId], [EmployeeId], [LeaveType], [StartDate], [EndDate], [Reason], [Status], [CreatedAt]) VALUES (5, 9, N'UNPAID', CAST(N'2026-11-09' AS Date), CAST(N'2026-11-13' AS Date), N'Personal matters', N'PENDING', CAST(N'2026-11-18T07:59:31.2814643' AS DateTime2))
INSERT [dbo].[LeaveRequests] ([LeaveId], [EmployeeId], [LeaveType], [StartDate], [EndDate], [Reason], [Status], [CreatedAt]) VALUES (6, 8, N'ANNUAL', CAST(N'2026-07-06' AS Date), CAST(N'2026-07-10' AS Date), N'Summer break', N'REJECTED', CAST(N'2026-11-18T07:59:31.2814643' AS DateTime2))
INSERT [dbo].[LeaveRequests] ([LeaveId], [EmployeeId], [LeaveType], [StartDate], [EndDate], [Reason], [Status], [CreatedAt]) VALUES (7, 3, N'ANNUAL', CAST(N'2026-08-17' AS Date), CAST(N'2026-08-28' AS Date), N'Vacation', N'APPROVED', CAST(N'2026-11-18T07:59:31.2814643' AS DateTime2))
SET IDENTITY_INSERT [dbo].[LeaveRequests] OFF
GO
SET IDENTITY_INSERT [dbo].[SalaryHistory] ON 

INSERT [dbo].[SalaryHistory] ([HistoryId], [EmployeeId], [OldSalary], [NewSalary], [ChangedAt], [ChangedBy]) VALUES (1, 4, CAST(80000.00 AS Decimal(12, 2)), CAST(86000.00 AS Decimal(12, 2)), CAST(N'2024-01-15T09:00:00.0000000' AS DateTime2), N'admin')
INSERT [dbo].[SalaryHistory] ([HistoryId], [EmployeeId], [OldSalary], [NewSalary], [ChangedAt], [ChangedBy]) VALUES (2, 4, CAST(86000.00 AS Decimal(12, 2)), CAST(92000.00 AS Decimal(12, 2)), CAST(N'2025-01-15T09:00:00.0000000' AS DateTime2), N'admin')
INSERT [dbo].[SalaryHistory] ([HistoryId], [EmployeeId], [OldSalary], [NewSalary], [ChangedAt], [ChangedBy]) VALUES (3, 3, CAST(100000.00 AS Decimal(12, 2)), CAST(110000.00 AS Decimal(12, 2)), CAST(N'2025-01-15T09:05:00.0000000' AS DateTime2), N'admin')
INSERT [dbo].[SalaryHistory] ([HistoryId], [EmployeeId], [OldSalary], [NewSalary], [ChangedAt], [ChangedBy]) VALUES (4, 5, CAST(42000.00 AS Decimal(12, 2)), CAST(48000.00 AS Decimal(12, 2)), CAST(N'2025-08-01T10:30:00.0000000' AS DateTime2), N'hr')
SET IDENTITY_INSERT [dbo].[SalaryHistory] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 

INSERT [dbo].[Users] ([UserId], [Username], [PasswordHash], [Role]) VALUES (1, N'admin', N'6f5PvGay8JJehTPda0gmfA==:w3qg3Bb239NT2nAFKYHFnMXB+AcVK/l/W1BtVQAzqMo=', N'ADMIN')
INSERT [dbo].[Users] ([UserId], [Username], [PasswordHash], [Role]) VALUES (2, N'hr', N'TGoOHsOHtbTkdpefoUvihA==:/3uP+vMYHuI1YaaIje2evlnJ/TPXjuoJ9D/uDDPX/ig=', N'HR')
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Departme__737584F60DB90B09]    Script Date: 12/17/26 3:21:30 AM ******/
ALTER TABLE [dbo].[Departments] ADD UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Employee__A9D1053421353499]    Script Date: 12/17/26 3:21:30 AM ******/
ALTER TABLE [dbo].[Employees] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Employees_Department]    Script Date: 12/17/26 3:21:30 AM ******/
CREATE NONCLUSTERED INDEX [IX_Employees_Department] ON [dbo].[Employees]
(
	[DepartmentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Leave_Employee]    Script Date: 12/17/26 3:21:30 AM ******/
CREATE NONCLUSTERED INDEX [IX_Leave_Employee] ON [dbo].[LeaveRequests]
(
	[EmployeeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__536C85E4E876617C]    Script Date: 12/17/26 3:21:30 AM ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[Username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Employees] ADD  CONSTRAINT [DF_Employees_Status]  DEFAULT ('ACTIVE') FOR [Status]
GO
ALTER TABLE [dbo].[LeaveRequests] ADD  CONSTRAINT [DF_Leave_Status]  DEFAULT ('PENDING') FOR [Status]
GO
ALTER TABLE [dbo].[LeaveRequests] ADD  CONSTRAINT [DF_Leave_Created]  DEFAULT (sysdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[SalaryHistory] ADD  CONSTRAINT [DF_SalaryHistory_At]  DEFAULT (sysdatetime()) FOR [ChangedAt]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [FK_Employees_Departments] FOREIGN KEY([DepartmentId])
REFERENCES [dbo].[Departments] ([DepartmentId])
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [FK_Employees_Departments]
GO
ALTER TABLE [dbo].[LeaveRequests]  WITH CHECK ADD  CONSTRAINT [FK_Leave_Employees] FOREIGN KEY([EmployeeId])
REFERENCES [dbo].[Employees] ([EmployeeId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[LeaveRequests] CHECK CONSTRAINT [FK_Leave_Employees]
GO
ALTER TABLE [dbo].[SalaryHistory]  WITH CHECK ADD  CONSTRAINT [FK_SalaryHistory_Employees] FOREIGN KEY([EmployeeId])
REFERENCES [dbo].[Employees] ([EmployeeId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SalaryHistory] CHECK CONSTRAINT [FK_SalaryHistory_Employees]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [CK_Employees_Salary] CHECK  (([Salary]>(0)))
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [CK_Employees_Salary]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [CK_Employees_Status] CHECK  (([Status]='TERMINATED' OR [Status]='ON_LEAVE' OR [Status]='ACTIVE'))
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [CK_Employees_Status]
GO
ALTER TABLE [dbo].[LeaveRequests]  WITH CHECK ADD  CONSTRAINT [CK_Leave_Dates] CHECK  (([EndDate]>=[StartDate]))
GO
ALTER TABLE [dbo].[LeaveRequests] CHECK CONSTRAINT [CK_Leave_Dates]
GO
ALTER TABLE [dbo].[LeaveRequests]  WITH CHECK ADD  CONSTRAINT [CK_Leave_Status] CHECK  (([Status]='REJECTED' OR [Status]='APPROVED' OR [Status]='PENDING'))
GO
ALTER TABLE [dbo].[LeaveRequests] CHECK CONSTRAINT [CK_Leave_Status]
GO
ALTER TABLE [dbo].[LeaveRequests]  WITH CHECK ADD  CONSTRAINT [CK_Leave_Type] CHECK  (([LeaveType]='OTHER' OR [LeaveType]='MATERNITY' OR [LeaveType]='UNPAID' OR [LeaveType]='SICK' OR [LeaveType]='ANNUAL'))
GO
ALTER TABLE [dbo].[LeaveRequests] CHECK CONSTRAINT [CK_Leave_Type]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [CK_Users_Role] CHECK  (([Role]='HR' OR [Role]='ADMIN'))
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [CK_Users_Role]
GO
USE [master]
GO
ALTER DATABASE [EmployeeDB] SET  READ_WRITE 
GO
