/*==============================================================*/
/* DBMS name:      Microsoft SQL Server 2012                    */
/* Created on:     5/23/2023 6:32:14 PM                         */
/*==============================================================*/


if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('ACCOUNT') and o.name = 'FK_ACCOUNT_HAS_BRANCH')
alter table ACCOUNT
   drop constraint FK_ACCOUNT_HAS_BRANCH
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('BANK') and o.name = 'FK_BANK_CREATES_ADMIN')
alter table BANK
   drop constraint FK_BANK_CREATES_ADMIN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('BRANCH') and o.name = 'FK_BRANCH_APPENDS_ADMIN')
alter table BRANCH
   drop constraint FK_BRANCH_APPENDS_ADMIN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('BRANCH') and o.name = 'FK_BRANCH_OWNS_BANK')
alter table BRANCH
   drop constraint FK_BRANCH_OWNS_BANK
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DEALS_WITH') and o.name = 'FK_DEALS_WI_DEALS_WIT_EMPLOYEE')
alter table DEALS_WITH
   drop constraint FK_DEALS_WI_DEALS_WIT_EMPLOYEE
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DEALS_WITH') and o.name = 'FK_DEALS_WI_DEALS_WIT_CUSTOMER')
alter table DEALS_WITH
   drop constraint FK_DEALS_WI_DEALS_WIT_CUSTOMER
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('EMPLOYEE') and o.name = 'FK_EMPLOYEE_WORKS_BRANCH')
alter table EMPLOYEE
   drop constraint FK_EMPLOYEE_WORKS_BRANCH
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('LOAN') and o.name = 'FK_LOAN_ADDS_EMPLOYEE')
alter table LOAN
   drop constraint FK_LOAN_ADDS_EMPLOYEE
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('LOAN') and o.name = 'FK_LOAN_OFFERS_BRANCH')
alter table LOAN
   drop constraint FK_LOAN_OFFERS_BRANCH
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('MAY_TAKE') and o.name = 'FK_MAY_TAKE_MAY_TAKE_CUSTOMER')
alter table MAY_TAKE
   drop constraint FK_MAY_TAKE_MAY_TAKE_CUSTOMER
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('MAY_TAKE') and o.name = 'FK_MAY_TAKE_MAY_TAKE2_LOAN')
alter table MAY_TAKE
   drop constraint FK_MAY_TAKE_MAY_TAKE2_LOAN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('OPENS') and o.name = 'FK_OPENS_OPENS_CUSTOMER')
alter table OPENS
   drop constraint FK_OPENS_OPENS_CUSTOMER
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('OPENS') and o.name = 'FK_OPENS_OPENS2_ACCOUNT')
alter table OPENS
   drop constraint FK_OPENS_OPENS2_ACCOUNT
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('SERVES') and o.name = 'FK_SERVES_SERVES_BRANCH')
alter table SERVES
   drop constraint FK_SERVES_SERVES_BRANCH
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('SERVES') and o.name = 'FK_SERVES_SERVES2_CUSTOMER')
alter table SERVES
   drop constraint FK_SERVES_SERVES2_CUSTOMER
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('ACCOUNT')
            and   name  = 'HAS_FK'
            and   indid > 0
            and   indid < 255)
   drop index ACCOUNT.HAS_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('ACCOUNT')
            and   type = 'U')
   drop table ACCOUNT
go

if exists (select 1
            from  sysobjects
           where  id = object_id('ADMIN')
            and   type = 'U')
   drop table ADMIN
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('BANK')
            and   name  = 'CREATES_FK'
            and   indid > 0
            and   indid < 255)
   drop index BANK.CREATES_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('BANK')
            and   type = 'U')
   drop table BANK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('BRANCH')
            and   name  = 'APPEND_FK'
            and   indid > 0
            and   indid < 255)
   drop index BRANCH.APPEND_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('BRANCH')
            and   name  = 'HAS_FK'
            and   indid > 0
            and   indid < 255)
   drop index BRANCH.HAS_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('BRANCH')
            and   type = 'U')
   drop table BRANCH
go

