-- Integration test: scalar_subquery_with_order_by_alias
select a from (values (1)) t(a);
select a as b from (values (1)) t(a);
select a as b from (values (1)) t(a) order by b;
select (select a from (values (1)) t(a)) from (values (1)) AS t;
select (select a as b from (values (1)) t(a)) from (values (1)) AS t;
select (select a as b from (values (1)) t(a) order by b) from (values (1)) AS t;
select case when (select a from (values (1)) t(a)) = 1 then 'T' else 'F' end from (values (1)) AS t;
select case when true and 1 = 1 then 'T' else 'F' end from (values (1)) AS t;
select case when (true and (select a from (values (1)) t(a)) = 1) then 'T' else 'F' end from (values (1)) AS t;
select case when (true and (select a as b from (values (1)) t(a) order by b) = 1) then 'T' else 'F' end from (values (1)) AS t;
