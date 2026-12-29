CREATE ROLE app_owner LOGIN PASSWORD 'owner_password';
CREATE ROLE app_user  LOGIN PASSWORD 'user_password';

ALTER DATABASE support_desk OWNER TO app_owner;
