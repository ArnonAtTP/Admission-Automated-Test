*** Settings ***
Resource    ../../Resource/Admission/Variables/variableGlobal.robot
Resource    ../../Resource/Admission/Keywords/KeywordGlobal.robot
Resource    ../../Resource/Admission/Keywords/KeywordRTS.robot


*** Variables ***
${CUST_CODE}               RTS
${TD_SCHOOL_NAME}          โรงเรียนวิศวกรรมรถไฟ
${TD_PROGRAM_NAME}         ${EMPTY}
${TD_MAIN_COURSE_NAME}     นักเรียนวิศวกรรมรถไฟ ปีการศึกษา 2569
# ${TD_SUB_COURSE_NAME}    สาขาวิชา ช่างเครื่องกล
# ${TD_SUB_COURSE_NAME}    สาขาวิชา ช่างอาณัติสัญญาณและโทรคมนาคม
# ${TD_SUB_COURSE_NAME}    สาขาวิชา ช่างโยธา
${TD_SUB_COURSE_NAME}      สาขาวิชา การจัดการเดินรถ

${URL}    http://dev.tripleptech.com:9022/login


*** Test Cases ***
Create Test Data Set
    [Documentation]                                    Create data set for the test case
    ${TD_STUDENT_NID}                                  KeywordRTS.Create the Standard Data
    BuiltIn.Set Suite Variable                         ${TD_STUDENT_NID}                      ${TD_STUDENT_NID}
    KeywordGlobal.Dumb Couse Data Into Student Info
    ...                                                ${TD_STUDENT_NID}
    ...                                                ${TD_MAIN_COURSE_NAME}
    ...                                                ${TD_SUB_COURSE_NAME}
    ...                                                ${EMPTY}

Open Admission Site And Sign Up
    [Documentation]                                                  Open Admission Site And Sign Up
    KeywordGlobal.Open Website                                       ${URL}
    KeywordGlobal.Select The School And Program                      ${TD_SCHOOL_NAME}                  ${TD_PROGRAM_NAME}
    Browser.Click                                                    ${BTN_INFORMATION_SIGN_IN}
    Browser.Click                                                    ${LNK_SIGN_IN_SIGN_UP}
    Browser.Click                                                    ${BTN_SIGN_UP_ACCEPT}
    KeywordGlobal.Sign Up To The Admission Website By National ID    ${TD_STUDENT_NID}
    KeywordGlobal.Clean Old File                                     ${TD_STUDENT_NID}

Select Main And Sub Course And Also Send Application
    [Documentation]                                            Select Main And Sub Course And Also Send Application
    KeywordGlobal.Select The Main And Sub Course               ${TD_MAIN_COURSE_NAME}                                  ${TD_SUB_COURSE_NAME}
    KeywordRTS.Fill the Personal Info Into Application Form
    ...                                                        ${TD_STUDENT_NID}
    ...                                                        ${TD_MAIN_COURSE_NAME}
    ...                                                        ${TD_SUB_COURSE_NAME}
    Browser.Click                                              ${BTN_STUDENT_NEXT}
    KeywordRTS.Fill Address Info Into Form
    ...                                                        ${TD_STUDENT_NID}
    ...                                                        ${TD_MAIN_COURSE_NAME}
    ...                                                        ${TD_SUB_COURSE_NAME}
    Browser.Click                                              ${BTN_ADDRESS_NEXT}
    KeywordRTS.Upload Files Into All File Uploader
    Browser.Click                                              ${BTN_PREFERENCE_CONFIRM}