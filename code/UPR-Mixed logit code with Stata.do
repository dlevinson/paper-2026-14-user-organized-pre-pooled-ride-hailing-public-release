gen upr = 0
replace upr = 1 if inlist(alt,"Ridesharing (Campus, 1 person)","Ridesharing (Campus, 2 people)","Ridesharing (Campus, 3 people)","Ridesharing (Campus, 1 person) + metro","Ridesharing (Campus, 2 people) + metro") | inlist(alt,"Ridesharing to Hongqiao & Airport Line 1 (1 person)","Ridesharing to Hongqiao & Airport Line 1 (2 people)","Metro + Ridesharing (Campus, 1 person)","Metro + Ridesharing (Campus, 2 people)","Airport Line 1 to Hongqiao + Ridesharing (Campus, 1 person)") | alt=="Airport Line 1 to Hongqiao + Ridesharing (Campus, 2 people)"

tab upr

gen upr_departure_time      = departure_time * upr
gen upr_direction           = direction * upr
gen upr_tripdistancegroup   = tripdistancegroup * upr
gen upr_doc_online          = doc_online * upr
gen upr_chatgroup           = chatgroup * upr
gen upr_platform_offcampus  = platform_offcampus * upr
gen upr_ridehailing         = ridehailing * upr
gen upr_sharedbike          = sharedbike * upr
gen upr_metro               = metro * upr
gen upr_bus                 = bus * upr
gen upr_drivingownvehicle   = drivingownvehicle * upr
gen upr_ridepooling         = ridepooling * upr
gen upr_paymore_time        = paymore_time * upr
gen upr_convenient_uni      = convenient_uni * upr
gen upr_agree_climate       = agree_climate * upr
gen upr_eff_publictrans     = eff_publictrans * upr
gen upr_eff_encouragers     = eff_encouragers * upr
gen upr_eff_reducecarsrh    = eff_reducecarsrh * upr
gen upr_privacy_daily       = privacy_daily * upr
gen upr_privacyrisk_posting = privacyrisk_posting * upr
gen upr_infoleakage_rs      = infoleakage_rs * upr
gen upr_privacy_destination = privacy_destination * upr
gen upr_trust_fellowrs      = trust_fellowrs * upr
gen upr_safety_stranger     = safety_stranger * upr
gen upr_agree_rs_schoolmates = agree_rs_schoolmates * upr
gen upr_overallsatisfaction = overallsatisfaction * upr
gen upr_age                 = age * upr
gen upr_privatecar          = privatecar * upr
gen upr_major               = major * upr
gen upr_status              = status * upr
gen upr_monthlyincome       = monthlyincome * upr
gen upr_gender              = gender * upr
gen upr_gender_male         = gender_male * upr
gen upr_gender_female       = gender_female * upr
gen upr_livingexpenses      = livingexpenses * upr
gen upr_usedridesharing     = usedridesharing * upr



* FIRST TRY

mixlogit choice upr_departure_time upr_tripdistancegroup upr_sharedbike upr_bus upr_eff_publictrans upr_eff_encouragers upr_privacyrisk_posting upr_trust_fellowrs upr_age upr_status upr_livingexpenses  , group(obs_id) id(respondent_id) rand(cost time) nrep(500)



* BASE MODEL


mixlogit choice upr  , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


* BASE MODEL + SOCIO FACTOR

mixlogit choice upr upr_age upr_gender_female upr_status upr_livingexpenses upr_privatecar upr_usedridesharing upr_departure_time upr_direction upr_tripdistancegroup  , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


* BASE MODEL + SOCIO FACTOR + SPECIAL FACTOR


mixlogit choice upr upr_age upr_gender_female upr_status upr_livingexpenses upr_privatecar upr_usedridesharing upr_departure_time upr_direction upr_tripdistancegroup upr_chatgroup upr_doc_online upr_agree_rs_schoolmates upr_trust_fellowrs upr_privacyrisk_posting upr_infoleakage_rs upr_privacy_destination upr_safety_stranger , group(obs_id) id(respondent_id) rand(cost time) nrep(500)



* BASE MODEL

mixlogit choice upr  , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


* BASE MODEL TEST 1


mixlogit choice upr_departure_time upr_tripdistancegroup upr upr_age upr_privatecar upr_major upr_gender_female upr_livingexpenses upr_usedridesharing  upr_direction   , group(obs_id) id(respondent_id) rand(cost time) nrep(500)

