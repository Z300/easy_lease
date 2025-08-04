create table public.roles (
    id SERIAL primary key,
    description VARCHAR(255) not null,
    userid_insert VARCHAR(255) not null,
    dt_insert TIMESTAMP default current_timestamp,
    userid_delete VARCHAR(255),
    dt_delete TIMESTAMP default '9999-12-31 23:59:59'
    );

create table public.users (
  id SERIAL primary key,
  email VARCHAR(255) unique not null,
  password_hash TEXT not null,
  role_id INTEGER not null, -- admin, manager, tenant
  created_at TIMESTAMP default CURRENT_TIMESTAMP,
  constraint fk_role foreign key(role_id) references public.roles(id)
);

create table public.modules (
    id SERIAL primary key,
    key VARCHAR(255) not null,
    description VARCHAR(255) not null,
    userid_insert VARCHAR(255),
    dt_insert TIMESTAMP default CURRENT_TIMESTAMP not null,
    userid_delete VARCHAR(255),
    dt_delete TIMESTAMP default '9999-12-31 23:59:59'
);

create table public.functions (
    id SERIAL primary key,
    key VARCHAR(255) not null,
    description VARCHAR(255) not null,
    userid_insert VARCHAR(255),
    dt_insert TIMESTAMP default CURRENT_TIMESTAMP not null,
    userid_delete VARCHAR(255),
    dt_delete TIMESTAMP default '9999-12-31 23:59:59'
);

create table public.role_functions (
    role_id INTEGER not null,
    module_id INTEGER not null,
    function_id INTEGER not null,
    primary key(role_id, module_id, function_id),
    userid_insert VARCHAR(255),
    dt_insert TIMESTAMP default CURRENT_TIMESTAMP not null,
    userid_delete VARCHAR(255),
    dt_delete TIMESTAMP default '9999-12-31 23:59:59',
    constraint fk_role foreign key(role_id) references public.roles(id),
    constraint fk_module foreign key(module_id) references public.modules(id),
    constraint fk_function foreign key(function_id) references public.functions(id)
);

create table public.lease_requests (
    id SERIAL primary key,
    userid_insert VARCHAR(255),
    dt_insert TIMESTAMP default CURRENT_TIMESTAMP not null,
    userid_delete VARCHAR(255),
    dt_delete TIMESTAMP default '9999-12-31 23:59:59'
);

create table public.real_estates (
	id serial primary key,
    userid_insert VARCHAR(255),
    dt_insert TIMESTAMP default CURRENT_TIMESTAMP not null,
    userid_delete VARCHAR(255),
    dt_delete TIMESTAMP default '9999-12-31 23:59:59'
);

create table public.lease_real_estate_solutions (
	id serial primary key,
	lease_request_id integer not null,
	real_estate_id integer not null,
    lease_user_id integer not null,
    tenant_user_id integer not null,
    userid_insert VARCHAR(255),
    dt_insert TIMESTAMP default CURRENT_TIMESTAMP not null,
    userid_delete VARCHAR(255),
    dt_delete TIMESTAMP default '9999-12-31 23:59:59',
    constraint fk_lease_user foreign key (lease_user_id) references public.users (id),
    constraint fk_tenant_user foreign key (tenant_user_id) references public.users (id),
    constraint fk_lease_request foreign key (lease_request_id) references public.lease_requests (id),
    constraint fk_real_estate foreign key (real_estate_id) references public.real_estates (id)
);