if exists (select 1
            from  sysobjects
           where  id = object_id('CUSTOMER')
            and   type = 'U')
   drop table CUSTOMER
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DEALS_WITH')
            and   name  = 'DEAL_WITH2_FK'
            and   indid > 0
            and   indid < 255)
   drop index DEALS_WITH.DEAL_WITH2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DEALS_WITH')
            and   name  = 'DEAL_WITH_FK'
            and   indid > 0
            and   indid < 255)
   drop index DEALS_WITH.DEAL_WITH_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('DEALS_WITH')
            and   type = 'U')
   drop table DEALS_WITH
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('EMPLOYEE')
            and   name  = 'WORK_FK'
            and   indid > 0
            and   indid < 255)
   drop index EMPLOYEE.WORK_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('EMPLOYEE')
            and   type = 'U')
   drop table EMPLOYEE
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('LOAN')
            and   name  = 'ADDS_FK'
            and   indid > 0
            and   indid < 255)
   drop index LOAN.ADDS_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('LOAN')
            and   name  = 'OFFERS_FK'
            and   indid > 0
            and   indid < 255)
   drop index LOAN.OFFERS_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('LOAN')
            and   type = 'U')
   drop table LOAN
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('MAY_TAKE')
            and   name  = 'MAY_TAKE2_FK'
            and   indid > 0
            and   indid < 255)
   drop index MAY_TAKE.MAY_TAKE2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('MAY_TAKE')
            and   name  = 'MAY_TAKE_FK'
            and   indid > 0
            and   indid < 255)
   drop index MAY_TAKE.MAY_TAKE_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('MAY_TAKE')
            and   type = 'U')
   drop table MAY_TAKE
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('OPENS')
            and   name  = 'OPENS2_FK'
            and   indid > 0
            and   indid < 255)
   drop index OPENS.OPENS2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('OPENS')
            and   name  = 'OPENS_FK'
            and   indid > 0
            and   indid < 255)
   drop index OPENS.OPENS_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('OPENS')
            and   type = 'U')
   drop table OPENS
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('SERVES')
            and   name  = 'SERVES2_FK'
            and   indid > 0
            and   indid < 255)
   drop index SERVES.SERVES2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('SERVES')
            and   name  = 'SERVES_FK'
            and   indid > 0
            and   indid < 255)
   drop index SERVES.SERVES_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('SERVES')
            and   type = 'U')
   drop table SERVES
go

/*==============================================================*/
/* Table: ACCOUNT                                               */
/*==============================================================*/
create table ACCOUNT (
   ACCOUNT_NUMBER       bigint               not null,
   BRANCHNUM            int                  not null,
   BALANCE              money                not null,
   TYPE                 varchar(15)          not null,
   constraint PK_ACCOUNT primary key nonclustered (ACCOUNT_NUMBER)
)
go

/*==============================================================*/
/* Index: HAS_FK                                                */
/*==============================================================*/
create index HAS_FK on ACCOUNT (
BRANCHNUM ASC
)
go

/*==============================================================*/
/* Table: ADMIN                                                 */
/*==============================================================*/
create table ADMIN (
   NAME                 varchar(20)          not null,
   AID                  bigint               not null,
   AUSERNAME            varchar(25)          not null,
   APASSWORD            varchar(25)          not null,
   constraint PK_ADMIN primary key nonclustered (AID)
)
go

/*==============================================================*/
/* Table: BANK                                                  */
/*==============================================================*/
create table BANK (
   NAME                 varchar(20)          not null,
   CODE                 varchar(20)          not null,
   AID                  bigint               not null,
   ADDRESS              varchar(30)          not null,
   constraint PK_BANK primary key nonclustered (CODE)
)
go

/*==============================================================*/
/* Index: CREATES_FK                                            */
/*==============================================================*/
create index CREATES_FK on BANK (
AID ASC
)
go

/*==============================================================*/
/* Table: BRANCH                                                */
/*==============================================================*/
create table BRANCH (
   ADDRESS              varchar(30)          not null,
   BRANCHNUM            int                  not null,
   CODE                 varchar(20)          not null,
   AID                  bigint               not null,
   constraint PK_BRANCH primary key nonclustered (BRANCHNUM)
)
go

/*==============================================================*/
/* Index: HAS_FK                                                */
/*==============================================================*/
create index HAS_FK on BRANCH (
CODE ASC
)
go

/*==============================================================*/
/* Index: APPEND_FK                                             */
/*==============================================================*/
create index APPEND_FK on BRANCH (
AID ASC
)
go

