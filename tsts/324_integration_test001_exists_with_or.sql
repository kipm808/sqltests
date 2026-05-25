-- Integration test: test001_exists_with_or
select sum(x) from (values(1),(2),(4),(8)) s(x) where x<3;
select sum(x) from (values(1),(2),(4),(8)) s(x) \
         where exists(select * from (values(2),(8)) t(y) where x=y);
select sum(x) from (values(1),(2),(4),(8)) s(x) where x=2 or x=8;
select sum(x) from (values(1),(2),(4),(8)) s(x) \
         where exists(select * from (values(2),(8)) t(y) where x=y) or (x<3);
select sum(x) from (values(1),(2),(4),(8),(NULL)) s(x) \
         where exists(select * from (values(2),(8)) t(y) where x=y) or (x<3);
select total from (select sum(x) as total from (values(1),(2),(3)) t(x)) s;
select queryresult from ( \
           select sum(x) as queryresult \
           from (values(1),(2),(4),(8),(NULL)) s(x) \
           where exists(select * from (values(2),(8)) t(y) where x=y) or (x<3) \
         ) test;
select case when queryresult = 11 then 'T' else 'F' end \
         from ( \
           select sum(x) as queryresult \
           from (values(1),(2),(4),(8),(NULL)) s(x) \
           where exists(select * from (values(2),(8)) t(y) where x=y) or (x<3) \
         ) test;
select case when queryresult = 11 then 'T' else 'F' end as result \
         from ( \
           select sum(x) as queryresult \
           from (values(1),(2),(4),(8),(NULL)) s(x) \
           where exists(select * from (values(2),(8)) t(y) where x=y) or (x<3) \
         ) test;
