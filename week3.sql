select * 
from dataset;

# Revenue generated from each product
Select product, sum(TotalPrice) as Revenue
from dataset
group by product;

# Highest revenue generating customer
select CustomerID, sum(TotalPrice) as Revenue
from dataset
group by CustomerID
order by Revenue desc
limit 10;

# Getting orders from the year 2025
select * 
from dataset
where Date like '2025%'
order by Date;

# Total orders in the dataset
select count(OrderID)
from dataset;

#average unit price
select avg(UnitPrice) as AverageUnitPrice
from dataset;

# revenue generated from each payment method
select paymentmethod, sum(TotalPrice) as TotalPrice
from dataset
group by paymentmethod 
order by TotalPrice desc;


# OrderStatus count
select OrderStatus, count(orderstatus)
from dataset
group by orderstatus;

# Revenue generated from each referral source greater than 260000
select ReferralSource, sum(TotalPrice) as ReferralRevenue
from dataset
group by ReferralSource
having ReferralRevenue >260000;

