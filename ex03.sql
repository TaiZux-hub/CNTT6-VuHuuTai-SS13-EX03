USE RikkeiClinicDB;

create table changePrice (
	changePrice_id int primary key auto_increment,
     medicine_id int,
     old_price decimal(10, 2),
     new_price decimal(10, 2),
     status varchar(20),
     differ_price decimal(10, 2),
     change_at timestamp default current_timestamp
);
delimiter //

create trigger changePrice
before update on Medicines
for each row
begin
	if new.price <= 0 then
    signal sqlstate '45000' set message_text = 'Giá cả không hợp lệ!';
    end if;
    if new.price > old.price then
		insert into changePrice (
			medicine_id,
            old_price,
            new_price,
            status,
            differ_price
		) values
        (
			old.medicine_id,
            old.price,
            New.price,
            'TANG GIA',
            new.price - old.price
        );
	end if;
    
        if new.price < old.price then
		insert into changePrice (
			medicine_id,
            old_price,
            new_price,
            status,
            differ_price
		) values
        (
			old.medicine_id,
            old.price,
            New.price,
            'Giam GIA',
            old.price - new.price
        );
	end if;
end //
delimiter ;

UPDATE Medicines
SET price = 15000
WHERE medicine_id = '2';

SELECT * FROM changePrice ;



