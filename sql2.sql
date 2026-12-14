insert into edw_sb_b2c_ural.tin_p3_ohvat_result_house_2_1
(
select 
${YYYYMM} период_1,
s.orpon_code,
'>> СПР 60K_global'::text СПР_60K_global,
--dd.global_id,
case when hh.city_id is not null then hh.city_id
     when sl.city_id is not null then sl.city_id
     when hg.global_id is not null then hg.global_id
     else null end global_id,
decode(wd.mrf, NULL,chr(1147)||'Не определено', wd.mrf) mrf,
decode(bu.rf, NULL,chr(1147)||'Не определено', bu.rf) rf,
decode(bu.be, NULL,chr(1147)||'Не определено', bu.be) be,
decode(mo.sc_name, NULL,chr(1147)||'Не определено', mo.sc_name) sc,
chr(1147)||'Не определено' ltc,
decode(mo.region_orpon, NULL,chr(1147)||'Не определено', mo.region_orpon) region,
decode(mo.mo, NULL,chr(1147)||'Не определено',mo.mo) mo,
decode(mo.city_name, NULL,chr(1147)||'Не определено',mo.city_name) np,
chr(1147)||'Не определено'  np_r_mrf,
chr(1147)||'Не определено'  np_more_3,
decode(mo.type_popul, NULL,chr(1147)||'Не определено',mo.type_popul) type_popul,
decode(mo.type, NULL,chr(1147)||'Не определено',mo.type) "type",
decode(mo.city_popul::text, NULL,chr(1147)||'Не определено',mo.city_popul::text) popul,

'>> СПР СЛТУ'::text СПР_СЛТУ,
sl.rf_id,-------*
-----full_address
decode(sl.house_area_type,   0,'частный',   1,'не частный',   chr(1147)||'Не определено') ЧС_МКД,

case when sl.ohvat_flat is not null and sl.ohvat_flat>0 then 1
     else 0 end пр_определения_охвата,
sum(
       case when (kd.k_date is not null and kd.k_date>to_number(to_char(to_date(${YYYYMM}::varchar,'yyyymm')-interval '1 month','yyyymm'),'999999') )  or (ld.max_period is not null and ${YYYYMM}> to_number(to_char(ld.max_period,'yyyymm'),'999999'))   then 0::integer 
            else --охват::integer 
            (case WHEN nn.orpon_id IS NOT NULL AND  nn.orpon_id!=''  THEN COALESCE(nn.count_dh,0)
                                WHEN COALESCE(shh.bk,0)>COALESCE(sl.ohvat_flat,0) THEN shh.bk
                                when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) END)::integer
            end 
   ) охват_prev,  
     
sum(
       case when (kd.k_date is not null and kd.k_date>${YYYYMM})    or (ld.max_period is not null and ${YYYYMM}> to_number(to_char(ld.max_period,'yyyymm'),'999999'))        then 0::integer 
            else --охват::integer 
            (case WHEN nn.orpon_id IS NOT NULL AND  nn.orpon_id!=''  THEN COALESCE(nn.count_dh,0)
                                WHEN COALESCE(shh.bk,0)>COALESCE(sl.ohvat_flat,0) THEN shh.bk
                                when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) END)::integer
            end 
   ) охват,       
   
-- справочно выводим охват СЛТУ и охват орпон
   
sum(case when (kd.k_date is not null and kd.k_date>${YYYYMM})    or (ld.max_period is not null and ${YYYYMM}> to_number(to_char(ld.max_period,'yyyymm'),'999999'))       then 0::integer 
            else sl.ohvat_sltu::integer end 
   ) охват_СЛТУ,
   
sum(case when (kd.k_date is not null and kd.k_date>${YYYYMM})   or (ld.max_period is not null and ${YYYYMM}> to_number(to_char(ld.max_period,'yyyymm'),'999999'))       then 0::integer 
            else sl.ohvat_orpon::integer end 
   ) охват_орпон,      
   
coalesce(sl.new_building_flag,0) признак_новостройки,
coalesce(nn.type_novostr,'0') признак_новостройки_ЦКИ,

nn.SK_MAME ,
nn.DOP_USL ,
nn.OTDELKA ,
nn.KONKURENT_CNT ,

-----postalcode
sl.subject_type,-------*
sl.subject_name,-------*
sl.city_id global_id_2,-------*
sl.city_type,-------*
sl.city_name,-------*
--b.city_area_type,
--b.city_area_name,
--b.area_type,
--b.area_name,
--wx.operation_date
decode(od.q,1,1,0,0,null,0,od.q) пройдено_оптикой,

kd.per период_min_опт_абонента,
--kd.per_p срок_от_подкл_первого оптического,

edw_sb_b2c_ural.get_months(kd.per_p::integer, ${YYYYMM}::integer) срок_от_подкл_первого_оптического,

to_number(to_char(od.operation_date,'YYYYMM'),'999999') период_ввода_емк_СЛТУ,
kd.k_date период_ввода_емк_УСЛОВНЫЙ,

-------------------------
--case when (shh.bk is not null or ipp.bk is not null) then op.per end  дата_по_eff, 
--case when (shh.bk is not null or ipp.bk is not null) then (case when op.per<=to_number(to_char(od.operation_date,'YYYYMM'),'999999') then op.per else to_number(to_char(od.operation_date,'YYYYMM'),'999999') end) else to_number(to_char(od.operation_date,'YYYYMM'),'999999') end    
-------------------------

