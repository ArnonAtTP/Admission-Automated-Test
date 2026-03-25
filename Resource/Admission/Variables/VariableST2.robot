*** Variables ***
# Education Info
${DDL_STUDENT_SCHOOL_PROVINCE}          xpath=//div[@id='step-1']//select[@data-field-default='province' and @data-field-group='schoolAddress']
${DDL_STUDENT_SCHOOL_DISTRICT}          xpath=//div[@id='step-1']//select[@data-field-default='district' and @data-field-group='schoolAddress']
${DDL_STUDENT_SCHOOL_SUB_DISTRICT}      xpath=//div[@id='step-1']//select[@data-field-default='subdistrict' and @data-field-group='schoolAddress']
${DDL_STUDENT_SCHOOL_NAME}              xpath=//div[@id='step-1']//select[@data-field-default='old_school' and @data-field-group='schoolAddress']
${TXT_STUDENT_SCHOOL_NAME}              xpath=//div[@id='step-1']//select[@data-field-default='Graduated School']/parent::div/following-sibling::div//input[@type='text']
${TXT_STUDENT_GPA}                      xpath=//div[@id='step-1']//input[@data-field-default='GPA']
${TXT_STUDENT_SCIENCE_GPA}              xpath=//div[@id='step-1']//input[@data-field-default='Science Grade']
${TXT_STUDENT_MATH_GPA}                 xpath=//div[@id='step-1']//input[@data-field-default='Math Grade']
# Application Info
${DDL_STUDENT_SCHOOL_TYPE}              xpath=//div[@id='step-1']//select[@data-field-default='School Type']
${DDL_STUDENT_LA_CASE}                  xpath=//div[@id='step-1']//select[@data-field-default='In the case of choosing the Arts-Language program']
${DDL_STUDENT_GRAD_FROM}                xpath=//div[@id='step-1']//select[@data-field-default='School graduated from']
${DDL_STUDENT_CATCHMENT_AREA}           xpath=//div[@id='step-1']//select[@data-field-default='In catchment area / Out of catchment area']
${DDL_STUDENT_CONDITION_TYPE}           xpath=//div[@id='step-1']//select[@data-field-default='Special Condition Type']
${TXT_STUDENT_TALENT_SUBJECT}           xpath=//div[@id='step-1']//input[@data-field-default='Subject Special Talent']
${TXT_STUDENT_TALENT}                   xpath=//div[@id='step-1']//input[@data-field-default='Special Talent']
${TXT_STUDENT_TALENT_DETAIL}            xpath=//div[@id='step-1']//input[@data-field-default='Detail']

# Parents
${LBL_PARENTS_HEADER}                   xpath=//div[@id='step-3']//h3[contains(text(),'ข้อมูลครอบครัว')]
# Father
${DDL_PARENTS_FATHER_TITLE}             xpath=//div[@id='step-3']//select[@data-field-default='title' and @data-field-group='fatherInfo']
${TXT_PARENTS_FATHER_FIRST_NAME}        xpath=//div[@id='step-3']//input[@data-field-key='first_name' and @data-field-group='fatherInfo']
${TXT_PARENTS_FATHER_LAST_NAME}         xpath=//div[@id='step-3']//input[@data-field-default='last_name' and @data-field-group='fatherInfo']
${TXT_PARENTS_FATHER_OCCUPATION}        xpath=//div[@id='step-3']//input[@data-field-default='occupation' and @data-field-group='fatherInfo']
${TXT_PARENTS_FATHER_PHONE}             xpath=//div[@id='step-3']//input[@data-field-default='phone' and @data-field-group='fatherInfo']
# Mother
${DDL_PARENTS_MOTHER_TITLE}             xpath=//div[@id='step-3']//select[@data-field-default='title' and @data-field-group='motherInfo']
${TXT_PARENTS_MOTHER_FIRST_NAME}        xpath=//div[@id='step-3']//input[@data-field-default='first_name' and @data-field-group='motherInfo']
${TXT_PARENTS_MOTHER_LAST_NAME}         xpath=//div[@id='step-3']//input[@data-field-default='last_name' and @data-field-group='motherInfo']
${TXT_PARENTS_MOTHER_OCCUPATION}        xpath=//div[@id='step-3']//input[@data-field-default='occupation' and @data-field-group='motherInfo']
${TXT_PARENTS_MOTHER_PHONE}             xpath=//div[@id='step-3']//input[@data-field-default='phone' and @data-field-group='motherInfo']
# Guardian
${DDL_PARENTS_GUARDIAN_RELATION}        xpath=//div[@id='step-3']//select[@data-field-default='Relation type' and @data-field-group='parentInfo']
${BTN_PARENTS_NEXT}                     xpath=//div[@id='step-3']//button[@data-next='step-4-tab']

# Preference
${LBL_PREFERENCE_HEADER}                xpath=//div[@id='step-4']//h3[contains(text(),'ข้อมูลหลักสูตร')]
${DDL_PREFERENCE_1ST}                   xpath=//div[@id='step-4']//select[@data-field-default='Preference 1']
${DDL_PREFERENCE_2ND}                   xpath=//div[@id='step-4']//select[@data-field-default='Preference 2']
