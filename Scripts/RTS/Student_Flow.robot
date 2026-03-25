*** Settings ***
Resource    ../../Resource/Admission/Variables/variableGlobal.robot
Resource    ../../Resource/Admission/Keywords/KeywordGlobal.robot
Resource    ../../Resource/Admission/Keywords/KeywordRTS.robot


*** Variables ***
${CUST_CODE}                RTS
${TD_SCHOOL_NAME}           โรงเรียนวิศวกรรมรถไฟ
${TD_PROGRAM_NAME}          ${EMPTY}
${TD_STUDENT_NID}           4530153544048
${TD_STUDENT_PASSWORD}      0878951332
${TD_MAIN_COURSE_NAME}      ทดสอบจ่ายเงิน
${TD_SUB_COURSE_NAME}       ทดสอบจ่ายเงิน

${URL}                      http://dev.tripleptech.com:9022/login


*** Test Cases ***
Create Test Data Set
    [Documentation]    Create data set for the test case
    ${TD_STUDENT_NID}    KeywordRTS.Create the Standard Data
    KeywordGlobal.Dumb Couse Data Into Student Info
    ...    ${TD_STUDENT_NID}
    ...    ${TD_MAIN_COURSE_NAME}
    ...    ${TD_SUB_COURSE_NAME}
    ...    ${EMPTY}
    BuiltIn.Set Suite Variable    ${TD_STUDENT_NID}    ${TD_STUDENT_NID}

Open Admission Site And Sign In
    [Documentation]    Open Admission Site And Sign In
    KeywordGlobal.Open Website    ${URL}
    KeywordGlobal.Select The School And Program    ${TD_SCHOOL_NAME}    ${TD_PROGRAM_NAME}
    Browser.Click    ${BTN_INFORMATION_SIGN_IN}
    Browser.Fill Text    ${TXT_SIGN_IN_USERNAME}    ${TD_STUDENT_NID}
    Browser.Fill Text    ${TXT_SIGN_IN_PASSWORD}    ${TD_STUDENT_PASSWORD}
    Browser.Click    ${BTN_SIGN_IN_SIGN_IN}

Select Main And Sub Course And Also Send Application
    [Documentation]    Select Main And Sub Course And Also Send Application
    KeywordGlobal.Select The Main And Sub Course    ${TD_MAIN_COURSE_NAME}    ${TD_SUB_COURSE_NAME}
    KeywordGlobal.Fill the Personal Info Into Application Form
    ...    ${TD_STUDENT_NID}
    ...    ${TD_MAIN_COURSE_NAME}
    ...    ${TD_SUB_COURSE_NAME}
    KeywordRTS.Fill The More Personal Info Into Application Form
    ...    ${TD_STUDENT_NID}
    ...    ${TD_MAIN_COURSE_NAME}
    ...    ${TD_SUB_COURSE_NAME}
    Browser.Click    ${BTN_STUDENT_NEXT}
    KeywordGlobal.Fill Address Info Into Form
    ...    ${TD_STUDENT_NID}
    ...    ${TD_MAIN_COURSE_NAME}
    ...    ${TD_SUB_COURSE_NAME}
    Browser.Click    ${BTN_ADDRESS_NEXT}
