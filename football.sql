-- create the database
create database football_records;
use football_records;

-- teams table
create table teams (
    team_id int auto_increment primary key,
    team_name varchar(100) not null unique,
    founded_year year,
    stadium varchar(100)
);

-- coaches table
create table coaches (
    coach_id int auto_increment primary key,
    coach_name varchar(100) not null,
    nationality varchar(50),
    team_id int unique,
    foreign key (team_id) references teams(team_id)
);

-- players table
create table players (
    player_id int auto_increment primary key,
    player_name varchar(100) not null,
    position varchar(50),
    nationality varchar(50),
    team_id int not null,
    foreign key (team_id) references teams(team_id)
);

-- matches table
create table matches (
    match_id int auto_increment primary key,
    match_date date not null,
    home_team_id int not null,
    away_team_id int not null,
    home_score int default 0,
    away_score int default 0,
    foreign key (home_team_id) references teams(team_id),
    foreign key (away_team_id) references teams(team_id)
);

-- goals table
create table goals (
    goal_id int auto_increment primary key,
    match_id int not null,
    player_id int not null,
    minute_scored int not null,
    foreign key (match_id) references matches(match_id),
    foreign key (player_id) references players(player_id)
);
