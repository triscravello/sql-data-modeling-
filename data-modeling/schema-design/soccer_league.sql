CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name TEXT NOT NULL UNIQUE,
    coach_name TEXT,
    home_city TEXT
);

CREATE TABLE players (
    player_id SERIAL PRIMARY KEY,
    player_name TEXT NOT NULL,
    team_id INTEGER REFERENCES teams(team_id),
    position TEXT,
    date_of_birth DATE
);

CREATE TABLE referees (
    referee_id SERIAL PRIMARY KEY,
    referee_team TEXT NOT NULL,
    experience_years INTEGER
);

CREATE TABLE matches (
    match_id SERIAL PRIMARY KEY,
    home_team_id INTEGER REFERENCES teams(team_id),
    away_team_id INTEGER REFERENCES teams(team_id),
    match_date TIMESTAMP NOT NULL,
    location TEXT,
    referee_id INTEGER REFERENCES referees(referee_id)
);

CREATE TABLE goals (
    goal_id SERIAL PRIMARY KEY,
    match_id INTEGER REFERENCES matches(match_id),
    player_id INTEGER REFERENCES players(player_id),
    goal_time INTEGER NOT NULL, -- Time in minutes when the goal was scored --
    is_own_goal BOOLEAN DEFAULT FALSE
);

CREATE TABLE seasons (
    season_id SERIAL PRIMARY KEY,
    season_name TEXT NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

CREATE TABLE standings (
    standing_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    season_id INTEGER REFERENCES seasons(season_id),
    wins INTEGER DEFAULT 0,
    losses INTEGER DEFAULT 0,
    draws INTEGER DEFAULT 0,
    points INTEGER DEFAULT 0,
    UNIQUE (team_id, season_id)
);