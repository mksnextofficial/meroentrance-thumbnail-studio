begin;
create table public.course_categories (
 id text primary key check(id ~ '^[a-z][a-z0-9-]{1,59}$' and id<>'school'),
 title text not null check(length(title) between 1 and 100),
 description text not null default '',
 thumbnail_url text not null default '',
 sort_order integer not null default 0,
 active boolean not null default true,
 updated_at timestamptz not null default now()
);
alter table public.course_categories enable row level security;
revoke all on public.course_categories from public,anon,authenticated;
grant select on public.course_categories to anon,authenticated;
create policy "Published categories" on public.course_categories for select to anon,authenticated using(active);
insert into public.course_categories(id,title,description) values('engineering','Engineering','Chapter-wise engineering video lessons');
create function public.platform_admin_categories() returns jsonb language plpgsql security definer set search_path='' as $$
begin perform public.platform_require_scope('content');return (select coalesce(jsonb_agg(to_jsonb(c) order by sort_order,title),'[]') from public.course_categories c);end $$;
create function public.platform_admin_category_save(p_values jsonb) returns text language plpgsql security definer set search_path='' as $$
declare cid text:=trim(p_values->>'id');url text:=coalesce(p_values->>'thumbnail_url','');begin
 perform public.platform_require_scope('content');
 if url<>'' and url !~ '^https://[^[:space:]]+$' then raise exception 'Use an HTTPS thumbnail URL';end if;
 insert into public.course_categories(id,title,description,thumbnail_url,sort_order,active)
 values(cid,trim(p_values->>'title'),left(coalesce(p_values->>'description',''),500),url,coalesce((p_values->>'sort_order')::integer,0),coalesce((p_values->>'active')::boolean,true))
 on conflict(id) do update set title=excluded.title,description=excluded.description,thumbnail_url=excluded.thumbnail_url,sort_order=excluded.sort_order,active=excluded.active,updated_at=clock_timestamp();return cid;
end $$;
create function public.public_catalogue_revision() returns text language sql stable security definer set search_path='' as $$
 select md5(coalesce((select max(updated_at)::text||':'||count(*) from public.school_courses),'')||':'||coalesce((select max(updated_at)::text||':'||count(*) from public.course_categories),''))