* BASE MODEL TEST 2

mixlogit choice upr upr_departure_time upr_tripdistancegroup  upr_age upr_privatecar upr_major upr_gender_female upr_livingexpenses upr_usedridesharing  upr_direction   upr_doc_online upr_chatgroup upr_platform_offcampus upr_ridehailing upr_sharedbike upr_metro upr_bus upr_drivingownvehicle upr_ridepooling upr_paymore_time upr_convenient_uni upr_agree_climate upr_eff_publictrans upr_eff_encouragers upr_eff_reducecarsrh upr_privacy_daily upr_privacyrisk_posting upr_infoleakage_rs upr_privacy_destination upr_trust_fellowrs upr_safety_stranger upr_agree_rs_schoolmates , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


mixlogit choice upr upr_departure_time upr_tripdistancegroup  upr_age upr_privatecar upr_major upr_gender_female upr_livingexpenses upr_usedridesharing  upr_direction  upr_chatgroup upr_platform_offcampus upr_ridehailing upr_sharedbike upr_metro upr_bus upr_drivingownvehicle upr_ridepooling upr_paymore_time upr_convenient_uni upr_agree_climate upr_eff_publictrans upr_eff_encouragers upr_eff_reducecarsrh  upr_privacyrisk_posting  upr_safety_stranger upr_agree_rs_schoolmates , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


mixlogit choice upr upr_departure_time upr_tripdistancegroup  upr_age upr_privatecar upr_major upr_gender_female upr_livingexpenses upr_usedridesharing  upr_direction upr_paymore_time upr_convenient_uni upr_agree_climate upr_eff_publictrans upr_eff_encouragers upr_eff_reducecarsrh  upr_privacyrisk_posting  upr_safety_stranger upr_agree_rs_schoolmates , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


mixlogit choice upr upr_departure_time upr_tripdistancegroup  upr_age upr_privatecar upr_major upr_gender_female upr_livingexpenses upr_usedridesharing  upr_direction upr_paymore_time upr_convenient_uni upr_agree_climate upr_eff_publictrans upr_eff_encouragers upr_eff_reducecarsrh  upr_safety_stranger upr_agree_rs_schoolmates , group(obs_id) id(respondent_id) rand(cost time) nrep(500)

mixlogit choice upr upr_departure_time upr_tripdistancegroup  upr_age upr_privatecar upr_major upr_gender_female upr_livingexpenses upr_usedridesharing upr_chatgroup upr_ridehailing upr_sharedbike upr_ridepooling upr_paymore_time upr_eff_publictrans upr_eff_encouragers  upr_privacyrisk_posting upr_trust_fellowrs upr_agree_rs_schoolmates , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


* DFFERENCE TEST BETWEEN SUB GROUP

mixlogit choice upr_departure_time upr_tripdistancegroup upr_age upr_major upr_livingexpenses upr_bus upr_chatgroup upr_sharedbike upr_ridepooling upr_convenient_uni upr_eff_publictrans upr_eff_encouragers upr_privacy_daily upr_privacyrisk_posting upr_privacy_destination upr_trust_fellowrs upr_agree_rs_schoolmates  , group(obs_id) id(respondent_id) rand(cost time) nrep(500)


* Extract mean coefficients

scalar b_upr                     = _b[Mean:upr]
scalar b_upr_age                 = _b[Mean:upr_age]
scalar b_upr_gender_female       = _b[Mean:upr_gender_female]
scalar b_upr_status              = _b[Mean:upr_status]
scalar b_upr_livingexpenses      = _b[Mean:upr_livingexpenses]
scalar b_upr_privatecar          = _b[Mean:upr_privatecar]
scalar b_upr_usedridesharing     = _b[Mean:upr_usedridesharing]
scalar b_upr_departure_time      = _b[Mean:upr_departure_time]
scalar b_upr_direction           = _b[Mean:upr_direction]
scalar b_upr_tripdistancegroup   = _b[Mean:upr_tripdistancegroup]

