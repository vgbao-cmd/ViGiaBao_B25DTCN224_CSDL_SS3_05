/*
1. 
* Quantity âm hoặc = 0 : Không cho insert/update trực tiếp
* Add trùng sản phẩm
Nếu sản phẩm đã tồn tại trong giỏ:
Không insert mới
Mà UPDATE tăng số lượng

*/

-- ADD TO CART
UPDATE CART_ITEMS
SET Quantity = Quantity + @Quantity
WHERE UserID = @UserID AND ProductID = @ProductID;

INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
SELECT @UserID, @ProductID, @Quantity
WHERE NOT EXISTS (
    SELECT 1 FROM CART_ITEMS
    WHERE UserID = @UserID AND ProductID = @ProductID
);

-- VIEW CART
SELECT *
FROM CART_ITEMS
WHERE UserID = @UserID;

-- UPDATE QUANTITY
UPDATE CART_ITEMS
SET Quantity = @Quantity
WHERE UserID = @UserID AND ProductID = @ProductID;

-- REMOVE ITEM
DELETE FROM CART_ITEMS
WHERE UserID = @UserID AND ProductID = @ProductID;