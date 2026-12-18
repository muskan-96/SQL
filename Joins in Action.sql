select * from users.users_2021;
select * from users.users_2022;
select * from users.users_2023;

-- user 2021 and 2022
select * from users.users_2021 as t_2021;
select * from users.users_2022 as t_2022;

select * from users.users_2021 as t_2021 inner join  users.users_2022 as t_2022 on t_2021.UserID =t_2022.UserID;

-- user 2022 and 2023
select * from users.users_2022 as t_2022 inner join  users.users_2023 as t_2023 on t_2022.UserID =t_2023.UserID;
select * from users.users_2023 as t_2023 inner join  users.users_2022 as t_2022 on t_2023.UserID =t_2022.UserID;

-- user 2021 and 2023 
select * from users.users_2021 as t_2021 inner join  users.users_2023 as t_2023 on t_2021.UserID =t_2023.UserID;


-- user 2021,2022 & 2023
select * from users.users_2021 as t_2021 inner join users.users_2022  as t_2022 on t_2021.UserId = t_2022.UserID inner join
users.users_2023  as t_2023 on t_2021.UserId = t_2023.UserID;

-- left join | 2021 and 2022
select * from users.users_2021 as t_2021 left join  users.users_2022 as t_2022 on t_2021.UserID =t_2022.UserID;
select * from users.users_2023 as t_2023 left join  users.users_2022 as t_2022 on t_2023.UserID =t_2022.UserID;

-- Right join
select * from users.users_2021 as t_2021 right join  users.users_2022 as t_2022 on t_2021.UserID =t_2022.UserID;
select * from users.users_2023 as t_2023 right join  users.users_2022 as t_2022 on t_2023.UserID =t_2022.UserID;

-- Cross Inner join 
select * from users.users_2021 as t_2021 left join  users.users_2022 as t_2022 on t_2021.UserID =t_2022.UserID;
select * from users.users_2021 as t_2021 right  join  users.users_2022 as t_2022 on t_2021.UserID =t_2022.UserID;
select * from users.users_2021 as t_2021 left join  users.users_2022 as t_2022 on t_2021.UserID =t_2022.UserID
union
select * from users.users_2021 as t_2021 right  join  users.users_2022 as t_2022 on t_2021.UserID =t_2022.UserID;




