create database bt3;
use bt3;
delimiter //
drop procedure if exists calculatepayment //
create procedure calculatepayment(
    in p_total_cost decimal(18,2),
    in p_patient_type varchar(10),
    out p_amount_to_pay decimal(18,2),
    out p_message varchar(100)
)
begin
    if p_total_cost < 0 then
        set p_amount_to_pay = 0;
        set p_message = 'Lỗi: Chi phí không hợp lệ';
    else
        if p_patient_type = 'BHYT' then
            set p_amount_to_pay = p_total_cost * 0.2;
        elseif p_patient_type = 'VIP' then
            set p_amount_to_pay = p_total_cost * 0.9;
        elseif p_patient_type = 'THUONG' then
            set p_amount_to_pay = p_total_cost;
        else
            set p_amount_to_pay = 0;
            set p_message = 'Lỗi: Loại bệnh nhân không hợp lệ';
        end if;

        set p_message = 'Đã tính toán xong';
    end if;
end //
delimiter ;
call calculatepayment(1000000, 'BHYT', @money, @msg);
select 'BHYT' as case_test, @money as amount_to_pay, @msg as message;
call calculatepayment(1000000, 'VIP', @money, @msg);
select 'VIP' as case_test, @money as amount_to_pay, @msg as message;
call calculatepayment(1000000, 'THUONG', @money, @msg);
select 'THUONG' as case_test, @money as amount_to_pay, @msg as message;
call calculatepayment(-500000, 'VIP', @money, @msg);
select 'NEGATIVE_COST' as case_test, @money as amount_to_pay, @msg as message;