--to_number(to_char(od.operation_date,'YYYY'),'9999') год_ввода_емк,

/*case when to_number(to_char(od.operation_date,'YYYYMM'),'999999') <201801 
          or to_number(to_char(od.operation_date,'YYYYMM'),'999999') > 202412 
          or to_number(to_char(od.operation_date,'YYYYMM'),'999999') is null then 'До 2018г.' 
          else to_number(to_char(od.operation_date,'YYYY'),'9999')::varchar end год_ввода_емк_укрупн,*/
     
case when kd.k_date <201801 
          or kd.k_date > 202612 --!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
          or kd.k_date is null then 'До 2018г.' 
          else substr(kd.k_date::varchar,1,4) end  год_ввода_емк_укрупн,     
     
/*          
decode(to_number(to_char(od.operation_date,'MM'),'999999'), 1, to_char(od.operation_date,'YYYY')||'q1',
                                                                                                     2, to_char(od.operation_date,'YYYY')||'q1',
                                                                                                     3, to_char(od.operation_date,'YYYY')||'q1',
                                                                                                     4, to_char(od.operation_date,'YYYY')||'q2',
                                                                                                     5, to_char(od.operation_date,'YYYY')||'q2',
                                                                                                     6, to_char(od.operation_date,'YYYY')||'q2',
                                                                                                     7, to_char(od.operation_date,'YYYY')||'q3',
                                                                                                     8, to_char(od.operation_date,'YYYY')||'q3',
                                                                                                     9, to_char(od.operation_date,'YYYY')||'q3',
                                                                                                     10, to_char(od.operation_date,'YYYY')||'q4',
                                                                                                     11, to_char(od.operation_date,'YYYY')||'q4',
                                                                                                     12, to_char(od.operation_date,'YYYY')||'q4',
                                                                                                     '') квартал_ввода_емк,*/


/*case when to_number(to_char(od.operation_date,'YYYYMM'),'999999') <201801 
          or to_number(to_char(od.operation_date,'YYYYMM'),'999999') > 202412 
          or to_number(to_char(od.operation_date,'YYYYMM'),'999999') is null then 'До 2018г.' 
          else decode(to_number(to_char(od.operation_date,'MM'),'999999'), 1, to_char(od.operation_date,'YYYY')||'q1',
                                                                                                     2, to_char(od.operation_date,'YYYY')||'q1',
                                                                                                     3, to_char(od.operation_date,'YYYY')||'q1',
                                                                                                     4, to_char(od.operation_date,'YYYY')||'q2',
                                                                                                     5, to_char(od.operation_date,'YYYY')||'q2',
                                                                                                     6, to_char(od.operation_date,'YYYY')||'q2',
                                                                                                     7, to_char(od.operation_date,'YYYY')||'q3',
                                                                                                     8, to_char(od.operation_date,'YYYY')||'q3',
                                                                                                     9, to_char(od.operation_date,'YYYY')||'q3',
                                                                                                     10, to_char(od.operation_date,'YYYY')||'q4',
                                                                                                     11, to_char(od.operation_date,'YYYY')||'q4',
                                                                                                     12, to_char(od.operation_date,'YYYY')||'q4',
                                                                                                     '') 
          end квартал_ввода_емк_укрупн,*/

case when kd.k_date <201801 
          or kd.k_date > 202612 
          or kd.k_date is null then 'До 2018г.' 
          else decode(to_number(substr(kd.k_date::varchar,5,2),'99') , 1, substr(kd.k_date::varchar,1,4)||'q1',
                                                                                                            2, substr(kd.k_date::varchar,1,4)||'q1',
                                                                                                            3, substr(kd.k_date::varchar,1,4)||'q1',
                                                                                                            4, substr(kd.k_date::varchar,1,4)||'q2',
                                                                                                            5, substr(kd.k_date::varchar,1,4)||'q2',
                                                                                                            6, substr(kd.k_date::varchar,1,4)||'q2',
                                                                                                            7, substr(kd.k_date::varchar,1,4)||'q3',
                                                                                                            8, substr(kd.k_date::varchar,1,4)||'q3',
                                                                                                            9, substr(kd.k_date::varchar,1,4)||'q3',
                                                                                                            10, substr(kd.k_date::varchar,1,4)||'q4',
                                                                                                            11, substr(kd.k_date::varchar,1,4)||'q4',
                                                                                                            12, substr(kd.k_date::varchar,1,4)||'q4',
                                                                                                            '') 
          end квартал_ввода_емк_укрупн,          
case when kd.k_date is null then -1--chr(1147)||'Не определено'
     when edw_sb_b2c_ural.months_between(to_date(kd.k_date::varchar,'YYYYMM'), to_date(${YYYYMM}::varchar,'YYYYMM'))>60
          or edw_sb_b2c_ural.months_between(to_date(kd.k_date::varchar,'YYYYMM'), to_date(${YYYYMM}::varchar,'YYYYMM'))<0 
          --or od.operation_date is null
          then 999--'Больше 5 лет'
      else (edw_sb_b2c_ural.months_between(to_date(kd.k_date::varchar,'YYYYMM'), to_date(${YYYYMM}::varchar,'YYYYMM')))--::varchar 
      end срок_жизни_емкости_мес_укрупн,      
      
      
