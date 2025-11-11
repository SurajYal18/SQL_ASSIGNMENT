--1. Write a query to Display the product details 
--(product_class_code, product_id, product_desc, product_price,) 
--as per the following criteria and sort them in descending order of category: 
--a. If the category is 2050, increase the price by 2000 b. If the category is 2051,
-- increase the price by 500 c. If the category is 2052, increase the price by 600.
-- Hint: Use case statement. no permanent change in table required.
-- (60 ROWS) [NOTE: PRODUCT TABLE]
select PRODUCT_ID,PRODUCT_CLASS_CODE,PRODUCT_DESC,PRODUCT_PRICE,
CASE
	when PRODUCT_CLASS_CODE=2050 then PRODUCT_PRICE+2000
	when PRODUCT_CLASS_CODE=2051 then PRODUCT_PRICE+500
	when PRODUCT_CLASS_CODE=2052 then PRODUCT_PRICE+600
end as new_price
from PRODUCT
ORDER by PRODUCT_CLASS_CODE desc;



--2. Write a query to display (product_class_desc, product_id, product_desc, product_quantity_avail )
-- and Show inventory status of products as below as per their available quantity: 
--a. For Electronics and Computer categories, if available quantity is <= 10, 
--show 'Low stock', 11 <= qty <= 30, show 'In stock', >= 31, show 'Enough stock' 
--b. For Stationery and Clothes categories, if qty <= 20, show 'Low stock', 21 <= qty <= 80, 
--show 'In stock', >= 81, show 'Enough stock' c. Rest of the categories, if qty <= 15 – 'Low Stock', 
--16 <= qty <= 50 – 'In Stock', >= 51 – 'Enough stock' For all categories, if available quantity is 0, 
--show 'Out of stock'. Hint: Use case statement. (60 ROWS) [NOTE: TABLES TO BE USED – product, product_class]
select pc.product_class_desc,p.product_id,p.product_desc,p.product_quantity_avail,
    case
        when p.product_quantity_avail = 0 then 'out of stock'

        
        when lower(pc.product_class_desc) in ('electronics','computer')
             and p.product_quantity_avail <= 10 then 'low stock'
        when lower(pc.product_class_desc) in ('electronics','computer')
             and p.product_quantity_avail between 11 and 30 then 'in stock'
        when lower(pc.product_class_desc) in ('electronics','computer')
             and p.product_quantity_avail >= 31 then 'enough stock'

        
        when lower(pc.product_class_desc) in ('stationery','clothes')
             and p.product_quantity_avail <= 20 then 'low stock'
        when lower(pc.product_class_desc) in ('stationery','clothes')
             and p.product_quantity_avail between 21 and 80 then 'in stock'
        when lower(pc.product_class_desc) in ('stationery','clothes')
             and p.product_quantity_avail >= 81 then 'enough stock'

       
        when p.product_quantity_avail <= 15 then 'low stock'
        when p.product_quantity_avail between 16 and 50 then 'in stock'
        else 'enough stock'
    end as inventory_status
from product p
join product_class pc
  on pc.product_class_code = p.product_class_code
order by pc.product_class_desc, p.product_id;

-- 3. Write a query to Show the count of cities in all countries other than USA & MALAYSIA, 
--with more than 1 city, in the descending order of CITIES. (2 rows) [NOTE: ADDRESS TABLE, Do not use Distinct]
select country,count(city) as city_count
from address
where lower(country) not in ('usa', 'malaysia')
group by country
having count(city) > 1
order by city_count desc;

--4. Write a query to display the customer_id,customer full name ,city,pincode,and order details
--(order id, product class desc, product desc, subtotal(product_quantity * product_price))
-- for orders shipped to cities whose pin codes do not have any 0s in them.
-- Sort the output on customer name and subtotal. (52 ROWS)
-- [NOTE: TABLE TO BE USED - online_customer, address, order_header, order_items, product, product_class]
SELECT oc.CUSTOMER_ID as customer_id,(oc.CUSTOMER_FNAME || ' ' || oc.CUSTOMER_LNAME)as customer_full_name,
 a.CITY as city,a.PINCODE as pincode,oh.ORDER_ID as order_id,pc.PRODUCT_CLASS_DESC as product_class_desc,