/*==============================================================*/
/* Table: CUSTOMER                                              */
/*==============================================================*/
create table CUSTOMER (
   SSN                  bigint               not null,
   ADDRESS              varchar(30)          null,
   PHONE_               varchar(17)          not null,
   NAME                 varchar(20)          not null,
   USER_NAME_           varchar(15)          null,
   PASSWORD             varchar(20)          null,
   constraint PK_CUSTOMER primary key nonclustered (SSN)
)
go

/*==============================================================*/
/* Table: DEALS_WITH                                            */
/*==============================================================*/
create table DEALS_WITH (
   EID                  bigint               not null,
   SSN                  bigint               not null,
   constraint PK_DEALS_WITH primary key (EID, SSN)
)
go

/*==============================================================*/
/* Index: DEAL_WITH_FK                                          */
/*==============================================================*/
create index DEAL_WITH_FK on DEALS_WITH (
EID ASC
)
go

/*==============================================================*/
/* Index: DEAL_WITH2_FK                                         */
/*==============================================================*/
create index DEAL_WITH2_FK on DEALS_WITH (
SSN ASC
)
go

/*==============================================================*/
/* Table: EMPLOYEE                                              */
/*==============================================================*/
create table EMPLOYEE (
   ENAME                varchar(20)          not null,
   EID                  bigint               not null,
   BRANCHNUM            int                  not null,
   EUSERNAME            varchar(20)          not null,
   EPASSWORD            varchar(25)          not null,
   constraint PK_EMPLOYEE primary key nonclustered (EID)
)
go

/*==============================================================*/
/* Index: WORK_FK                                               */
/*==============================================================*/
create index WORK_FK on EMPLOYEE (
BRANCHNUM ASC
)
go

/*==============================================================*/
/* Table: LOAN                                                  */
/*==============================================================*/
create table LOAN (
   LOANTYPE_            varchar(15)          not null,
   LOANAMOUNT           double precision     not null,
   LOANNUMBER_          varchar(20)          not null,
   BRANCHNUM            int                  not null,
   EID                  bigint               not null,
   constraint PK_LOAN primary key nonclustered (LOANNUMBER_)
)
go

/*==============================================================*/
/* Index: OFFERS_FK                                             */
/*==============================================================*/
create index OFFERS_FK on LOAN (
BRANCHNUM ASC
)
go

/*==============================================================*/
/* Index: ADDS_FK                                               */
/*==============================================================*/
create index ADDS_FK on LOAN (
EID ASC
)
go

/*==============================================================*/
/* Table: MAY_TAKE                                              */
/*==============================================================*/
create table MAY_TAKE (
   SSN                  bigint               not null,
   LOANNUMBER_          varchar(20)          not null,
   constraint PK_MAY_TAKE primary key (SSN, LOANNUMBER_)
)
go

/*==============================================================*/
/* Index: MAY_TAKE_FK                                           */
/*==============================================================*/
create index MAY_TAKE_FK on MAY_TAKE (
SSN ASC
)
go

/*==============================================================*/
/* Index: MAY_TAKE2_FK                                          */
/*==============================================================*/
create index MAY_TAKE2_FK on MAY_TAKE (
LOANNUMBER_ ASC
)
go

/*==============================================================*/
/* Table: OPENS                                                 */
/*==============================================================*/
create table OPENS (
   SSN                  bigint               not null,
   ACCOUNT_NUMBER       bigint               not null,
   constraint PK_OPENS primary key (SSN, ACCOUNT_NUMBER)
)
go

/*==============================================================*/
/* Index: OPENS_FK                                              */
/*==============================================================*/
create index OPENS_FK on OPENS (
SSN ASC
)
go

/*==============================================================*/
/* Index: OPENS2_FK                                             */
/*==============================================================*/
create index OPENS2_FK on OPENS (
ACCOUNT_NUMBER ASC
)
go

/*==============================================================*/
/* Table: SERVES                                                */
/*==============================================================*/
create table SERVES (
   BRANCHNUM            int                  not null,
   SSN                  bigint               not null,
   constraint PK_SERVES primary key (BRANCHNUM, SSN)
)
go

/*==============================================================*/
/* Index: SERVES_FK                                             */
/*==============================================================*/
create index SERVES_FK on SERVES (
BRANCHNUM ASC
)
go

/*==============================================================*/
/* Index: SERVES2_FK                                            */
/*==============================================================*/
create index SERVES2_FK on SERVES (
SSN ASC
)
go

