USE session_09;

	DELiMITER $$
	CREATE PROCEDURE GetCustomerByPhone(in PhoneNumber_IN varchar(50))
	BEGIN
		  SELECT CustomerID,FullName,DateOfBirth,Address,Email
		  FROM Customers
		  WHERE PhoneNumber = PhoneNumber_IN;
	END $$ 
	DELiMITER ;


   DELIMITER $$ 
   CREATE PROCEDURE GetTotalBalance( IN CustomerID_IN INT ,
									OUT Account_balance DECIMAL(15,2))
	BEGIN 
          SELECT SUM(Balance)
          INTO  Account_balance 
          FROM Accounts 
		  WHERE CustomerID = CustomerID_IN;
    END $$
  DELIMITER ;
  
  
  DELIMITER $$
  CREATE PROCEDURE IncreaseEmployeeSalary(
										INOUT E_salary DECIMAL(10,2),
                                        IN E_EmployeeID INT
                                        )
	BEGIN 
      SELECT Salary
      INTO E_salary
      FROM Employees
      WHERE EmployeeID = E_EmployeeID;
	  SET E_salary = E_salary * 1.1;
      UPDATE  Employees
      SET Salary = E_salary
      WHERE EmployeeID = E_EmployeeID ;
	END $$
    DELIMITER ;
				

-- Gọi GetCustomerByPhone: Sử dụng CALL với số điện thoại '0901234567' để xem thông tin khách hàng
Call  GetCustomerByPhone('0901234567');
-- Gọi GetTotalBalance: Dùng CALL với CustomerID = 1 và một biến session (@total_balance) để nhận giá trị trả về. Sau đó, sử dụng SELECT @total_balance; để hiển thị kết quả
CALL  GetTotalBalance(1,@total_balance);
  select @total_balance ;
  -- Gọi IncreaseEmployeeSalary: Truy vấn mức lương hiện tại của nhân viên có EmployeeID = 4 và gán vào một biến session. Sau đó, dùng CALL để thực thi thủ tục với biến đó và hiển thị mức lương mới
CALL IncreaseEmployeeSalary(@salary, 4);
SELECT @salary;

-- Sử dụng DROP PROCEDURE IF EXISTS để xóa tất cả các thủ tục đã tạo, đảm bảo rằng mã nguồn có thể chạy lại mà không gặp lỗi.
DROP PROCEDURE IF EXISTS GetCustomerByPhone;
DROP PROCEDURE IF EXISTS GetTotalBalance;
DROP PROCEDURE IF EXISTS IncreaseEmployeeSalary;