*** Settings ***
Resource      Resource/Admission/Variables/variableGlobal.robot
Resource      Resource/Admission/Keywords/KeywordGlobal.robot
# Resource    Resource/Admin/Keywords/KeywordGlobal.robot
Resource      Resource/Admission/Keywords/KeywordST2.robot


*** Variables ***
${CUST_CODE}          ST2
${TD_SCHOOL_NAME}     โรงเรียนสกูลคอนเนค
${TD_PROGRAM_NAME}    โครงการสกูลคอนเนค
${TD_STUDENT_NID}
${TD_STUDENT_PASSWORD}    0878951332
${TD_MAIN_COURSE_NAME}    ทดสอบจ่ายเงิน
${TD_SUB_COURSE_NAME}     ทดสอบจ่ายเงิน
# ${TD_SUB_COURSE_ID}     M1S

${URL}    http://dev.tripleptech.com:9002/Home/Index


*** Test Cases ***
Open Admission Site And Sign In
    [Documentation]                                Open Admission Site And Sign In
    KeywordGlobal.Open Website                     ${URL}
    KeywordGlobal.Select The School And Program    ${TD_SCHOOL_NAME}                  ${TD_PROGRAM_NAME}
    Browser.Click                                  ${BTN_INFORMATION_SIGN_IN}
    Browser.Fill Text                              ${TXT_SIGN_IN_USERNAME}            ${TD_STUDENT_NID}
    Browser.Fill Text                              ${TXT_SIGN_IN_PASSWORD}            ${TD_STUDENT_PASSWORD}
    Browser.Click                                  ${BTN_SIGN_IN_SIGN_IN}

Select Main And Sub Course And Also Send Application
    [Documentation]                                            Select Main And Sub Course And Also Send Application
    KeywordGlobal.Select The Main And Sub Course               ${TD_MAIN_COURSE_NAME}                                  ${TD_SUB_COURSE_NAME}
    KeywordST2.Fill The Personal Info Into Application Form
    ...                                                        ${TD_STUDENT_NID}
    ...                                                        ${TD_MAIN_COURSE_NAME}
    ...                                                        ${TD_SUB_COURSE_NAME}
    KeywordST2.Fill Address Info Into Form                     ${TD_STUDENT_NID}                                       ${TD_MAIN_COURSE_NAME}    ${TD_SUB_COURSE_NAME}
    KeywordST2.Fill Parents Info Into Form                     ${TD_STUDENT_NID}                                       ${TD_MAIN_COURSE_NAME}    ${TD_SUB_COURSE_NAME}
    KeywordST2.Fill Preference Info Into Form                  ${TD_STUDENT_NID}                                       ${TD_MAIN_COURSE_NAME}    ${TD_SUB_COURSE_NAME}
    Browser.Wait For Elements State                            ${LBL_FORM_POP_UP_SUCCESS}                              visible
    Browser.Click                                              ${BTN_FORM_POP_UP_SUCCESS_OKAY}

Verify the Applicant Details
    [Documentation]                         Verify the Applicant Details after submit application form
    Browser.Click                           ${NAV_APPLICATION_LIST}
    Navigate To The Aplicant Datail Page    ${TD_MAIN_COURSE_NAME}                                        ${TD_SUB_COURSE_NAME}