alter table ACCOUNT
   add constraint FK_ACCOUNT_HAS_BRANCH foreign key (BRANCHNUM)
      references BRANCH (BRANCHNUM)
go

alter table BANK
   add constraint FK_BANK_CREATES_ADMIN foreign key (AID)
      references ADMIN (AID)
go

alter table BRANCH
   add constraint FK_BRANCH_APPENDS_ADMIN foreign key (AID)
      references ADMIN (AID)
go

alter table BRANCH
   add constraint FK_BRANCH_OWNS_BANK foreign key (CODE)
      references BANK (CODE)
go

alter table DEALS_WITH
   add constraint FK_DEALS_WI_DEALS_WIT_EMPLOYEE foreign key (EID)
      references EMPLOYEE (EID)
go

alter table DEALS_WITH
   add constraint FK_DEALS_WI_DEALS_WIT_CUSTOMER foreign key (SSN)
      references CUSTOMER (SSN)
go

alter table EMPLOYEE
   add constraint FK_EMPLOYEE_WORKS_BRANCH foreign key (BRANCHNUM)
      references BRANCH (BRANCHNUM)
go

alter table LOAN
   add constraint FK_LOAN_ADDS_EMPLOYEE foreign key (EID)
      references EMPLOYEE (EID)
go

alter table LOAN
   add constraint FK_LOAN_OFFERS_BRANCH foreign key (BRANCHNUM)
      references BRANCH (BRANCHNUM)
go

alter table MAY_TAKE
   add constraint FK_MAY_TAKE_MAY_TAKE_CUSTOMER foreign key (SSN)
      references CUSTOMER (SSN)
go

alter table MAY_TAKE
   add constraint FK_MAY_TAKE_MAY_TAKE2_LOAN foreign key (LOANNUMBER_)
      references LOAN (LOANNUMBER_)
go

alter table OPENS
   add constraint FK_OPENS_OPENS_CUSTOMER foreign key (SSN)
      references CUSTOMER (SSN)
go

alter table OPENS
   add constraint FK_OPENS_OPENS2_ACCOUNT foreign key (ACCOUNT_NUMBER)
      references ACCOUNT (ACCOUNT_NUMBER)
go

alter table SERVES
   add constraint FK_SERVES_SERVES_BRANCH foreign key (BRANCHNUM)
      references BRANCH (BRANCHNUM)
go

alter table SERVES
   add constraint FK_SERVES_SERVES2_CUSTOMER foreign key (SSN)
      references CUSTOMER (SSN)
go


CREATE PROC BankAdd
@Bname varchar(250),
@Bcode int,
@Baddress varchar(1024),
@adminId int

as
insert into BANK(NAME,CODE,ADDRESS,AID)
values (@Bname,@Bcode,@Baddress,@adminId);
go 

CREATE PROC EmployeeSignUp
@Eid int,
@Ename varchar(250),
@Ebranchnum int,
@Eusername varchar(250),
@Epassword varchar(250)

as
insert into EMPLOYEE(EID,ENAME,BRANCHNUM,EUserName,EPassword)
values (@Eid,@Ename,@Ebranchnum,@Eusername,@Epassword)
go 

CREATE PROC BeanchAdd
@Braddress varchar(1024),
@Brnum int,
@Brcode int,
@Aid int

as
insert into BRANCH(ADDRESS,BRANCHNUM,CODE,AID)
values (@Braddress,@Brnum,@Brcode,@Aid)
go

CREATE PROC CustomerSignUp
@ssn int,
@Cusername varchar(250),
@Cpassword varchar(250)

as
Update CUSTOMER
set USER_NAME_= @Cusername ,Password= @Cpassword
where CUSTOMER.SSN = @ssn
go

CREATE PROC CustomerAdd
@ssn int,
@Cname varchar(250),
@Cphone varchar(250),
@Caddress varchar(1024),
@employeenum int

as
insert into CUSTOMER(SSN,NAME,ADDRESS,PHONE_)
values (@ssn,@Cname,@Caddress,@Cphone)

insert into DEALS_WITH(EID,SSN)
values (@employeenum,@ssn)
go 

CREATE PROC AdmainSignUp
@Aname varchar(250),
@Aid int,
@Ausername varchar(250),
@Apassword varchar(250)

as
insert into ADMIN(AID,NAME,AUserName,APassword)
values (@Aid,@Aname,@Ausername,@Apassword)
go