case WHEN shh.bk IN (1,2) THEN '10 1-2 абонента'
     when od.q is null then '9 Не пройдено оптикой'
     when (case when sl.ohvat_flat is not null and sl.ohvat_flat>0 then 1 else 0 end)=0 then '8 Охват не определен'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)=0 then '1 0%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0     and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.1    then '2 0,01%...10%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.1   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.2    then '3 10,01%...20%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.2   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.3    then '4 20,01%...30%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.3   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.4    then '5 30,01%...40%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.4   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.5    then '6 40,01%...50%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.5   then '7 >50%'
     else '' end PN_шпд_оптика_в_охв_оптикой_дх,


'>> данные по ШПД'::text данные_по_ШПД,
--shh.serv_id услуга_1,
--shh.p1_period период_1,
--shh.p2_mrf_id мрф_1,
--shh.p3_rf_id рф_1,
--shh.hgid2,
--shh.global_id global_id_3,
--p4_city,
sum(shh.мигр_на_оптику) мигр_на_оптику_шпд,
sum(shh.мигр_с_оптики) мигр_с_оптики_шпд,
sum(shh.bn) bn_шпд,
sum(shh.bk) bk_шпд,
sum(shh.pod) pod_шпд,
sum(shh.отток_decode) отток_шпд,
sum(shh.doh) доходы_шпд,
sum(shh.inst) инсталл_шпд,
  sum(shh.other_minus) доходы_шпд_доп_услуги,
  sum(shh.gar) доходы_шпд_гарантия,
sum(shh.b_6m_prev) b_6m_prev_шпд,
sum(shh.b_6m) b_6m_шпд,

                           -- аладдин
                           sum(shh.bn_t2) bn_t2_шпд,
                           sum(shh.bk_t2) bk_t2_шпд,
                           sum(shh.pod_t2) pod_t2_шпд,
                           sum(shh.отток_decode_t2) отток_decode_t2_шпд,
                           sum(shh.b_6m_prev_t2) b_6m_prev_t2_шпд,
                           sum(shh.b_6m_t2) b_6m_t2_шпд,                       

                     -- конвергент
                           sum(shh.bn_konv) bn_konv_шпд,
                           sum(shh.b_6m_prev_konv) b_6m_prev_konv_шпд,
                           sum(shh.bk_konv) bk_konv_шпд,
                           sum(shh.b_6m_konv) b_6m_konv_шпд,
                           sum(shh.pod_konv) pod_konv_шпд,     
                           sum(shh.d_mvno) d_mvno_шпд,
                           
'>> данные по IPTV'::text данные_по_IPTV,

--ipp.serv_id,
--ipp.p1_period,
--ipp.p2_mrf_id мрф_2,
--ipp.p3_rf_id рф_2,
--ipp.hgid2,
--ipp.global_id global_id_4,
--p4_city,
sum(ipp.bn) bn_iptv,
sum(ipp.bk) bk_iptv,
sum(ipp.pod) pod_iptv,
sum(ipp.отток_decode) отток_iptv,
sum(ipp.doh) доходы_iptv,
sum(ipp.inst) инсталл_iptv,  
  sum(ipp.gar) доходы_iptv_гарантия,
sum(ipp.b_6m_prev) b_6m_prev_iptv,
sum(ipp.b_6m) b_6m_iptv,
                           -- конвергент
                           sum(ipp.bn_konv) bn_konv_iptv,
                           sum(ipp.b_6m_prev_konv) b_6m_prev_konv_iptv,
                           sum(ipp.bk_konv) bk_konv_iptv,
                           sum(ipp.b_6m_konv) b_6m_konv_iptv,
                           sum(ipp.pod_konv) pod_konv_iptv, 

'>> АДРЕСНАЯ ИНФОРМАЦИЯ',
--orponid,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.full_address else hh.adr_adm_ter end adr_adm_ter,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.postalcode else hh.postalcode end postalcode,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.street_type else hh.shortname_7 end сокр,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.street_name else hh.formalname_7 end улица,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.house_number else hh.housenum end housenum,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.build_number else hh.buildnum end buildnum,

sum(case when shh.bk - shh.bn - shh.pod - shh.мигр_на_оптику + shh.мигр_с_оптики + shh.отток_decode < 0 then shh.bk - shh.bn - shh.pod - shh.мигр_на_оптику + shh.мигр_с_оптики + shh.отток_decode else 0 end) over_migr_minus,--прочие мигр. отрицательные,
sum(case when shh.bk - shh.bn - shh.pod - shh.мигр_на_оптику + shh.мигр_с_оптики + shh.отток_decode >= 0 then shh.bk - shh.bn - shh.pod - shh.мигр_на_оптику + shh.мигр_с_оптики + shh.отток_decode else 0 end) over_migr_plus, --прочие мигр. положительные,


decode(hh.residental_name, null, chr(1147)||'Не определено', hh.residental_name) тип_строения,
decode(hh.residental_type_name, null, chr(1147)||'Не определено', hh.residental_type_name) объект_строительства,
decode(hh.student_residence, 'ДА', '1', null, '0', hh.student_residence) пр_студ_общежития,

