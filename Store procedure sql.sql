DELIMITER //

CREATE PROCEDURE GHAR()
BEGIN
    DROP TABLE IF EXISTS Builder;

    CREATE TABLE Builder(
        Builder_id INT,
        Builder_name VARCHAR(100),
        style VARCHAR(100),
        speciallity VARCHAR(100),
        price INT
    );

    SELECT 'Builder Table Created Successfully' AS message;
END //

DELIMITER ;
Call GHAR();
select * from Builder;
Delimiter //
create procedure add_data_into_Builder(IN Builder_id INT,
        IN Builder_name VARCHAR(100),
        IN style VARCHAR(100),
        IN speciallity VARCHAR(100),
        IN price INT)
BEGIN 
	DROP PROCEDURE IF EXISTS add_data_into_Builder;
	INSERT INTO Builder values(Builder_id,
        Builder_name,
        style,
        speciallity,
        price);
END //
delimiter ;
-- call add_data_into_Builder(116, 'Ysewanti', 'small', 'Cheap',4500000);
select * from Builder;
-- Create a stored procedure to fetch all employees from a specific department.
-- ➤ Use IN parameter for department name.
DELIMITER // 
Create procedure fetch_style_data(IN stylist varchar(100))
BEGIN 
	SELECT * FROM Builder
    where style  = stylist;
END //
DELIMITER ;
-- Call fetch_style_data('High Rise');
-- Create a procedure to update salary by employee ID.
-- ➤ Use IN parameters for emp_id and new_salary.
DELIMITER //
create procedure update_price(IN keemat int,IN B_id int )
begin
	UPDATE Builder
    set price = keemat
    where Builder_id = b_id;
END //
DELIMITER //
SET SQL_SAFE_UPDATES = 0;
-- Call update_price(2500000,113);	
create procedure modify_id(IN b_id int)
begin 
	update Builder
	set Builder_id = b_id
    where Builder_id = b_id;
end //
delimiter ;
delimiter // 
create procedure  get_max_price(out maximum_price int)
begin
	select max(price) into maximum_price from Builder;
end //   
delimiter ;
 
set @total = 0;
call  get_max_price(@total);
select @total as highest_price;
DELIMITER //
create procedure  get_min_price(out minmum_price int)
begin
	select min(price) into minmum_price from Builder;
end // 
delimiter ;
 
SET @Lowest_price = 0;
call get_min_price(@Lowest_price);
select @Lowest_price
delimiter // 
create procedure get_service_and_price_by_id(in builder_id int, out bishesta varchar(100), out keemat int)
begin
	select speciallity, price into bishesta, keemat from Builder
    where Builder_id  = builder_id;
end //
delimiter ;
set @bishesta = ' ';
set @keemat = 0;
call get_service_and_price_by_id(111,@bishesta,@keemat);
select @bishesta as speciallity ,@keemat as price;

-- Create a procedure to display all employees with salary greater than a given value.

SELECT * FROM Builder;
delimiter //
CREATE PROCEDURE fet_greater_salary_info(IN SALARY INT, OUT NAMES_OF_BUILDER VARCHAR (100))
Begin
	 select builder_name into NAMES_OF_BUILDER FROM builder
     where price > SALARY;
	end//
delimiter ;
SET @NAMES_OF_BUILDER =' ';
call  fet_greater_salary_info(4500000,@NAMES_OF_BUILDER);
select @NAMES_OF_BUILDER as Builder_name ;
-- Create a stored procedure that accepts a Builder ID (IN) and returns the Builder's Style (OUT).
-- SHOW DATABASES;
-- SELECT DATABASE();
-- USE new_schema;

delimiter //
create procedure  get_styles(IN Code int, out Builder_style varchar(100))
begin
	select style into Builder_style from Builder
    where Builder_id = Code;
end 
delimiter ;
set @stylist_builder = ' ';
call  get_styles(111,@stylist_builder);
select @stylist_builder ;
-- Create a procedure that accepts Builder ID and new price (both IN) and updates the price for that builder.
Delimiter //
create procedure accepts_Builder_ID_new_price(IN B_id varchar(100), IN new_price INT)
begin
	update Builder
    set price = new_price
    where Builder_id = B_id;
end //

delimiter ;
SET SQL_SAFE_UPDATES = 0;
call accepts_Builder_ID_new_price(112,400000);
select * from Builder 
where Builder_id = 112;
-- Create a procedure that accepts Builder ID (IN), updates their price by increasing it 10%, and returns the updated price (OUT).
delimiter // 

create procedure tried_first_time(in B_ID INT, OUT Updated_price int)
begin
	select price into Updated_price From Builder;
    update Builder
    set price = price * 1.10
    where Builder_id = B_ID;
end //

delimiter ;
    
set @update_kiya_price = 0;
call tried_first_time(111,300000);
select @update_kiya_price ;
delimiter // 
create procedure check_price_level(IN b_id int, out Price_level int)
begin 
     declare current_price int;
	 select price into current_price 
     from Builder
     where Builder_id = b_id;
	 if current_price > 500000 THEN
		SET Price_level = 'High';
	else
		set Price_level = 'Low';
	end if;
end //
delimiter ;

set @level = '';
call check_price_level(112,@level);
SELECT @level AS Price_Category;
