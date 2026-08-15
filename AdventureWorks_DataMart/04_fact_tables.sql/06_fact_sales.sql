USE EO_AdventureWorksDW2014

GO

-- DROP THE TABLE 
IF EXISTS (
			SELECT *
			FROM SYS.tables
			WHERE NAME = 'fact_sales'
)

Drop table fact_sales

create table fact_sales
(
	 product_key     INT NOT NULL,
	 customer_key    INT NOT NULL,
	 territory_key   INT NOT NULL,
  	 order_date_key  INT NOT NULL,
     sales_order_id  VARCHAR(50) NOT NULL,
     line_number     INT NOT NULL,
     quantity        INT,
     unit_price      MONEY,
     unit_cost       MONEY,
     tax_amount      MONEY,
     freight         MONEY,
     extended_sales  MONEY,
     extened_cost    MONEY,
     created_at      DATETIME NOT NULL DEFAULT(Getdate()),

	 Constraint pk_fact_sales PRIMARY KEY CLUSTERED (sales_order_id,line_number),
	 Constraint fk_fact_sales_dim_product Foreign key (product_key) References dim_product(product_key), 
	 Constraint fk_factsales_dim_customer Foreign key (customer_key) References dim_customer(customer_key),
	 Constraint fk_factsales_dim_territory Foreign key (territory_key) References dim_territory(territory_key),
	 CONSTRAINT fk_fact_sales_dim_date FOREIGN KEY (order_date_key) REFERENCES dim_date(date_key)
)

-- create indexes 

IF EXISTS (SELECT *
           FROM   sys.indexes
           WHERE  NAME = 'fact_sales_dim_product'
                  AND object_id = Object_id('fact_sales'))
  DROP INDEX fact_sales.fact_sales_dim_product;

CREATE INDEX fact_sales_dim_product
  ON fact_sales(product_key);

IF EXISTS (
			SELECT *
			FROM sys.indexes
			WHERE NAME = 'fact_sales_dim_customer'
			And object_id = object_id('fact_sales'))
DROP INDEX fact_sales.fact_sales_dim_product

create index fact_sales_dim_customer
ON fact_sales(customer_key)

If EXISTS (
			SELECT *
			FROM sys.indexes
			Where Name = 'fact_sales_dim_territory'
			And object_id = object_id('fact_sales')
)
DROP INDEX fact_sales.fact_sales_dim_territory;

CREATE INDEX fact_sales_dim_territory
ON fact_sales(territory_key)

If EXISTS (
			SELECT *
			FROM sys.indexes
			Where Name = 'fact_sales_dim_date'
			And object_id = object_id('fact_sales')
)
DROP INDEX fact_sales.fact_sales_dim_date;

CREATE INDEX fact_sales_dim_date
ON fact_sales(order_date_key)

