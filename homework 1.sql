use kimtay;
/*Question-1*/
select cust_id, first_name, last_name, balance from customer;
/*Question-2*/
select * from item;
/*Question-3*/
select last_name from customer where cust_id=125;
/*Question-4*/
select last_name from customer where city="Cody";
/*Question-5*/
select first_name,last_name, balance,credit_limit from customer where balance>credit_limit;
/*Question-6*/
select description from item where location='B' and on_hand>15;
/*Question-7*/
select description from item where location='B' or on_hand>15;
/*Question-8*/
select description from item where location !='B';
/*Question-9*/
select cust_id, first_name, last_name, balance from customer where balance between 125 and 250;
select cust_id, first_name, last_name, balance from customer where balance>=125 and balance<=250;
/*Question-10*/
select cust_id,first_name,last_name, (credit_limit-balance) as Available_Credit from customer;
/*Question-11*/
select cust_id, first_name, last_name,(credit_limit-balance) as Available_Credit from customer where 
(credit_limit-balance)>=400;
/*Question-12*/
select cust_id, first_name, last_name, address from customer where address like '%Rock%';
/*Question-13*/
select cust_id, first_name, last_name, credit_limit from customer where credit_limit in (500,750,1000);
/*Question-14*/
select cust_id,first_name, last_name, balance from customer order by balance asc;
/*Question-15*/
select cust_id, first_name,last_name,credit_limit from customer order by credit_limit desc, last_name asc;
/*Question-16*/
select count(item_id) from item where category='Dog';
/*Question-17*/
select count(cust_id) as Total_Customers, sum(balance) as Total_Balance
from Customer;
/*Question-18*/
select sum(balance), avg(balance), max(balance), min(balance) from customer;
/*Question-19*/
select i.cust_id 
from invoices i
join customer c
on c.cust_id=i.cust_id;

/*Question-20*/
SELECT cust_id,
COUNT(*) AS invoice_count
FROM invoices
GROUP BY cust_id;

/*Question-21*/
select count(distinct(cust_id)) from invoices;


/*Question-22*/
select cust_id, first_name, last_name, balance from customer 
where balance> (select avg(balance) from customer);

/*Question-23*/
select s.rep_id, avg(balance) as AvgCustomerBalance
from Customer c
join sales_rep s
on c.rep_id=s.rep_id
group by s.rep_id
having avg(balance)>100;

/*Question-24*/
select credit_limit, count(cust_id) as NumberofCustomer
 from customer 
 group by credit_limit
 having count(cust_id)>2;
 
 /*Question-25*/
 select credit_limit, count(cust_id) as NumberofCustomers
 from sales_rep s
 join customer c
 on c.rep_id=s.rep_id
 where s.rep_id='05'
 group by c.credit_limit
 having count(c.cust_id)<2;
 
 /*Question-26*/
 select count(concat(first_name, last_name)) as NumberofCustomer
 from customer
 where address is null;
 
 /*Question-27*/
 select item_id, description 
 from item 
 where category in ('Dog','Cat')
 and description like '%small%';
 
 /*Question-28*/
 select item_id, description, price*0.9 as DISCOUNTED_PRICE
 from item;
 
 /*Question-29*/
 select item_id, description, price 
 from item
 where price=(select min(price) from item);
 
 /*Question-30*/
 select cust_id, first_name, last_name from customer 
 where first_name like 'S%';