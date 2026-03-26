*** Settings ***
Resource      Resource/Admission/Variables/variableGlobal.robot
Resource      Resource/Admission/Keywords/KeywordGlobal.robot
# Resource    Resource/Admin/Keywords/KeywordGlobal.robot
Resource      Resource/Admission/Keywords/KeywordST2.robot


*** Variables ***
${CUST_CODE}              ST2
${TD_SCHOOL_NAME}         โรงเรียนสกูลคอนเนค
${TD_PROGRAM_NAME}        โครงการสกูลคอนเนค
${TD_STUDENT_NID}         ${EMPTY}
${TD_MAIN_COURSE_NAME}    ทดสอบจ่ายเงิน
${TD_SUB_COURSE_NAME}     ทดสอบจ่ายเงิน
# ${TD_SUB_COURSE_ID}     M1S

${URL}    http://dev.tripleptech.com:9002/Home/Index


*** Test Cases ***
Create Test Data Set
    [Documentation]                                    Create data set for the test case
    ${TD_STUDENT_NID}                                  KeywordGlobal.Create the Standard Data    M1
    KeywordGlobal.Dumb Couse Data Into Student Info
    ...                                                ${TD_STUDENT_NID}
    ...                                                ${TD_MAIN_COURSE_NAME}
    ...                                                ${TD_SUB_COURSE_NAME}
    ...                                                ${EMPTY}
    BuiltIn.Set Suite Variable                         ${TD_STUDENT_NID}                         ${TD_STUDENT_NID}

Open Admission Site And Sign Up
    [Documentation]                                                  Open Admission Site And Sign Up
    KeywordGlobal.Open Website                                       ${URL}
    # Browser.Click    ${CRD_SCHOOL}
    KeywordGlobal.Select The School And Program                      ${TD_SCHOOL_NAME}                  ${TD_PROGRAM_NAME}
    Browser.Click                                                    ${BTN_INFORMATION_SIGN_IN}
    Browser.Click                                                    ${LNK_SIGN_IN_SIGN_UP}
    Browser.Click                                                    ${BTN_SIGN_UP_ACCEPT}
    KeywordGlobal.Sign Up To The Admission Website By National ID    ${TD_STUDENT_NID}

# Open Admission Site And Sign In
#    [Documentation]                                Open Admission Site And Sign In
#    KeywordGlobal.Open Website                     ${URL}
#    KeywordGlobal.Select The School And Program    ${TD_SCHOOL_NAME}                  ${TD_PROGRAM_NAME}
#    Browser.Click                                  ${BTN_INFORMATION_SIGN_IN}
#    Browser.Fill Text                              ${TXT_SIGN_IN_USERNAME}            ${TD_STUDENT_NID}
#    Browser.Fill Text                              ${TXT_SIGN_IN_PASSWORD}            ${TD_STUDENT_PASSWORD}
    #  Browser.Click                                  ${BTN_SIGN_IN_SIGN_IN}

