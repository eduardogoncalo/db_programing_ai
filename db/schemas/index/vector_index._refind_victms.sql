create index idx_notes_text_trusted
on refined.tb_violence_victims
using gin(to_tsvector('english', "victimization_iucr_secondary"));


alter table refined.tb_crime_los_angeles
add constraint pk_dr_no primary key (dr_no);


alter table refined.tb_violence_victims
add constraint pk_unique_id primary key (unique_id);
