USE EO_AdventureWorksDW2014

go 

-- dropping the foreign keys
IF EXISTS (SELECT *
           FROM   sys.foreign_keys
           WHERE  NAME = 'fk_fact_sales_dim_product'
                  AND parent_object_id = Object_id('fact_sales'))
  ALTER TABLE fact_sales
    DROP CONSTRAINT fk_fact_sales_dim_product;


-- Drop and Create the Dim product
IF EXISTS (SELECT *
           FROM   sys.objects
           WHERE  NAME = 'dim_product'
                  AND type = 'U')
  DROP TABLE dim_product

  go

  CREATE TABLE dim_product
  (
     product_key         INT NOT NULL IDENTITY(1, 1),-- surrogate key
     product_id          INT NOT NULL,--alternate key, business key
     product_name        NVARCHAR(50),
     Product_description NVARCHAR(400),
     product_subcategory NVARCHAR(50),
     product_category    NVARCHAR(50),
     color               NVARCHAR(15),
     model_name          NVARCHAR(50),
     reorder_point       SMALLINT,
     standard_cost       MONEY,

     -- Metadata
     source_system_code  TINYINT NOT NULL,

     -- SCD
     start_date          DATETIME NOT NULL DEFAULT (Getdate()),
     end_date            DATETIME,
     is_current          TINYINT NOT NULL DEFAULT (1),
     
	 CONSTRAINT pk_dim_product PRIMARY KEY CLUSTERED (product_key)
  );



-- Insert Unkown Record
SET Identity_insert dim_product On

Insert Into dim_product (product_key,product_id,product_name,Product_description, product_subcategory,product_category,color,model_name,reorder_point,standard_cost,source_system_code,start_date,end_date,is_current)
Values(0,0,'unknown','unknown','unknown','unknown','unknown','unknown',0,0,0,'1900-01-10',null,1)

SET IDENTITY_INSERT dim_product off



-- create foreign key
IF EXISTS (SELECT *
           FROM   sys.tables
           WHERE  NAME = 'fact_sales')
  ALTER TABLE fact_sales
    ADD CONSTRAINT fk_fact_sales_dim_product FOREIGN KEY (product_key)
    REFERENCES
    dim_product(product_key);

-- create indexes
  DROP INDEX IF EXISTS dim_product_product_id ON dim_product;

CREATE INDEX dim_product_product_id
  ON dim_product(product_id);


  DROP INDEX IF EXISTS dim_product_product_category ON dim_product;

CREATE INDEX dim_prodct_product_category
  ON dim_product(product_category);