p.PRODUCT_DESC as product_desc,(oi.PRODUCT_QUANTITY * p.PRODUCT_PRICE) as subtotal
FROM ORDER_HEADER oh
JOIN ONLINE_CUSTOMER oc on oc.CUSTOMER_ID = oh.CUSTOMER_ID
JOIN ADDRESS a on a.ADDRESS_ID    = oc.ADDRESS_ID
JOIN ORDER_ITEMS oi on oi.ORDER_ID     = oh.ORDER_ID
JOIN PRODUCT p on p.PRODUCT_ID    = oi.PRODUCT_ID
JOIN PRODUCT_CLASS pc on pc.PRODUCT_CLASS_CODE = p.PRODUCT_CLASS_CODE
WHERE CAST(a.PINCODE AS TEXT) NOT LIKE '%0%'
ORDER BY customer_full_name, subtotal;



-- 5. Write a Query to display product id,product description,totalquantity(sum(product quantity)
-- for an item which has been bought maximum no. of times (Quantity Wise) along with product id 201.
-- (USE SUB-QUERY) (1 ROW) [NOTE: ORDER_ITEMS TABLE, PRODUCT TABLE]
select p.PRODUCT_ID,p.PRODUCT_DESC,sum(oi.PRODUCT_QUANTITY) as totalquantity
from PRODUCT p
join order_items oi
on oi.PRODUCT_ID=p.PRODUCT_ID
where p.PRODUCT_ID in(
201,(select oi2.PRODUCT_ID
from ORDER_ITEMS oi2
GROUP by oi2.PRODUCT_ID
order by sum(oi2.PRODUCT_QUANTITY) DESC
limit 1)
)
GROUP by p.PRODUCT_ID,p.PRODUCT_DESC

--6. Write a query to display the customer_id,customer name, email and 
--order details (order id, product desc,product qty, subtotal
--(product_quantity * product_price)) for all customers even if 
--they have not ordered any item.(225 ROWS) 
--[NOTE: TABLE TO BE USED - online_customer, order_header, order_items, product]
SELECT oc.CUSTOMER_ID,oc.CUSTOMER_FNAME || ' ' || oc.CUSTOMER_LNAME as customer_full_name,
oc.CUSTOMER_EMAIL,oi.ORDER_ID,p.PRODUCT_DESC,oi.PRODUCT_QUANTITY,
(oi.PRODUCT_QUANTITY*p.PRODUCT_PRICE) as subtotal
from ONLINE_CUSTOMER as oc 
left join ORDER_HEADER oh on oh.CUSTOMER_ID=oc.CUSTOMER_ID
left join ORDER_ITEMS oi on oi.ORDER_ID=oh.ORDER_ID
left join PRODUCT p on p.PRODUCT_ID=oi.PRODUCT_ID
order by oc.CUSTOMER_ID,oh.ORDER_ID,p.PRODUCT_ID;

--7. Write a query to display carton id, (len*width*height) as carton_vol and identify the optimum carton 
--(carton with the least volume whose volume is greater than the total volume of all items (len * width * height * product_quantity)) 
-- for a given order whose order id is 10006, Assume all items of an order are packed into one single carton (box). (1 ROW) [NOTE: CARTON TABLE]
with order_total_volume as(
SELECT sum(p.len*p.width*p.height*oi.PRODUCT_QUANTITY) as
total_vol
from ORDER_ITEMS oi
join PRODUCT p
on p.PRODUCT_ID=oi.PRODUCT_ID
where oi.ORDER_ID=10006
)
SELECT c.CARTON_ID,(c.LEN*c.WIDTH*c.HEIGHT) as carton_vol
from CARTON c,order_total_volume otv
where (c.LEN*c.WIDTH*c.HEIGHT)>otv.total_vol
ORDER by carton_vol ASC
LIMIT 1;

-- 8. Write a query to display details (customer id,customer fullname,order id,product quantity) of customers who bought more than ten 
--(i.e. total order qty) products per shipped order. (11 ROWS) [NOTE: TABLES TO BE USED - online_customer, order_header, order_items,]
SELECT c.CUSTOMER_ID,c.CUSTOMER_FNAME || ' ' ||c.CUSTOMER_LNAME as Customer_Fullname,
oh.ORDER_ID,sum(oi.PRODUCT_QUANTITY) as total_order_quantity
from ONLINE_CUSTOMER as c
join ORDER_HEADER as oh on c.CUSTOMER_ID=oh.CUSTOMER_ID
join ORDER_ITEMS as oi on oh.ORDER_ID=oi.ORDER_ID
where oh.ORDER_STATUS='Shipped'
GROUP by c.CUSTOMER_ID,c.CUSTOMER_FNAME,c.CUSTOMER_LNAME,oh.ORDER_ID
HAVING sum(oi.PRODUCT_QUANTITY)>10
order by Customer_Fullname,oh.ORDER_ID;

--9. Write a query to display the order_id, customer id and customer full name of customers along with (product_quantity) 
--as total quantity of products shipped for order ids > 10060. 
--(6 ROWS) [NOTE: TABLES TO BE USED - online_customer, order_header, order_items]
select oh.ORDER_ID,c.CUSTOMER_ID,c.CUSTOMER_FNAME || ' '||c.CUSTOMER_LNAME as customer_full_name,
sum(oi.PRODUCT_QUANTITY) as total_quantity
from ORDER_HEADER oh
join ONLINE_CUSTOMER c on c.CUSTOMER_ID=oh.CUSTOMER_ID
join ORDER_ITEMS oi on oi.ORDER_ID=oh.ORDER_ID
where oh.ORDER_ID>10060
AND oh.ORDER_STATUS='Shipped'
GROUP by oh.ORDER_ID,c.CUSTOMER_ID,c.CUSTOMER_FNAME,c.CUSTOMER_LNAME
ORDER by oh.order_id;

--10. Write a query to display product class description ,total quantity (sum(product_quantity),
--Total value (product_quantity * product price) and show which class of products have been 
--shipped highest(Quantity) to countries outside India other than USA? Also show the total value of those items. 
--(1 ROWS)[NOTE:PRODUCT TABLE,ADDRESS TABLE,ONLINE_CUSTOMER TABLE,ORDER_HEADER TABLE,ORDER_ITEMS TABLE,PRODUCT_CLASS TABLE]
WITH class_totals AS (
  SELECT pc.PRODUCT_CLASS_DESC as product_class_desc,
    SUM(oi.PRODUCT_QUANTITY) as total_quantity,
    SUM(oi.PRODUCT_QUANTITY * p.PRODUCT_PRICE) as total_value
  FROM ORDER_HEADER oh
  JOIN ONLINE_CUSTOMER oc  on oc.CUSTOMER_ID   = oh.CUSTOMER_ID
  JOIN ADDRESS a           on a.ADDRESS_ID     = oc.ADDRESS_ID
  JOIN ORDER_ITEMS oi      on oi.ORDER_ID      = oh.ORDER_ID
  JOIN PRODUCT p           on p.PRODUCT_ID     = oi.PRODUCT_ID
  JOIN PRODUCT_CLASS pc    on pc.PRODUCT_CLASS_CODE = p.PRODUCT_CLASS_CODE
  WHERE oh.ORDER_STATUS = 'Shipped'
    AND UPPER(a.COUNTRY) NOT IN ('INDIA', 'USA')
  GROUP BY pc.PRODUCT_CLASS_DESC
)
SELECT product_class_desc,total_quantity,total_value
FROM class_totals
ORDER BY total_quantity DESC
LIMIT 1;
