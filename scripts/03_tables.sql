-- el code da bi3ml sequences and tables creation le temporary user esmo user1 haytms7 once en hamza basha ykhls shoghlo
create sequence CUSTOMERS_SEQ start with 1 increment by 1 nocache;
create sequence PRODUCTS_SEQ start with 1 increment by 1 nocache;
create sequence PURCHASES_SEQ start with 1 increment by 1 nocache;
create sequence PURCHASES_LOG_SEQ start with 1 increment by 1 nocache;

create table Products (
    ProductID number constraint pk_products primary key,
    Name varchar2(40) not null,
    Category varchar2(30) not null,
    Price number(10,2) not null constraint ck_products_price check (Price > 0),
    StockQuantity number not null constraint ck_products_stock check (StockQuantity >= 0)
);

create table Customers (
    CustomerID number constraint pk_customers primary key,
    Name varchar2(100) not null,
    Phone varchar2(20) not null constraint uq_customers_phone unique
);

create table Purchases (
    PurchaseID number constraint pk_purchases primary key,
    ProductID number not null constraint fk_purchases_product references Products(ProductID),
    CustomerID number not null constraint fk_purchases_customer references Customers(CustomerID),
    PurchaseDate date not null,
    Quantity number not null constraint ck_purchases_quantity check (Quantity > 0),
    Total number(10,2) not null constraint ck_purchases_total check (Total > 0)
);

create table Purchases_LOG (
    LogID number constraint pk_purchases_log primary key,
    PurchaseID number not null,
    ActionType varchar2(10) not null constraint ck_purchases_log_action check (ActionType in ('INSERT', 'UPDATE')),
    ActionTime timestamp default systimestamp not null
);


select table_name from user_tables order by table_name;
select sequence_name from user_sequences order by sequence_name;
select table_name, constraint_name, constraint_type from user_constraints order by table_name, constraint_name;