case when hh.city_id_2 is not null then hh.city_id_2
     when sl.city_id is not null then sl.city_id
     when hg.global_id is not null then hg.global_id
     else null end global_id2,

case when hh.city_formalname_2::varchar is not null then hh.city_formalname_2::varchar  
     when mo.city_name is not null then mo.city_name
    else chr(1147)||'Не определено' end np2,

hh.city_shortname_2 ,

sl.tech_name,
sum(coalesce(sl.me,0)) me,
sum(coalesce(sl.ze,0)) ze,
--city_id_2  city_formalname_2  city_shortname_2

hh.ob_ned_id, -- объект недвижимости из adr3
case when ug.ob_ned_id is not null then 1 else 0 end ugl_d,
case when ug.ob_ned_id is null or ug.orponid=1 then 1 else 0 end pr_sum_ohvat

---hh.adr_adm_ter,
---hh.postalcode,
/*hh.shortname_1,
hh.formalname_1,
hh.shortname_2,
hh.formalname_2,
hh.shortname_3,
hh.formalname_3,
hh.shortname_4,
hh.formalname_4,
hh.shortname_5,
hh.formalname_5,
hh.shortname_6,
hh.formalname_6,
hh.shortname_65,
hh.formalname_65,*/
---hh.shortname_7 сокр,
---hh.formalname_7 улица,
--hh.city_id global_id,
--hh.city_formalname НП_производный,
---hh.housenum,
---hh.buildnum,

--'Адрес из табл слту>>'::text,
--sl.full_address,
--sl.postalcode,
--sl.street_type,
--sl.street_name,
--sl.house_number,
--sl.build_number


--from 
--select count(*) from



from 
edw_prod.edw_sb_b2c_ural.tin_udal_3464853_1 s 
       
-- справочник ЦКИ по новостройкам. дополнительно берем признак новостройки с делением на комплекс и не комплекс и ВСТРАИВАЕМ охват по новостройкам из этого справочника       ПОЛЯ:        orpon_id           type_novostr       count_dh
LEFT JOIN edw_sb_b2c_ural.tin_nsi_novostr nn ON nn.orpon_id=s.orpon_code

 
 -- справочник домов с адресной информацией   city_id
left join (
select 
hh.orponid,
hh.city_id,
hh.adr_adm_ter,
hh.shortname_7,
hh.formalname_7,
hh.housenum,
hh.buildnum,
hh.residental_name,
hh.residental_type_name,
hh.student_residence,
hh.city_id_2,
hh.city_formalname_2,
hh.city_shortname_2,
hh.ob_ned_id,
hh.postalcode
from edw_sb_b2c_ural.fab_orpon_adr_all3 hh 
)  hh on hh.orponid = s.orpon_code::numeric

             -- угловые дома и максимальный орпон
             
             left join (select dr.ob_ned_id, max(dr.orponid) orponid
             from edw_sb_b2c_ural.fab_orpon_adr_all3 dr
                                  join (select ob_ned_id
                                  from edw_sb_b2c_ural.fab_orpon_adr_all3
                                  where ob_ned_id is not null
                                  group by ob_ned_id
                                  having count(orponid)>1
                                  ) a on a.ob_ned_id=dr.ob_ned_id
             where dr.ob_ned_id is not null
             group by dr.ob_ned_id
             )  ug on ug.orponid = s.orpon_code::numeric 

-- справочник со связкой дом-глобал  
--    

             left join    (select trim(f.hgid2) hgid2, max(f.global_id::numeric) global_id
                    from edw_prod.edw_sb_b2c_ural.tin_cltu_pred_1 f -- таблица с домами в которых есть абоны оптики  -- вернул старую таблицу
                    where f.hgid2 is not null
                    and f.global_id !='-1'
                    and f.global_id is not null
                    group by trim(f.hgid2)
                    --limit 100
                    ) hg on hg.hgid2::numeric=s.orpon_code::numeric
    
    
  -- справочник СЛТУ + адреса
