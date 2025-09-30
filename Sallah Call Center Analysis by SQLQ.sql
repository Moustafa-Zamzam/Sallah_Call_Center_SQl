--1. Retrieve all records related to the agent named "Rania".
select * from Sallah where Agent_Name='Rania';

--2. Display the number of calls offered for each day.
select day(Date) as Day_of_Month ,sum(Calls_offered) as Total_Calls from Sallah group by Date;

--3. List all unique agent names.
select distinct Agent_Name from Sallah;

--4. Calculate the average ASA (Average Speed of Answer).
select avg(ASA) as Avg_ASA from Sallah;

--5. Sort the data by the number of abandoned calls in descending order.
select * from Sallah order by Calls_Abandon desc;

--6. Calculate the total forecasted calls and total offered calls for the month of February.
select datename(month,Date) as Month_Name,sum(Forecasted_Calls)as Total_Forecasted_calls,sum(Calls_Offered)as Total_Offered_calls from Sallah
group by datename(month,Date)  having datename(month,Date)  = 'February';

--For each agent, calculate the call handling rate as a percentage of handled calls to offered calls.

Select  agent_name, (SUM(Calls_Handled) * 100.0 / SUM(Calls_Offered)) AS Handling_Rate
FROM Sallah
GROUP BY agent_name

--8. Using a CASE statement, classify each day's ASA as:"Excellent" if ASA < 5"Good" if ASA is between 5 and 10 "Poor" if ASA > 10select day(Date) as Day_Of_Month,month(date) as Month, ASA,case   when ASA >10 then 'Poor'   when ASA between 5 and 10 then 'Good'   else 'Excellent'   end as ASA_Levelfrom Sallah--9. Show the records where the number of abandoned calls is above the average number of abandoned calls.select * from Sallah where Calls_Abandon>(select avg(calls_abandon) from Sallah);--10. Create a SQL View that shows, for each agent, the total number of handled and abandoned calls.create view Agent_Details asselect agent_name, sum(calls_handled) as Total_Calls_Handeled, sum(calls_abandon) as Total_Calls_Abandon from sallah group by Agent_Name;