CREATE PROC AddCustomer
@ssn int,
@Cname varchar(250),
@Cphone varchar(250),
@Caddress varchar(1024),
@employeenum int,
@branchnum int

as
insert into CUSTOMER(SSN,NAME,ADDRESS,PHONE_)
values (@ssn,@Cname,@Caddress,@Cphone)

insert into DEALS_WITH(EID,SSN)
values (@employeenum,@ssn)

insert into SERVES(BRANCHNUM,SSN)
values (@branchnum,@ssn)
go

CREATE PROC AddAccount
@accountnum int,
@balance double precision,
@type varchar(250),
@ssn int,
@empid int,
@branchnum int


as
insert into ACCOUNT(ACCOUNT_NUMBER,BALANCE,TYPE,BRANCHNUM)
values (@accountnum,@balance,@type,@branchnum)

insert into OPENS(SSN,ACCOUNT_NUMBER)
values (@ssn,@accountnum)

insert into DEALS_WITH(EID,SSN)
values (@empid,@ssn)
go

CREATE PROC RequestLoan
@loannum int,
@amount double precision,
@type varchar(250),
@ssn int

as
insert into LOAN(LOANNUMBER_,LOANAMOUNT,LOANTYPE_)
values (@loannum,@amount,@type)

insert into MAY_TAKE(SSN,LOANNUMBER_) 
values(@ssn , @loannum)
go

/*query A*/
Select *
from BRANCH 
where BRANCH.BRANCHNUM not in (Select SERVES.BRANCHNUM from SERVES); 

/*query B*/
Select DISTINCT BRANCH.BRANCHNUM,BRANCH.ADDRESS,BRANCH.CODE,BRANCH.AID
from BRANCH,EMPLOYEE
where Branch.BranchNum not in (Select Employee.BranchNum from Employee)

/*query C*/
SELECT EMPLOYEE.EID,EMPLOYEE.ENAME,EMPLOYEE.BRANCHNUM 
from EMPLOYEE JOIN LOAN 
ON EMPLOYEE.EID =LOAN.EID 
GROUP BY EMPLOYEE.EID,EMPLOYEE.ENAME,EMPLOYEE.BRANCHNUM 
HAVING COUNT (EMPLOYEE.EID)=
( 
SELECT MAX(mycount) 
FROM ( 
SELECT EMPLOYEE.EID, COUNT(EMPLOYEE.EID) mycount 
from EMPLOYEE  JOIN LOAN 
ON EMPLOYEE.EID =LOAN.EID 
GROUP BY EMPLOYEE.EID,EMPLOYEE.ENAME,EMPLOYEE.BRANCHNUM)as MaxNumLoans
)

/*query D*/
SELECT CUSTOMER.SSN, CUSTOMER.NAME ,CUSTOMER.PHONE_,CUSTOMER.ADDRESS
FROM CUSTOMER join MAY_TAKE 
on CUSTOMER.SSN=MAY_TAKE.SSN
GROUP BY CUSTOMER.SSN, CUSTOMER.NAME ,CUSTOMER.PHONE_,CUSTOMER.ADDRESS
HAVING COUNT (CUSTOMER.SSN)=
( 
SELECT MAX(mycount) 
FROM ( 
SELECT CUSTOMER.SSN, COUNT(CUSTOMER.SSN) mycount 
FROM CUSTOMER join MAY_TAKE
on CUSTOMER.SSN=MAY_TAKE.SSN
GROUP BY CUSTOMER.SSN, CUSTOMER.NAME ,CUSTOMER.PHONE_,CUSTOMER.ADDRESS)as MaxNumLoans
)

/*query E*/
Select SSN,NAME,ADDRESS,PHONE_
from Customer
where Customer.SSN not in (Select MAY_TAKE.SSN from MAY_TAKE);

/*query F*/
SELECT CUSTOMER.SSN, CUSTOMER.NAME ,CUSTOMER.PHONE_,CUSTOMER.ADDRESS,COUNT(DEALS_WITH.EID) AS NUM_OF_EMPLOYEE
FROM CUSTOMER join DEALS_WITH on CUSTOMER.SSN=DEALS_WITH.SSN 
GROUP BY CUSTOMER.SSN ,CUSTOMER.NAME ,CUSTOMER.PHONE_,CUSTOMER.ADDRESS