--select distinct(orpon::numeric) from 
--left join edw_prod.edw_sb_b2c_ural.adr_sltu2 sl on sl.orpon::numeric=s.orpon_code::numeric

                           left join (
                           select  
                           b.orpon,
                           --a.mrf_id,
                           b.rf_id,-------*
                           full_address,
                           b.house_area_type,
                           b.ohvat_sltu,
                           b.ohvat_orpon,
                           b.ohvat_flat,--case when b.ohvat_flat>5000 then 1 else b.ohvat_flat end ohvat_flat,
                           b.new_building_flag,
                           b.postalcode,
                           b.subject_type,-------*
                           b.subject_name,-------*
                           b.city_id,-------*
                           b.city_type,-------*
                           ci.city_name,-------*
                           --b.city_area_type,
                           --b.city_area_name,
                           --b.area_type,
                           --b.area_name,
                           --a.operation_date,
                           b.street_type,
                           b.street_name,
                           b.house_number,
                           b.build_number,
                           
                           b.tech_name,
                           b.me,
                           b.ze
                           
                           from edw_prod.edw_sb_b2c_ural.adr_sltu2 b 
                            --join edw_prod.edw_sb_b2c_ural.orpon_operation_date a on a.orpon_code=b.orpon --and a.operation_date is not null 
                            left join (select    b.city_id,     max(b.city_name) city_name
                                               from edw_prod.edw_sb_b2c_ural.adr_sltu2 b 
                                               where b.city_id is not null and b.city_name is not null
                                               group by b.city_id
                                               ) ci on ci.city_id=b.city_id
                           where b.city_id is not null                   
                           group by 
                           b.orpon,
                           --a.mrf_id,
                           b.rf_id,-------*
                           full_address,
                           b.house_area_type,
                           b.ohvat_sltu,
                           b.ohvat_orpon,
                           b.ohvat_flat,--case when b.ohvat_flat>5000 then 1 else b.ohvat_flat end ohvat_flat,
                           b.new_building_flag,
                           b.postalcode,
                           b.subject_type,-------*
                           b.subject_name,-------*
                           b.city_id,-------*
                           b.city_type,-------*
                           ci.city_name,-------*
                           --b.city_area_type,
                           --b.city_area_name,
                           --b.area_type,
                           --b.area_name,
                           --a.operation_date,
                           b.street_type,
                           b.street_name,
                           b.house_number,
                           b.build_number,
                           
                           b.tech_name,
                           b.me,
                           b.ze
                           
                           --limit 100
                           ) sl on sl.orpon::numeric=s.orpon_code::numeric
                          -- and sl.city_id=s.city_id

                                               
  -- дата ввода емкости
    left join (select od.*, 1 q from edw_prod.edw_sb_b2c_ural.orpon_operation_date od) od on od.orpon_code::numeric=s.orpon_code::numeric

    /*
-- справочник 60К-уникальные global_id
    left join edw_sb_b2c_ural.soo_orpon_dist_global dd on dd.global_id::numeric = case when hh.city_id is not null then hh.city_id
                                                                                                                              when sl.city_id is not null then sl.city_id
                                                                                                                              when hg.global_id is not null then hg.global_id
                                                                                                                              else null end                      
*/
                                                                                                                              
                                                                                                                              
-----------------------------------------------
-- СПР 60К
--1
/*LEFT JOIN (SELECT soo_id, mrf, rf, global_id
                                               FROM edw_sb_b2c_ural.soo_orpon wd 
                                               GROUP BY soo_id, mrf, rf, global_id                                                                                                  
                                               ) wd ON wd.mrf=b.macroregion_name and wd.soo_id::varchar=   case when coalesce(a.clid,'0')!='0' then coalesce(a.clid,'0') 
                                                                                                                                                                                                        when coalesce(aa.clid,'0')!='0' then coalesce(aa.clid,'0')
                                                                                                                                                                                                        else coalesce(ug.code,'0') end*/
             
LEFT JOIN (SELECT mrf, rf, global_id FROM  edw_sb_b2c_ural.soo_orpon_n1 wd GROUP BY mrf, rf, global_id ) wd  ON  wd.global_id::numeric = case when hh.city_id is not null then hh.city_id
                                                                                                                                                                                                                                                                                                when sl.city_id is not null then sl.city_id
                                                                                                                                                                                                                                                                                                when hg.global_id is not null then hg.global_id
                                                                                                                                                                                                                                                                                                else null end                     

--2
LEFT JOIN edw_sb_b2c_ural.fab_city_cs_mo mo ON mo.city_id::numeric = case when hh.city_id is not null then hh.city_id
                                                                                                                                                                                                                                                                                                when sl.city_id is not null then sl.city_id
                                                                                                                                                                                                                                                                                                when hg.global_id is not null then hg.global_id
                                                                                                                                                                                                                                                                                                else null end 

--3
/*LEFT JOIN (SELECT rf, rd, liga, pr_top12
                                                                                 FROM edw_sb_b2c_ural.soo_orpon wd 
                                                                                 GROUP BY rf, rd, liga, pr_top12                                                                                                   
                                          ) rd ON rd.rf=decode(b.region_name,'АИСТ АО','Самарский филиал','Башинформсвязь ОАО','Республика Башкортостан',b.region_name)                                          
                                               */
             
--  Бюджетная единица
                                  
left join (SELECT decode(bu.rf,'АИСТ АО','Самарский филиал','Башинформсвязь ОАО','Республика Башкортостан',bu.rf) rf , bu.be FROM edw_prod.edw_sb_b2c_ural.rf_be bu
                      GROUP BY decode(bu.rf,'АИСТ АО','Самарский филиал','Башинформсвязь ОАО','Республика Башкортостан',bu.rf), bu.be
                      ) bu on bu.rf=mo.rf_orpon
                    
                                                                                                                                    
                           
             