$$;
revoke all on function public.platform_admin_categories(),public.platform_admin_category_save(jsonb),public.public_catalogue_revision() from public,anon,authenticated;
grant execute on function public.platform_admin_categories(),public.platform_admin_category_save(jsonb) to authenticated;
grant execute on function public.public_catalogue_revision() to anon,authenticated;
alter table public.school_courses drop constraint school_courses_class_level_check;
alter table public.school_courses add constraint school_courses_class_level_check check(class_level between 1 and 12 or (class_level=0 and coalesce(catalogue->>'category','') not in ('','school')));
create or replace function course_builder.save_course(p_course text,p_updated_at timestamptz,p_values jsonb) returns text language plpgsql security definer set search_path='' as $$
declare c public.school_courses; cid text:=coalesce(nullif(p_course,''),'course-'||gen_random_uuid()); ch jsonb; l jsonb; old_l jsonb; chapters jsonb:='[]'; lessons jsonb; ids text[]:='{}'; nums integer[]:='{}'; n integer; title text:=trim(p_values->>'title'); fmt text:=p_values->>'format';
begin
 perform public.platform_require_scope('content');
 select * into c from public.school_courses where id=cid for update;
 if p_course is not null and p_course<>'' and not found then raise exception 'Course unavailable';end if;
 if c.id is not null and c.updated_at is distinct from p_updated_at then raise exception 'Course changed. Reload before saving.';end if;
 if c.published then raise exception 'Unpublish this course before editing its curriculum.';end if;
 if coalesce(length(title),0) not between 3 and 160 or (coalesce((p_values->>'class_level')::int,0) not between 1 and 12 and not ((p_values->>'class_level')::int=0 and exists(select 1 from public.course_categories where id=p_values->>'category' and active))) or coalesce(length(trim(p_values->>'subject')),0) not between 1 and 100 then raise exception 'Enter a title, subject and class.';end if;
 if coalesce(nullif(p_values->>'category',''),'school')<>'school' and not exists(select 1 from public.course_categories where id=p_values->>'category' and active) then raise exception 'Choose an active category';end if;
 if coalesce(p_values->>'thumbnail_url','')<>'' and p_values->>'thumbnail_url' !~ '^https://[^[:space:]]+$' then raise exception 'Use an HTTPS thumbnail URL';end if;
 if fmt is null or fmt not in ('full','shorts-nepali','shorts-english','mixed') or (c.id is null and fmt='mixed') then raise exception 'Choose a course format.';end if;
 if c.id is not null and coalesce(c.catalogue->>'format','mixed')<>fmt then raise exception 'Existing course format cannot change.';end if;
 if coalesce((p_values->>'price')::numeric,-1)<0 or coalesce((p_values->>'access_days')::int,-1) not between 0 and 3650 then raise exception 'Invalid price or access period.';end if;
 if nullif(p_values->>'bunny_collection_id','') is not null then perform (p_values->>'bunny_collection_id')::uuid;end if;
 if jsonb_typeof(p_values->'chapters') is distinct from 'array' or jsonb_array_length(p_values->'chapters')>500 then raise exception 'Invalid chapters.';end if;
 for ch in select value from jsonb_array_elements(p_values->'chapters') loop
  n:=(ch->>'number')::int;
  if n is null or n<1 or n=any(nums) or coalesce(length(trim(ch->>'title')),0) not between 1 and 160 or lower(ch->>'title') ~ '^additional( lessons?)?$' then raise exception 'Give each chapter a unique number and a topic name.';end if;
  nums:=array_append(nums,n);lessons:='[]';
  if jsonb_typeof(ch->'lessons') is distinct from 'array' then raise exception 'Invalid lesson list.';end if;
  for l in select value from jsonb_array_elements(ch->'lessons') loop
   if coalesce(l->>'id','') !~ '^[A-Za-z0-9_-]{1,100}$' or (l->>'id')=any(ids) or coalesce(length(trim(l->>'title')),0) not between 1 and 200 or lower(l->>'title') ~ '^additional( lessons?)?$' then raise exception 'Every lesson needs a unique ID and a meaningful title.';end if;
   ids:=array_append(ids,l->>'id');
   select x into old_l from jsonb_array_elements(coalesce(c.catalogue->'chapters','[]')) y cross join lateral jsonb_array_elements(y->'lessons') x where x->>'id'=l->>'id';
   lessons:=lessons||jsonb_build_array(coalesce(old_l,'{}')||jsonb_build_object('id',l->>'id','title',trim(l->>'title'),'videos',coalesce(old_l->'videos','[]')));
  end loop;
  chapters:=chapters||jsonb_build_array(jsonb_build_object('number',n,'title',trim(ch->>'title'),'lessons',lessons));
 end loop;
 if cardinality(ids)>5000 then raise exception 'Maximum 5000 lessons per course.';end if;
 if exists(select 1 from jsonb_array_elements(coalesce(c.catalogue->'chapters','[]')) y cross join lateral jsonb_array_elements(y->'lessons') x where not (x->>'id'=any(ids))) then raise exception 'Existing lessons cannot be removed. Move or rename them instead.';end if;
 insert into public.school_courses(id,class_level,subject,catalogue,published) values(cid,(p_values->>'class_level')::smallint,trim(p_values->>'subject'),jsonb_build_object('category',coalesce(nullif(p_values->>'category',''),'school'),'group',left(coalesce(p_values->>'group',''),100),'thumbnail_url',coalesce(p_values->>'thumbnail_url',''),'requires_enrollment',coalesce(nullif(p_values->>'category',''),'school')<>'school','title',title,'format',fmt,'description',left(coalesce(p_values->>'description',''),5000),'price',(p_values->>'price')::numeric,'access_days',(p_values->>'access_days')::int,'chapters',chapters,'builder_managed',true,'bunny_collection_id',nullif(p_values->>'bunny_collection_id',''),'bunny_collection_name',left(coalesce(p_values->>'bunny_collection_name',''),160)),false)
 on conflict(id) do update set class_level=excluded.class_level,subject=excluded.subject,catalogue=c.catalogue||excluded.catalogue,updated_at=clock_timestamp();
 perform public.platform_audit('builder.save',cid,jsonb_build_object('title',title,'lessons',cardinality(ids)));return cid;
end $$;

commit;
