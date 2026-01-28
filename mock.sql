create table customers(
customer_id int primary key, first_name varchar, last_name varchar, date_of_birth date, gender varchar, contact_number bigint, email varchar unique,
address	varchar, aadhaar_number bigint, pan_number varchar
);

create table agents ( agent_id int primary key not null, first_name varchar, last_name varchar, contact_number bigint unique,email varchar not null unique,
commission_rate float 
);

create table policies(policy_Id int primary key, policy_type varchar check (policy_type in ('Auto', 'Health', 'Life', 'auto', 'health', 'life')),
coverage_amount	int, premium_amount int, start_date date, end_date date, customer_id	int references customers(customer_id), agent_id int
references agents(agent_id), approved_by varchar
);

create table payments ( payment_uuid varchar primary key, payment_date date, amount int, payment_method varchar, policy_id int
references policies(policy_id)
);

create table claims( claim_id int primary key not null, claim_date date, amount_claimed int, status varchar, policy_id int
references policies(policy_id),
approved_by varchar
);

copy customers from 'D:\mock\New folder\customer.csv' delimiter ',' csv header;

copy agents from 'D:\mock\New folder\mock5.csv' delimiter ',' csv header;

copy policies from 'D:\mock\New folder\mock4.csv' delimiter ',' csv header;

copy payments from 'D:\mock\New folder\payment.csv' delimiter ',' csv header;

copy claims from 'D:\mock\New folder\claims.csv' delimiter ',' csv header;

select first_name||' '|| last_name as fullname, count(policy_type) total_policy from customers c
join policies p on p.customer_id = c.customer_id
group by fullname

select policy_type, sum(premium_amount) from policies group by policy_type

select p.customer_id, first_name||' '||last_name as fullname, sum(premium_amount) total_premium_paid from customers c 
join policies p on p.customer_id = c.customer_id
group by fullname, p.customer_id order by customer_id

select first_name||' '||last_name fullname, count(policy_id) total_policy_sold from agents a join policies p on p.agent_id = a.agent_id 
group by fullname

select p.policy_id, sum(amount_claimed) total_amount_claimed from policies p join claims c on c.policy_id = p.policy_id
group by p.policy_id order by p.policy_id

select p.policy_id, status from claims c join policies p on p.policy_id = c.policy_id where status = 'Approved' order by policy_id

select p.policy_id, sum(amount) total_amount_received from policies p join payments pm on p.policy_id = pm.policy_id
group by p.policy_id order by policy_id


select  c.customer_id, first_name||' '||last_name fullname, p.policy_id from customers c left join policies p
on c.customer_id = p.customer_id

select policy_type, round(avg(premium_amount), 2) from policies group by policy_type

select first_name||' '||last_name fullname, sum(premium_amount * commission_rate / 100) as total_commission_amount
from policies p join agents a on a.agent_id = p.agent_id group by fullname