--edw_sb_b2c_ural.tin_pred_p3_shpd_2                       
  -- подтягиваем натуралку и доходы ШПД             
                    
                      
     left join (select --shh.serv_id,
                           --shh.p1_period,
                           --shh.p2_mrf_id,
                           --shh.p3_rf_id,
                --shh.p1_period,
                           trim(shh.hgid2) hgid2,
                           --shh.global_id,
                           --p4_city,
                           sum(shh.мигр_на_оптику) мигр_на_оптику,
                           sum(shh.мигр_с_оптики) мигр_с_оптики,
                           sum(shh.bn) bn,
                           sum(shh.bk) bk,
                           sum(shh.pod) pod,
                           sum(shh.отток_decode) отток_decode,
                           sum(shh.doh) doh,
                           sum(shh.inst) inst,
                           
                  sum(shh.other_minus) other_minus,
                  sum(shh.gar) gar,                               
                           
                           sum(shh.b_6m_prev) b_6m_prev,
                           sum(shh.b_6m) b_6m,
                           -- аладдин
                           sum(shh.bn_t2) bn_t2,
                           sum(shh.bk_t2) bk_t2,
                           sum(shh.pod_t2) pod_t2,
                           sum(shh.отток_decode_t2) отток_decode_t2,
                           sum(shh.b_6m_prev_t2) b_6m_prev_t2,
                           sum(shh.b_6m_t2) b_6m_t2,
                           
                           sum(shh.bn_konv) bn_konv,
                           sum(shh.b_6m_prev_konv) b_6m_prev_konv,
                           sum(shh.bk_konv) bk_konv,
                           sum(shh.b_6m_konv) b_6m_konv,
                           sum(shh.pod_konv) pod_konv,     
                           sum(shh.d_mvno) d_mvno
                           
                           from  edw_sb_b2c_ural.tin_pred_p3_shpd_2 shh
                           where shh.p1_period=${YYYYMM}
                           group by --shh.serv_id,
                           --shh.p1_period,
                           --shh.p2_mrf_id,
                           --shh.p3_rf_id,
                           --shh.p1_period,
                           trim(shh.hgid2)
                           --shh.global_id
                           --limit  100
                           ) shh on shh.hgid2::numeric=s.orpon_code::numeric
                                    --and shh.global_id::numeric=s.city_id
                                    --and shh.p1_period=s.period
             
                           
  -- подтягиваем натуралку и доходы    IPTV                
     left join (select --ipp.serv_id,
                           --ipp.p1_period,
                           --ipp.p2_mrf_id,
                           --ipp.p3_rf_id,
                --ipp.p1_period,  
                           trim(ipp.hgid2) hgid2,
                           --ipp.global_id,
                           --p4_city,
                           sum(ipp.bn) bn,
                           sum(ipp.bk) bk,
                           sum(ipp.pod) pod,
                           sum(ipp.отток_decode) отток_decode,
                           sum(ipp.doh) doh,
                           sum(ipp.inst) inst,
                           
                       sum(ipp.gar) gar,                         
                           
                           sum(ipp.b_6m_prev) b_6m_prev,
                           sum(ipp.b_6m) b_6m,
                                                      
                           sum(ipp.bn_konv) bn_konv,
                           sum(ipp.b_6m_prev_konv) b_6m_prev_konv,
                           sum(ipp.bk_konv) bk_konv,
                           sum(ipp.b_6m_konv) b_6m_konv,
                           sum(ipp.pod_konv) pod_konv                           
                           
                           from  edw_sb_b2c_ural.tin_pred_p3_iptv_2     ipp
                           where ipp.p1_period=${YYYYMM}
                           group by --ipp.serv_id,
                           --ipp.p1_period,
                           --ipp.p2_mrf_id,
                           --ipp.p3_rf_id,
                           --ipp.p1_period,
                           trim(ipp.hgid2)
                           --ipp.global_id
                           ) ipp on ipp.hgid2::numeric=s.orpon_code::numeric   
                                   -- and ipp.global_id::numeric=s.city_id
                                    --and ipp.p1_period=s.period

  -- определение комбинированной даты
