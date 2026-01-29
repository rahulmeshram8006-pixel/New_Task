-- Query 1
-- Show customer name and how many policies each customer has taken.

-- select concat(first_name,' ',last_name), policy_id from customers c join policies p on c.customer_id = p.policy_id

-- Query 2
-- Show the total premium amount collected from all policies.

-- select sum (premium_amount) as total_premium from policies 

-- Query 3
-- Show customer name and total premium amount paid by each customer.

-- select concat(first_name,' ',last_name), premium_amount from customers c join policies p on c.customer_id = p.policy_id

-- Query 4
-- Show agent name and how many policies each agent has sold.

-- select concat(first_name,' ',last_name), count(policy_id) as policy_sold from agents a join policies p on a.agent_id= p.agent_id
-- group by first_name, last_name

-- Query 5
-- Show policy id and total claim amount for each policy.

-- select p.policy_id, sum(amount_claimed) as total_claim_amount from policies p join claims c on p.policy_id = c.claim_id 
-- group by p.policy_id

-- Query 6
-- Show policy id and claim status where the claim is Approved.

-- select p.policy_id, status from policies p join claims c on p.policy_id = c.claim_id
-- where status= 'Approved'

-- Query 7
-- Show policy id and total payment amount received for each policy.

-- select p.policy_id, sum(amount) as total_payments from policies p join payments pa on p.policy_id = pa.policy_id
-- group by p.policy_id

-- Query 8
-- Show all customers and their policy ids. Also include customers who have not taken any
-- policy.

-- select policy_id, c.customer_id, concat(first_name,' ',last_name) as full_name from customers c left join policies p on c.customer_id= p.customer_id

-- Query 9
-- Show policy type and average premium amount for each policy type.

-- select policy_type, round(avg(premium_amount),2) as avg_premium from policies group by policy_type

-- Query 10
-- Show agent name and total commission earned by each agent.
-- Commission = premium_amount × commission_rate / 100

-- select concat(first_name,' ',last_name), sum(premium_amount * commission_rate/100) as total_commission
-- from agents a join policies p on a.agent_id = p.agent_id group by first_name, last_name


