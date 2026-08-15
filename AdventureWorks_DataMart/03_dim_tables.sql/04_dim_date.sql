USE EO_AdventureWorksDW2014

GO 

-- DROP THE FKS
IF EXISTS (SELECT *
		   FROM sys.foreign_keys
		   WHERE Name = 'fk_fact_sales_dim_date'
		   And parent_object_id = object_id('fact_sales'))

Alter table fact_sales
Drop constraint fk_fact_sales_dim_date ;

-- DROP AND CREATE THE DIM DATE Table
IF EXISTS (SELECT * 
		   FROM sys.tables
		   Where name = 'dim_date'
		   And Type = 'U')

Drop table dim_date

Create table dim_date
(
	 date_key            INT NOT NULL,
     full_date           DATE NOT NULL,
     calendar_year       INT NOT NULL,
     calendar_quarter    INT NOT NULL,
     calendar_month_num  INT NOT NULL,
     calendar_month_name NVARCHAR(15) NOT NULL

     CONSTRAINT pk_dim_date PRIMARY KEY CLUSTERED (date_key)
  ); 