/*                  
       grant delete, insert, references, select, trigger, truncate, update on edw_prod.edw_sb_b2c_ural.tin_udal_3464853_2 to edw_prod_sb_b2c_ural_write_role;
                                                               

analyze edw_prod.edw_sb_b2c_ural.tin_udal_3464853_2

drop table edw_prod.edw_sb_b2c_ural.tin_udal_3464853_2

create table edw_prod.edw_sb_b2c_ural.tin_udal_3464853_2 as                            
    
                           --left join 
                           (                   
                           select 
                           s.orpon_code,
                           case when (shh.bk is not null or ipp.bk is not null)   and op.per is not null   and to_number(to_char(od.operation_date,'YYYYMM'),'999999') is not null 
                                                                                      then (case when op.per<=to_number(to_char(od.operation_date,'YYYYMM'),'999999') then op.per else to_number(to_char(od.operation_date,'YYYYMM'),'999999') end)
                                when (shh.bk is not null or ipp.bk is not null)   and op.per is not null   and to_number(to_char(od.operation_date,'YYYYMM'),'999999') is null                                                      
                                                                                      then op.per
                                when                                                  op.per is null   and to_number(to_char(od.operation_date,'YYYYMM'),'999999') is not null                                                      
                                                                                      then to_number(to_char(od.operation_date,'YYYYMM'),'999999')
                                else to_number(to_char(od.operation_date,'YYYYMM'),'999999') end k_date,
                           op.per,  -- минимальная дата оптического абонента   
                           op.per_p -- минимальная дата подключения оптического абонента
                           from 
                           (SELECT trim(a.orpon_code) orpon_code 
                           FROM edw_prod.edw_sb_b2c_ural.orpon_operation_date a
                           WHERE a.orpon_code is not null
                           GROUP BY trim(a.orpon_code)
                               union
                           select trim(f.hgid2) 
                           from edw_prod.edw_sb_b2c_ural.tin_cltu_pred_1 f -- таблица с домами в которых есть абоны оптики  -- и
                           where f.hgid2 is not null 
                           group by trim(f.hgid2)
                           ) s
                                               
                             -- дата ввода емкости
                               left join (select od.*, 1 q from edw_prod.edw_sb_b2c_ural.orpon_operation_date od) od on od.orpon_code::numeric=s.orpon_code::numeric
                           
                           --edw_sb_b2c_ural.tin_pred_p3_shpd_2                       
                             -- подтягиваем натуралку и доходы ШПД             
                                left join (select trim(shh.hgid2) hgid2,
                                                      sum(shh.bk) bk
                                                      from  edw_sb_b2c_ural.tin_pred_p3_shpd_2 shh
                                                      group by trim(shh.hgid2)
                                                      ) shh on shh.hgid2::numeric=s.orpon_code::numeric
                                                      
                             -- подтягиваем натуралку и доходы    IPTV                
                                left join (select trim(ipp.hgid2) hgid2,
                                                      sum(ipp.bk) bk
                                                      from  edw_sb_b2c_ural.tin_pred_p3_iptv_2 ipp
                                                      group by trim(ipp.hgid2)
                                                      ) ipp on ipp.hgid2::numeric=s.orpon_code::numeric     
                                        
                                                      
                                  left join (SELECT trim(a.hgid2) hgid2, 
                                            min(a.p1_period) filter (where coalesce(a.p23_qnt_str_rp_shpd,0) +
                                                                           coalesce(a.p24_qnt_end_rp_shpd,0) +
                                                                           coalesce(a.p82_qnt_str_rp_iptv,0) +
                                                                           coalesce(a.p83_qnt_end_rp_iptv,0) +
                                                                           coalesce(a.new_abns,0) +
                                                                           coalesce(a.churn_abns,0)>0) per,
                                            min(a.p1_period) filter (where COALESCE(a.new_abns,0)>0) per_p                               
                                                           FROM edw_prod.edw_sb_b2c_ural.tin_udal_14_ a
                                                      where 1=1 
                                                            and a.serv_id in (2,3)
                                                            and a.tech_id in (1,2,4)
                                                            and a.hgid2!='0' 
                                                            and a.hgid2 is not null
                                                      group by trim(a.hgid2)
                                                      
                                                      ) op on op.hgid2=s.orpon_code
                                                      
                                                      
                           group by
                           s.orpon_code,
                           case when (shh.bk is not null or ipp.bk is not null)   and op.per is not null   and to_number(to_char(od.operation_date,'YYYYMM'),'999999') is not null 
                                                                                      then (case when op.per<=to_number(to_char(od.operation_date,'YYYYMM'),'999999') then op.per else to_number(to_char(od.operation_date,'YYYYMM'),'999999') end)
                                when (shh.bk is not null or ipp.bk is not null)   and op.per is not null   and to_number(to_char(od.operation_date,'YYYYMM'),'999999') is null                                                      
                                                                                      then op.per
                                when                                                  op.per is null   and to_number(to_char(od.operation_date,'YYYYMM'),'999999') is not null                                                      
                                                                                      then to_number(to_char(od.operation_date,'YYYYMM'),'999999')
                                else to_number(to_char(od.operation_date,'YYYYMM'),'999999') END,
                           op.per,
                           op.per_p
                           ) kd */
                           left join edw_prod.edw_sb_b2c_ural.tin_udal_3464853_2 kd on kd.orpon_code=s.orpon_code 
                           
                           
       
-- последняя дата                       
left join edw_prod.edw_sb_b2c_ural.orpon_last_date ld on ld.orpon_code=s.orpon_code

/*
mrf_id numeric
orpon_code varchar
max_period timestamp      */                  
                           
                           
--where {YYYYMM} =202312--wd.soo_id is not null
--s.orpon_code in ('248505','278413') --Хандыга
--is not null
--and s.city_id is not null

--hh.adr_adm_ter is null
--and sl.full_address is not null
--and hh.postalcode is not null

--hh.adr_adm_ter is null and hh.postalcode is null and    hh.shortname_7 is null and       hh.formalname_7 is null and     hh.housenum is null 
/*
and s.orpon_code in ('103778253',
'103255119',
'103195345',
'103195346',
'103195250',
'106643056',
'99859044')*/


group by
--s.period,
s.orpon_code,
case when hh.city_id is not null then hh.city_id
     when sl.city_id is not null then sl.city_id
     when hg.global_id is not null then hg.global_id
     else null end ,
decode(wd.mrf, NULL,chr(1147)||'Не определено', wd.mrf) ,
decode(bu.rf, NULL,chr(1147)||'Не определено', bu.rf) ,
decode(bu.be, NULL,chr(1147)||'Не определено', bu.be) ,
decode(mo.sc_name, NULL,chr(1147)||'Не определено', mo.sc_name) ,
chr(1147)||'Не определено' ,
decode(mo.region_orpon, NULL,chr(1147)||'Не определено', mo.region_orpon) ,
decode(mo.mo, NULL,chr(1147)||'Не определено',mo.mo) ,
decode(mo.city_name, NULL,chr(1147)||'Не определено',mo.city_name) ,
chr(1147)||'Не определено'  ,
chr(1147)||'Не определено'  ,
decode(mo.type_popul, NULL,chr(1147)||'Не определено',mo.type_popul) ,
decode(mo.type, NULL,chr(1147)||'Не определено',mo.type) ,
decode(mo.city_popul::text, NULL,chr(1147)||'Не определено',mo.city_popul::text) ,
sl.rf_id,-------*
decode(sl.house_area_type,   0,'частный',   1,'не частный',   chr(1147)||'Не определено') ,
case when sl.ohvat_flat is not null and sl.ohvat_flat>0 then 1
     else 0 end ,
