*** Variables ***
# Select the School
${CRD_SCHOOL}                                   //a[contains(@class, 'school-card')][.//h5[text()='{}']]

# Select the Program
${CRD_PROGRAM}                                  //a[contains(@class,'info-card') and contains(.,'{}')]

# Information Page
${BTN_INFORMATION_SIGN_IN}                      xpath=//a[contains(text(), 'เข้าสู่ระบบ')]

# Sign In Page
${TXT_SIGN_IN_USERNAME}                         xpath=//*[@name='username']
${TXT_SIGN_IN_PASSWORD}                         xpath=//*[@name='password']
${BTN_SIGN_IN_SIGN_IN}                          xpath=//button[contains(text(), 'เข้าสู่ระบบ')]
${MDL_SIGN_IN_SIGN_IN_SUCCESS}                  xpath=//div[contains(@class, 'swal2-popup')][.//h2[@id='swal2-title' and text()='เข้าสู่ระบบสำเร็จ']]
${BTN_SIGN_IN_OKAY}                             xpath=//button[contains(@class, 'swal2-confirm') and text()='ตกลง']
${LNK_SIGN_IN_SIGN_UP}                          xpath=//a[text()='ลงทะเบียนเข้าสู่ระบบ']

# Sign Up Page
${TXT_SIGN_UP_FIRST_NAME}                       xpath=//input[@name='first_name_th']
${TXT_SIGN_UP_LAST_NAME}                        xpath=//input[@name='last_name_th']
${TXT_SIGN_UP_NATIONAL_ID}                      xpath=//input[@id='txtCitizenId']
${TXT_SIGN_UP_EMAIL}                            xpath=//input[@name='email']
${TXT_SIGN_UP_PHONE}                            xpath=//input[@name='moblie_contact_no']
${MDL_SIGN_UP_POLICY_ACCEPTANCE}                xpath=//div[contains(@class, 'modal-content')][.//h5[@id='pdpaModalLabel' and contains(text(), 'หนังสือให้ความยินยอม')]]
${BTN_SIGN_UP_ACCEPT}                           xpath=//div[@class='modal-footer']//a[contains(@class, 'btn-success') and text()='ยอมรับ']
${BTN_SIGN_UP_SIGN_UP}                          xpath=//button[@id='btnSubmit']
${MDL_SIGN_UP_SIGN_UP_SUCCESS}                  xpath=//div[contains(@class, 'swal2-popup')][.//h2[@id='swal2-title' and text()='สำเร็จ']]
${MDL_SIGN_UP_SIGN_UP_SUCCESS_DESC_PHONE}       xpath=//div[@id='swal2-content']//u[2]
${BTN_SIGN_UP_MDL_SIGN_UP_SUCCESS_OKAY}         xpath=//button[contains(@class, 'swal2-confirm') and text()='ตกลง']

# Navigation
${NAV_APPLICATION_LIST}                         //a[@href='/Applicant/UserApplicantList']

# Home / Select the Course
${EXP_MAIN_COURSE}                              //button[contains(.,'{0}')]
${LST_SUB_COURSE}                               //button[contains(.,'{0}')]/ancestor::div[contains(@class,'accordion-item')]//a[contains(.,'{1}')]

##### Application ##### --------------------------------------------------------------
# Personal Info
${LBL_STUDENT_HEADER}                           xpath=//div[@id='step-1']//h3[contains(text(),'ข้อมูลผู้สมัคร')]
${UPL_STUDENT_PHOTO}                            xpath=//div[@id='step-1']//input[@data-field-key='image_admission_picture']
${DDL_STUDENT_TITLE}                            xpath=//div[@id='step-1']//select[@data-field-default='Title']
${TXT_STUDENT_FIRST_NAME}                       xpath=//div[@id='step-1']//input[@data-field-key='first_name_th']
${TXT_STUDENT_LAST_NAME}                        xpath=//div[@id='step-1']//input[@data-field-key='last_name_th']
${DDL_STUDENT_GENDER}                           xpath=//div[@id='step-1']//select[@data-field-default='Gender']
${TXT_STUDENT_PHONE}                            xpath=//div[@id='step-1']//input[@data-field-key='moblie_contact_no']
${TXT_STUDENT_NATIONAL_ID_NO}                   xpath=//div[@id='step-1']//input[@data-field-key='id_card_number']
${TXT_STUDENT_EMAIL}                            xpath=//div[@id='step-1']//input[@data-field-default='Email']
${DTP_STUDENT_DATE_OF_BIRTH}                    xpath=//div[@id='step-1']//input[@data-field-default='birth_date']
${DDL_STUDENT_RELIGION}                         xpath=//div[@id='step-1']//select[@data-field-default='Religion']
${DDL_STUDENT_RACE}                             xpath=//div[@id='step-1']//select[@data-field-default='Race']
${DDL_STUDENT_NATIONALITY}                      xpath=//div[@id='step-1']//select[@data-field-default='Nationality']
${BTN_STUDENT_NEXT}                             xpath=//div[@id='step-1']//button[@data-next='step-2-tab']

# Address
${LBL_ADDRESS_HEADER}                           xpath=//div[@id='step-2']//h3[text()='ข้อมูลที่อยู่']
${TXT_ADDRESS_REGIST_ADDRESS_NO}                xpath=//div[@id='step-2']//input[@data-field-default='address_no'and @data-field-group='houseRegisterAddress']
${TXT_ADDRESS_REGIST_VILLAGE_NO}                xpath=//div[@id='step-2']//input[@data-field-default='village_no'and @data-field-group='houseRegisterAddress']
${TXT_ADDRESS_REGIST_ALLEY}                     xpath=//div[@id='step-2']//input[@data-field-default='alley'and @data-field-group='houseRegisterAddress']
${TXT_ADDRESS_REGIST_STREET}                    xpath=//div[@id='step-2']//input[@data-field-default='street'and @data-field-group='houseRegisterAddress']
${DDL_ADDRESS_REGIST_PROVINCE}                  xpath=//div[@id='step-2']//select[@data-field-default='province'and @data-field-group='houseRegisterAddress']
${DDL_ADDRESS_REGIST_DISTRICT}                  xpath=//div[@id='step-2']//select[@data-field-default='district'and @data-field-group='houseRegisterAddress']
${DDL_ADDRESS_REGIST_SUB_DISTRICT}              xpath=//div[@id='step-2']//select[@data-field-default='subdistrict'and @data-field-group='houseRegisterAddress']
${TXT_ADDRESS_REGIST_POST_CODE}                 xpath=//div[@id='step-2']//input[@data-field-default='zipcode'and @data-field-group='houseRegisterAddress']
${CHK_ADDRESS_SAME_AS_REGIST}                   //input[@data-field-default='copy_current_address']
${BTN_ADDRESS_NEXT}                             xpath=//div[@id='step-2']//button[@data-next='step-3-tab']

${BTN_PREFERENCE_CONFIRM}                       xpath=//button[contains(@class,'btn-submit')]
# Modal
${LBL_FORM_POP_UP_SUCCESS}                      xpath=//div[@role='dialog']//h2[text()='ใบสมัครของคุณ ถูกบันทึกแล้ว']
${BTN_FORM_POP_UP_SUCCESS_OKAY}                 xpath=//button[text()='ตกลง']

# Application List
${BTN_APPLICATION_LIST_DETAIL}                  //tr[.//h6[normalize-space(text())='{0} {1}']]//button[normalize-space(.)='ดู']