scalar b_upr_chatgroup           = _b[Mean:upr_chatgroup]
scalar b_upr_doc_online          = _b[Mean:upr_doc_online]
scalar b_upr_agree_rs_schoolmates = _b[Mean:upr_agree_rs_schoolmates]
scalar b_upr_trust_fellowrs      = _b[Mean:upr_trust_fellowrs]
scalar b_upr_privacyrisk_posting = _b[Mean:upr_privacyrisk_posting]
scalar b_upr_infoleakage_rs      = _b[Mean:upr_infoleakage_rs]
scalar b_upr_privacy_destination = _b[Mean:upr_privacy_destination]
scalar b_upr_safety_stranger     = _b[Mean:upr_safety_stranger]

scalar b_cost                    = _b[Mean:cost]
scalar b_time                    = _b[Mean:time]

gen double xb_hat = ///
    b_upr*upr + ///
    b_upr_age*upr_age + ///
    b_upr_gender_female*upr_gender_female + ///
    b_upr_status*upr_status + ///
    b_upr_livingexpenses*upr_livingexpenses + ///
    b_upr_privatecar*upr_privatecar + ///
    b_upr_usedridesharing*upr_usedridesharing + ///
    b_upr_departure_time*upr_departure_time + ///
    b_upr_direction*upr_direction + ///
    b_upr_tripdistancegroup*upr_tripdistancegroup + ///
    b_upr_chatgroup*upr_chatgroup + ///
    b_upr_doc_online*upr_doc_online + ///
    b_upr_agree_rs_schoolmates*upr_agree_rs_schoolmates + ///
    b_upr_trust_fellowrs*upr_trust_fellowrs + ///
    b_upr_privacyrisk_posting*upr_privacyrisk_posting + ///
    b_upr_infoleakage_rs*upr_infoleakage_rs + ///
    b_upr_privacy_destination*upr_privacy_destination + ///
    b_upr_safety_stranger*upr_safety_stranger + ///
    b_cost*cost + ///
    b_time*time
	
preserve


gen double xb_low  = xb_hat - b_upr_agree_rs_schoolmates*upr_agree_rs_schoolmates ///
                           + b_upr_agree_rs_schoolmates*(upr*1)

gen double xb_high = xb_hat - b_upr_agree_rs_schoolmates*upr_agree_rs_schoolmates ///
                           + b_upr_agree_rs_schoolmates*(upr*5)

gen double exb_low  = exp(xb_low)
gen double exb_high = exp(xb_high)

bysort obs_id: egen double denom_low  = total(exb_low)
bysort obs_id: egen double denom_high = total(exb_high)

bysort obs_id: egen double numer_low  = total(exb_low*upr)
bysort obs_id: egen double numer_high = total(exb_high*upr)

gen double p_upr_low_task  = numer_low/denom_low
gen double p_upr_high_task = numer_high/denom_high

* each obs_id has repeated same task probability; keep one row per task
bysort obs_id: keep if _n==1

sum p_upr_low_task
scalar p_low = r(mean)

sum p_upr_high_task
scalar p_high = r(mean)

di "Average predicted P(UPR family), low  = " %6.4f p_low
di "Average predicted P(UPR family), high = " %6.4f p_high
di "Change in probability (percentage points) = " %6.2f 100*(p_high-p_low)

restore


preserve

*-----------------------------*
* Counterfactual: low vs high
* for privacy_destination
*-----------------------------*

gen double xb_low  = xb_hat - b_upr_privacy_destination*upr_privacy_destination ///
                           + b_upr_privacy_destination*(upr*1)

gen double xb_high = xb_hat - b_upr_privacy_destination*upr_privacy_destination ///
                           + b_upr_privacy_destination*(upr*5)

gen double exb_low  = exp(xb_low)
gen double exb_high = exp(xb_high)

bysort obs_id: egen double denom_low  = total(exb_low)
bysort obs_id: egen double denom_high = total(exb_high)

bysort obs_id: egen double numer_low  = total(exb_low*upr)
bysort obs_id: egen double numer_high = total(exb_high*upr)

gen double p_upr_low_task  = numer_low/denom_low
gen double p_upr_high_task = numer_high/denom_high

bysort obs_id: keep if _n==1

sum p_upr_low_task
scalar p_low = r(mean)

sum p_upr_high_task
scalar p_high = r(mean)

di "Average predicted P(UPR family), low  = " %6.4f p_low
di "Average predicted P(UPR family), high = " %6.4f p_high
di "Change in probability (percentage points) = " %6.2f 100*(p_high-p_low)

restore
	