coalesce(sl.new_building_flag,0) ,
coalesce(nn.type_novostr,'0') ,
sl.subject_type,-------*
sl.subject_name,-------*
sl.city_id ,-------*
sl.city_type,-------*
sl.city_name,-------*
decode(od.q,1,1,0,0,null,0,od.q) ,
kd.per,
to_number(to_char(od.operation_date,'YYYYMM'),'999999') ,
kd.k_date ,
edw_sb_b2c_ural.get_months(kd.per_p::integer, ${YYYYMM}::integer),
case when kd.k_date <201801 
          or kd.k_date > 202612 
          or kd.k_date is null then 'До 2018г.' 
          else substr(kd.k_date::varchar,1,4) end  ,     
case when kd.k_date <201801 
          or kd.k_date > 202612 
          or kd.k_date is null then 'До 2018г.' 
          else decode(to_number(substr(kd.k_date::varchar,5,2),'99') , 1, substr(kd.k_date::varchar,1,4)||'q1',
                                                                                                            2, substr(kd.k_date::varchar,1,4)||'q1',
                                                                                                            3, substr(kd.k_date::varchar,1,4)||'q1',
                                                                                                            4, substr(kd.k_date::varchar,1,4)||'q2',
                                                                                                            5, substr(kd.k_date::varchar,1,4)||'q2',
                                                                                                            6, substr(kd.k_date::varchar,1,4)||'q2',
                                                                                                            7, substr(kd.k_date::varchar,1,4)||'q3',
                                                                                                            8, substr(kd.k_date::varchar,1,4)||'q3',
                                                                                                            9, substr(kd.k_date::varchar,1,4)||'q3',
                                                                                                            10, substr(kd.k_date::varchar,1,4)||'q4',
                                                                                                            11, substr(kd.k_date::varchar,1,4)||'q4',
                                                                                                            12, substr(kd.k_date::varchar,1,4)||'q4',
                                                                                                            '') 
          end ,          
case when kd.k_date is null then -1--chr(1147)||'Не определено'
     when edw_sb_b2c_ural.months_between(to_date(kd.k_date::varchar,'YYYYMM'), to_date(${YYYYMM}::varchar,'YYYYMM'))>60
          or edw_sb_b2c_ural.months_between(to_date(kd.k_date::varchar,'YYYYMM'), to_date(${YYYYMM}::varchar,'YYYYMM'))<0 
          --or od.operation_date is null
          then 999--'Больше 5 лет'
      else (edw_sb_b2c_ural.months_between(to_date(kd.k_date::varchar,'YYYYMM'), to_date(${YYYYMM}::varchar,'YYYYMM')))--::varchar 
      end ,      
case WHEN shh.bk IN (1,2) THEN '10 1-2 абонента'
     when od.q is null then '9 Не пройдено оптикой'
     when (case when sl.ohvat_flat is not null and sl.ohvat_flat>0 then 1 else 0 end)=0 then '8 Охват не определен'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)=0 then '1 0%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0     and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.1    then '2 0,01%...10%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.1   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.2    then '3 10,01%...20%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.2   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.3    then '4 20,01%...30%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.3   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.4    then '5 30,01%...40%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.4   and    coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)<=0.5    then '6 40,01%...50%'
     when coalesce(shh.bk,0)/(case when coalesce(sl.ohvat_flat,0)>5000 then 1 else coalesce(sl.ohvat_flat,0) end)>0.5   then '7 >50%'
     else '' end ,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.full_address else hh.adr_adm_ter end ,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.postalcode else hh.postalcode end ,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.street_type else hh.shortname_7 end ,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.street_name else hh.formalname_7 end ,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.house_number else hh.housenum end ,
case when hh.adr_adm_ter is null and hh.postalcode is null and hh.shortname_7 is null and hh.formalname_7 is null     then sl.build_number else hh.buildnum end ,

decode(hh.residental_name, null, chr(1147)||'Не определено', hh.residental_name) ,
decode(hh.residental_type_name, null, chr(1147)||'Не определено', hh.residental_type_name) ,
decode(hh.student_residence, 'ДА', '1', null, '0', hh.student_residence),

case when hh.city_id_2 is not null then hh.city_id_2
     when sl.city_id is not null then sl.city_id
     when hg.global_id is not null then hg.global_id
     else null end ,

case when hh.city_formalname_2::varchar is not null then hh.city_formalname_2::varchar  
     when mo.city_name is not null then mo.city_name
     else chr(1147)||'Не определено' end,

hh.city_shortname_2 ,
sl.tech_name,

hh.ob_ned_id, -- объект недвижимости из adr3
case when ug.ob_ned_id is not null then 1 else 0 end ,
case when ug.ob_ned_id is null or ug.orponid=1 then 1 else 0 end ,

nn.SK_MAME ,
nn.DOP_USL ,
nn.OTDELKA ,
nn.KONKURENT_CNT 

) 




