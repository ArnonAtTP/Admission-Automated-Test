*** Settings ***
Resource    keywordGlobal.robot
Resource    ../Variables/VariableST2.robot


*** Keywords ***
# Create Education Info And Dumb Into Json File
#    [Arguments]    ${arg_student_id}

#    ${data}    Get File    ${CURDIR}/../../Test-Data/${cust_code}/Raw/${arg_student_id}.json
#    ${student_content}    Convert String To Json    ${data}
#    # Replace it on blank key
#    ${json_obj}    Update Value To Json    ${student_content}    $.Education    ${toBeEducation}
#    # Convert to string and dump
#    ${json_str}    Evaluate    json.dumps($json_obj, ensure_ascii=False, indent=4)    modules=json
#    Create File
#    ...    ${CURDIR}/../../Test-Data/${cust_code}/Raw/${arg_student_id}.json
#    ...    ${json_str}

Fill the Personal Info Into Application Form
    [Documentation]    Fill the Personal Info Into Application Form, and click next button
    [Arguments]    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}
    ${td_json}    Get Data From JSON File    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}

    Browser.Wait For Elements State    ${LBL_STUDENT_HEADER}    visible

    # Upload Photo
    ${IMAGE_PATH}    Normalize Path    ${CURDIR}/../Others/PNG.png
    Browser.Upload File By Selector    ${UPL_STUDENT_PHOTO}    ${IMAGE_PATH}

    # Verify the Data
    Browser.Get Attribute    ${TXT_STUDENT_FIRST_NAME}    value    ==    ${td_json['Student']['FirstName']}
    Browser.Get Attribute    ${TXT_STUDENT_LAST_NAME}    value    ==    ${td_json['Student']['LastName']}
    Browser.Get Attribute    ${TXT_STUDENT_PHONE}    value    ==    ${td_json['Student']['Phone']}
    Browser.Get Attribute    ${TXT_STUDENT_NATIONAL_ID_NO}    value    ==    ${td_json['Student']['NationalID']}

    # Select and Fill Student Info
    Browser.Select Options By    ${DDL_STUDENT_TITLE}    label    ${td_json['Student']['Title']}
    Browser.Select Options By    ${DDL_STUDENT_GENDER}    label    ${td_json['Student']['Gender']}
    # Browser.Type Text    ${DTP_STUDENT_DATE_OF_BIRTH}    ${td_json['Student']['DateOfBirth']}
    Browser.Fill Text    ${DTP_STUDENT_DATE_OF_BIRTH}    ${td_json['Student']['DateOfBirth']}
    Browser.Select Options By    ${DDL_STUDENT_RELIGION}    label    ${td_json['Student']['Religion']}
    Browser.Select Options By    ${DDL_STUDENT_RACE}    label    ${td_json['Student']['Race']}
    Browser.Select Options By    ${DDL_STUDENT_NATIONALITY}    label    ${td_json['Student']['Nationality']}

    # Select School Info
    ${IS_SCI_SCHOOL_TYPE_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${DDL_STUDENT_SCHOOL_TYPE}    visible
    IF    ${IS_SCI_SCHOOL_TYPE_VISIBLE}
        Browser.Select Options By    ${DDL_STUDENT_SCHOOL_TYPE}    label    ${td_json['Education']['SchoolType']}
    END
    Browser.Select Options By    ${DDL_STUDENT_SCHOOL_PROVINCE}    label    ${td_json['Education']['SchoolProvince']}
    Browser.Select Options By    ${DDL_STUDENT_SCHOOL_DISTRICT}    label    ${td_json['Education']['SchoolDistrict']}
    Browser.Select Options By
    ...    ${DDL_STUDENT_SCHOOL_SUB_DISTRICT}
    ...    label
    ...    ${td_json['Education']['SchoolSubDistrict']}
    Browser.Select Options By    ${DDL_STUDENT_SCHOOL_NAME}    label    ${td_json['Education']['FormerSchool']}
    Browser.Fill Text    ${TXT_STUDENT_GPA}    ${td_json['Education']['GPA']}

    # Fill Science GPA if visible
    ${IS_SCI_GPA_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${TXT_STUDENT_SCIENCE_GPA}    visible    timeout=2s
    IF    ${IS_SCI_GPA_VISIBLE}
        Browser.Fill Text    ${TXT_STUDENT_SCIENCE_GPA}    ${td_json['Education']['ScienceGPA']}
    END

    # Fill Math GPA if visible
    ${IS_MATH_GPA_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${TXT_STUDENT_MATH_GPA}    visible    timeout=2s
    IF    ${IS_MATH_GPA_VISIBLE}
        Browser.Fill Text    ${TXT_STUDENT_MATH_GPA}    ${td_json['Education']['MathGPA']}
    END

    # Select LA Program if visible
    ${IS_LA_PROGRAM_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${DDL_STUDENT_LA_CASE}    visible    timeout=2s
    IF    ${IS_LA_PROGRAM_VISIBLE}
        Browser.Select Options By    ${DDL_STUDENT_LA_CASE}    label    ${td_json['Education']['ArtSubject']}
    END

    # Select Graduated School if visible
    ${IS_GRAD_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${DDL_STUDENT_GRAD_FROM}    visible    timeout=2s
    IF    ${IS_GRAD_VISIBLE}
        Browser.Select Options By    ${DDL_STUDENT_GRAD_FROM}    label    ${td_json['Education']['GradeFrom']}
    END

    # In/Out Catchment Area if visible
    ${IS_CATCHMENT_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${DDL_STUDENT_CATCHMENT_AREA}    visible    timeout=2s
    IF    ${IS_CATCHMENT_VISIBLE}
        Browser.Select Options By    ${DDL_STUDENT_CATCHMENT_AREA}    label    ${td_json['Education']['CatchmentArea']}
    END

    # Condition Type if visible
    ${IS_CONDITION_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${DDL_STUDENT_CONDITION_TYPE}    visible    timeout=2s
    IF    ${IS_CONDITION_VISIBLE}
        ${OPTIONS}    Browser.Get Select Options    ${DDL_STUDENT_CONDITION_TYPE}
        Log    ${OPTIONS}    console=True
        Browser.Select Options By    ${DDL_STUDENT_CONDITION_TYPE}    label    ${td_json['Education']['ConditionType']}
    END

    # Talent if visible
    ${IS_TALENT_SUB_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${TXT_STUDENT_TALENT_SUBJECT}    visible
    IF    ${IS_TALENT_SUB_VISIBLE}
        Browser.Fill Text    ${TXT_STUDENT_TALENT_SUBJECT}    ${td_json['Education']['TelentSubject']}
    END

    ${IS_TALENT_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${TXT_STUDENT_TALENT}    visible    timeout=2s
    IF    ${IS_TALENT_VISIBLE}
        Browser.Fill Text    ${TXT_STUDENT_TALENT}    ${td_json['Education']['Talent']}
    END

    ${IS_TALENT_DETAIL_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${TXT_STUDENT_TALENT_DETAIL}    visible    timeout=2s
    IF    ${IS_TALENT_DETAIL_VISIBLE}
        Browser.Fill Text    ${TXT_STUDENT_TALENT_DETAIL}    ${td_json['Education']['Talent']}
    END
    Browser.Click    ${BTN_STUDENT_NEXT}

    Browser.Click    ${CHK_ADDRESS_SAME_AS_REGIST}
    Sleep    1s    # Wait for all address fields to auto fill
    Browser.Click    ${BTN_ADDRESS_NEXT}

Fill Parents Info Into Form
    [Documentation]    Fill the Parents Info Into Form
    [Arguments]    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}
    ${td_json}    Get Data From JSON File    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}
    # Father
    Browser.Wait For Elements State    ${DDL_PARENTS_FATHER_TITLE}    visible
    Browser.Select Options By    ${DDL_PARENTS_FATHER_TITLE}    label    ${td_json['Parent']['Father']['Title']}
    Browser.Fill Text    ${TXT_PARENTS_FATHER_FIRST_NAME}    ${td_json['Parent']['Father']['FirstName']}
    Browser.Fill Text    ${TXT_PARENTS_FATHER_LAST_NAME}    ${td_json['Parent']['Father']['LastName']}
    Browser.Fill Text    ${TXT_PARENTS_FATHER_OCCUPATION}    ${td_json['Parent']['Father']['Occupation']}
    Browser.Fill Text    ${TXT_PARENTS_FATHER_PHONE}    ${td_json['Parent']['Father']['Phone']}
    # Mother
    Browser.Wait For Elements State    ${DDL_PARENTS_MOTHER_TITLE}    visible
    Browser.Select Options By    ${DDL_PARENTS_MOTHER_TITLE}    label    ${td_json['Parent']['Mother']['Title']}
    Browser.Fill Text    ${TXT_PARENTS_MOTHER_FIRST_NAME}    ${td_json['Parent']['Mother']['FirstName']}
    Browser.Fill Text    ${TXT_PARENTS_MOTHER_LAST_NAME}    ${td_json['Parent']['Mother']['LastName']}
    Browser.Fill Text    ${TXT_PARENTS_MOTHER_OCCUPATION}    ${td_json['Parent']['Mother']['Occupation']}
    Browser.Fill Text    ${TXT_PARENTS_MOTHER_PHONE}    ${td_json['Parent']['Mother']['Phone']}
    # Guardian
    Browser.Wait For Elements State    ${DDL_PARENTS_GUARDIAN_RELATION}    visible
    Browser.Select Options By    ${DDL_PARENTS_GUARDIAN_RELATION}    label    บิดา
    Browser.Click    ${BTN_PARENTS_NEXT}

Fill Preference Info Into Form
    [Documentation]    Fill the Preference Info Into Form, and click confirm button
    [Arguments]    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}
    ${td_json}    Get Data From JSON File    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}
    Browser.Wait For Elements State    ${LBL_PREFERENCE_HEADER}    visible
    # Select 2nd Preference if visible
    ${IS_PREFERENCE2_VISIBLE}    Run Keyword And Return Status
    ...    Browser.Wait For Elements State    ${DDL_PREFERENCE_2ND}    visible
    IF    ${IS_PREFERENCE2_VISIBLE}
        Browser.Select Options By    ${DDL_PREFERENCE_2ND}    label    ${td_json['Course']['Preference'][0]}
    END
    Browser.Click    ${BTN_PREFERENCE_CONFIRM}
