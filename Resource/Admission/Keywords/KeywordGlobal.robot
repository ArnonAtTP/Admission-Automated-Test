*** Settings ***
Library      Collections
Library      DateTime
Library      OperatingSystem
Library      String
Library      Browser                              timeout=5s      auto_closing_level=SUITE
Library      JSONLibrary
Library      FakerLibrary                         locale=th_TH
Resource     ../Variables/VariableGlobal.robot
Variables    ../Others/OptionGlobal.py
Variables    ../Others/OptionST2.py


*** Keywords ***
Get Random From JSON File
    [Documentation]      For Get Dictionary data from target file
    [Arguments]          ${arg_file_path}
    ${arg_file_path}     OperatingSystem.Normalize Path                                               ${arg_file_path}
    ${content}           OperatingSystem.Get File                                                     ${arg_file_path}
    ${data}              JSONLibrary.Convert String To Json                                           ${content}
    ${evaluated_item}    BuiltIn.Evaluate
    ...                  random.choice(list($data.values()) if isinstance($data, dict) else $data)
    ...                  modules=random
    RETURN               ${evaluated_item}

Get Data From JSON File
    [Documentation]      For Get Data from target file and convert to json
    [Arguments]          ${arg_student_id}                                                                                                  ${arg_main_course_name}    ${arg_sub_course_name}
    ${data}              OperatingSystem.Get File
    ...                  ${CURDIR}/../../../Test-Data/${cust_code}/${arg_main_course_name}/${arg_sub_course_name}/${arg_student_id}.json
    ${converted_data}    JSONLibrary.Convert String To Json                                                                                 ${data}
    RETURN               ${converted_data}

Open Website
    [Documentation]     To Open the Browser and navigate to the URL
    [Arguments]         ${arg_URL}
    ${browser_count}    Browser.Get Browser Ids
    IF                  len($browser_count) == 0
    New Browser         chromium                                       headless=False    channel=msedge    args=["--start-maximized"]
    END
    New Context         viewport=${None}
    New Page            ${arg_URL}

Select The School And Program
    [Documentation]    To Select the School and Program by fill those name
    [Arguments]        ${ARG_SCHOOL_NAME}                                     ${ARG_PROGRAM_NAME}

    ${SCHOOL}               String.Format String               ${CRD_SCHOOL}    ${ARG_SCHOOL_NAME}
    ${IS_SCHOOL_VISIBLE}    Run Keyword And Return Status
    ...                     Browser.Wait For Elements State    ${SCHOOL}        visible

    IF                       ${IS_SCHOOL_VISIBLE}
    ${SCHOOL}                String.Format String               ${CRD_SCHOOL}     ${ARG_SCHOOL_NAME}
    Browser.Click            ${SCHOOL}
    END
    ${PROGRAM}               String.Format String               ${CRD_PROGRAM}    ${ARG_PROGRAM_NAME}
    ${IS_PROGRAM_VISIBLE}    Run Keyword And Return Status
    ...                      Browser.Wait For Elements State
    ...                      ${PROGRAM}
    ...                      visible
    IF                       ${IS_PROGRAM_VISIBLE}              Browser.Click     ${PROGRAM}

Sign Up To The Admission Website By National ID
    [Documentation]                    To Fill the Sign Up form and execute the sign up
    [Arguments]                        ${arg_student_NID}
    # Extract and groom data
    ${data}                            OperatingSystem.Get File                            ${CURDIR}/../../../Test-Data/${cust_code}/Raw/${arg_student_NID}.json
    ${json_obj}                        JSONLibrary.Convert String To Json                  ${data}
    # Fill data into elements
    Browser.Fill Text                  ${txtSignUpFirstName}                               ${json_obj['Student']['FirstName']}
    Browser.Fill Text                  ${txtSignUpLastName}                                ${json_obj['Student']['LastName']}
    Browser.Fill Text                  ${txtSignUpNationalID}                              ${json_obj['Student']['NationalID']}
    Browser.Fill Text                  ${txtSignUpEmail}                                   ${json_obj['Student']['Email']}
    Browser.Fill Text                  ${txtSignUpPhone}                                   ${json_obj['Student']['Phone']}
    Browser.Click                      ${btnSignUpSignUp}
    # Verify the description
    Browser.Wait For Elements State    ${mdlSignUpSignUpSuccess}                           visible
    Browser.Get Text                   ${mdlSignUpSignUpSuccessDescPhone}                  ==                                                                       ${json_obj['Student']['Phone']}
    Browser.Click                      ${btnSignUp_mdlSignUpSuccessOkay}

Sign In to Addmission Site
    [Documentation]      To Fill username, password and execute the signin
    [Arguments]          ${arg_username}                                      ${arg_password}
    Browser.Fill Text    ${txtSignInUsername}                                 ${arg_username}
    Browser.Fill Text    ${txtSignInPassword}                                 ${arg_password}
    Browser.Click        ${btnSignInSignIn}

Select the Main and Sub Course
    [Documentation]    To Select the Main and Sub Course by fill those name
    [Arguments]        ${ARG_MAIN_COURSE}                                      ${ARG_SUB_COURSE}
    ${MAIN_COURSE}     String.Format String                                    ${EXP_MAIN_COURSE}    ${ARG_MAIN_COURSE}
    ${SUB_COURSE}      String.Format String                                    ${LST_SUB_COURSE}     ${ARG_MAIN_COURSE}    ${ARG_SUB_COURSE}
    Browser.Click      ${MAIN_COURSE}
    Browser.Click      ${SUB_COURSE}

Create the Standard Data
    [Documentation]           Create a Data set for testing
    [Arguments]               ${arg_grade}
    # Random Student's Title
    IF                        '${arg_grade}' == 'M1'
    ${selected}               FakerLibrary.Random Element                            ${M1List}
    ${raw_dob}                FakerLibrary.Date Of Birth                             minimum_age=12                 maximum_age=13
    ${year_be}                BuiltIn.Evaluate                                       ${raw_dob.year} + 543
    ELSE IF                   '${arg_grade}' == 'M4'
    ${selected}               FakerLibrary.Random Element                            ${M4List}
    ${raw_dob}                FakerLibrary.Date Of Birth                             minimum_age=15                 maximum_age=16
    ${year_be}                BuiltIn.Evaluate                                       ${raw_dob.year} + 543
    END
    # Random first and last name
    ${student_first_name}     FakerLibrary.First Name
    ${student_last_name}      FakerLibrary.Last Name
    # Random and groom NID
    ${raw_NID}                FakerLibrary.Ssn
    ${student_national_ID}    Set Variable                                           ${raw_NID.replace('-', '')}
    ${student_email}          FakerLibrary.Free Email
    ${student_phone}          FakerLibrary.Numerify                                  08########
    # Random race, nationality, rerigion
    ${student_race}           FakerLibrary.Random Element                            ${Race}
    ${student_national}       FakerLibrary.Random Element                            ${Nationality}
    ${student_religion}       FakerLibrary.Random Element                            ${Religion}
    # Compact them into Dictionary
    ${toBeStudent}            BuiltIn.Create Dictionary
    ...                       Title=${selected['title']}
    ...                       Gender=${selected['gender']}
    ...                       FirstName=${student_first_name}
    ...                       LastName=${student_last_name}
    ...                       NationalID=${student_national_ID}
    ...                       Phone=${student_phone}
    ...                       Email=${student_email}
    ...                       DateOfBirth=${raw_dob.strftime('%d/%m/')}${year_be}
    ...                       Race=${student_race}
    ...                       Nationality=${student_national}
    ...                       Religion=${student_religion}

    # Random Education Info
    ${student_GPA}               FakerLibrary.Pyfloat           left_digits=1                          right_digits=2    min_value=0    max_value=4
    ${student_sci_GPA}           FakerLibrary.Pyfloat           left_digits=1                          right_digits=2    min_value=0    max_value=4
    ${student_math_GPA}          FakerLibrary.Pyfloat           left_digits=1                          right_digits=2    min_value=0    max_value=4
    ${school_type}               FakerLibrary.Random Element    ${SchoolType}
    ${former_school}             Get Random From JSON File      ${CURDIR}/../others/school_ST2.json
    ${student_liberal_arts}      FakerLibrary.Random Element    ${liberal_arts}
    ${student_catchment_area}    FakerLibrary.Random Element    ${catchment_area}
    ${student_condition_type}    FakerLibrary.Random Element    ${condition_type}
    ${student_talent}            FakerLibrary.Random Element    ${talent}

    ${toBeEducation}    BuiltIn.Create Dictionary
    ...                 GPA=${student_GPA}
    ...                 ScienceGPA=${student_sci_GPA}
    ...                 MathGPA=${student_math_GPA}
    ...                 SchoolType=${school_type}
    ...                 SchoolProvince=สุราษฎร์ธานี
    ...                 SchoolDistrict=${former_school['District']}
    ...                 SchoolSubDistrict=${former_school['SubDistrict']}
    ...                 FormerSchool=${former_school['School']}
    ...                 ArtSubject=${student_liberal_arts}
    ...                 GradeFrom=อื่นๆ
    ...                 CatchmentArea=${student_catchment_area}
    ...                 ConditionType=${student_condition_type}
    ...                 TelentSubject=วิชาการ
    ...                 Talent=${student_talent}

    # Random and groom adress No.
    ${front}             BuiltIn.Evaluate                           random.randint(1, 999)                            modules=random
    ${back}              BuiltIn.Evaluate                           random.randint(1, 99)                             modules=random
    # Random Village No. from 1-12
    ${address_Moo}       BuiltIn.Evaluate                           random.randint(1, 12)                             modules=random
    # Random Allay from 1-9
    ${address_soi}       BuiltIn.Evaluate                           random.randint(1, 9)                              modules=random
    # Random street
    ${address_street}    FakerLibrary.Random Element                ${Street}
    # Radom and groom Province, District, Sub-district and Postcode
    ${address_item}      Get Random From JSON File                  ${CURDIR}/../others/thai_address_database.json
    # Compact them into Dictionary
    ${toBeAdress}        BuiltIn.Create Dictionary
    ...                  AddressNO=${front}/${back}
    ...                  VillageNO=${address_Moo}
    ...                  Alley=${address_soi}
    ...                  Street=${address_street}
    ...                  Province=${address_item['province']}
    ...                  District=${address_item['amphoe']}
    ...                  SubDistrict=${address_item['district']}
    ...                  Postcode=${address_item['zipcode']}

    ${parent_f_title}         Set Variable                    นาย
    ${parent_f_first_name}    FakerLibrary.First Name Male
    ${parent_f_phone}         FakerLibrary.Numerify           08########
    ${parent_f_occupation}    FakerLibrary.Random Element     ${Occupation}

    ${parent_m_title}              Set Variable                                                              นาย
    ${parent_m_first_name}         FakerLibrary.First Name Female
    ${parent_m_phone}              FakerLibrary.Numerify                                                     08########
    ${parent_m_occupation}         FakerLibrary.Random Element                                               ${Occupation}
    # Compact them into Dictionary
    ${toBeFather}                  BuiltIn.Create Dictionary
    ...                            Title=${parent_f_title}
    ...                            FirstName=${parent_f_first_name}
    ...                            LastName=${student_last_name}
    ...                            Phone=${parent_f_phone}
    ...                            Occupation=${parent_f_occupation}
    ${toBeMother}                  BuiltIn.Create Dictionary
    ...                            Title=${parent_m_title}
    ...                            FirstName=${parent_m_first_name}
    ...                            LastName=${student_last_name}
    ...                            Phone=${parent_m_phone}
    ...                            Occupation=${parent_m_occupation}
    ${toBeParents}                 BuiltIn.Create Dictionary
    ...                            Father=${toBeFather}
    ...                            Mother=${toBeMother}
    # Mock blank dictionaries from dumb the course info
    ${toBeCourse}                  BuiltIn.Create Dictionary                                                 Name=${EMPTY}                                           SubCourse=${EMPTY}    Preference=${EMPTY}
    # Compact all dictionaries into one
    ${root_dict}                   BuiltIn.Create Dictionary
    ...                            Student=${toBeStudent}
    ...                            Education=${toBeEducation}
    ...                            Address=${toBeAdress}
    ...                            Parent=${toBeParents}
    ...                            Course=${toBeCourse}
    # Create a json file and data within
    ${json_string}                 BuiltIn.Evaluate                                                          json.dumps($root_dict, ensure_ascii=False, indent=4)    modules=json
    OperatingSystem.Create File
    ...                            ${CURDIR}/../../Test-Data/${cust_code}/Raw/${student_national_ID}.json
    ...                            ${json_string}
    ...                            encoding=UTF-8
    RETURN                         ${student_national_ID}

Dumb Couse Data Into Student Info
    [Arguments]                    ${arg_student_id}                                                                                                  ${arg_main_course_name}                                                 ${arg_sub_course_name}    ${arg_preference}
    ${course}                      BuiltIn.Create Dictionary
    ...                            Name=${arg_main_course_name}
    ...                            SubCourse=${arg_sub_course_name}
    ...                            Preference=${arg_preference}
    ${data}                        OperatingSystem.Get File                                                                                           ${CURDIR}/../../../Test-Data/${cust_code}/Raw/${arg_student_id}.json
    ${student_content}             JSONLibrary.Convert String To Json                                                                                 ${data}
    # Replace it on blank key
    ${json_obj}                    JSONLibrary.Update Value To Json                                                                                   ${student_content}                                                      $.Course                  ${course}
    # Convert to string and dump
    ${json_str}                    BuiltIn.Evaluate                                                                                                   json.dumps($json_obj, ensure_ascii=False, indent=4)                     modules=json
    OperatingSystem.Create File
    ...                            ${CURDIR}/../../../Test-Data/${cust_code}/${arg_main_course_name}/${arg_sub_course_name}/${arg_student_id}.json
    ...                            ${json_str}

Clean Old File
    [Arguments]                    ${arg_student_id}
    OperatingSystem.Remove File    ${CURDIR}/../../../Test-Data/${cust_code}/Raw/${arg_student_id}.json

Navigate To The Aplicant Datail Page
    [Documentation]    To navigate to the applicant detail page by click the button on application list page
    [Arguments]        ${arg_main_course_name}                                                                  ${arg_sub_course_name}
    ${btn_detail}      String.Format String
    ...                ${BTN_APPLICATION_LIST_DETAIL}
    ...                ${arg_main_course_name}
    ...                ${arg_sub_course_name}
    Browser.Click      ${btn_detail}

Fill the Personal Info Into Application Form
    [Documentation]    Fill the Personal Info Into Application Form, and click next button
    [Arguments]        ${arg_student_id}                                                      ${arg_main_course_name}    ${arg_sub_course_name}
    ${td_json}         Get Data From JSON File                                                ${arg_student_id}          ${arg_main_course_name}    ${arg_sub_course_name}

    Browser.Wait For Elements State    ${LBL_STUDENT_HEADER}    visible

    # Upload Photo
    ${IMAGE_PATH}                      Normalize Path          ${CURDIR}/../Others/PNG.png
    Browser.Upload File By Selector    ${UPL_STUDENT_PHOTO}    ${IMAGE_PATH}

    # Verify the Data
    Browser.Get Attribute    ${TXT_STUDENT_FIRST_NAME}        value    ==    ${td_json['Student']['FirstName']}
    Browser.Get Attribute    ${TXT_STUDENT_LAST_NAME}         value    ==    ${td_json['Student']['LastName']}
    Browser.Get Attribute    ${TXT_STUDENT_PHONE}             value    ==    ${td_json['Student']['Phone']}
    Browser.Get Attribute    ${TXT_STUDENT_NATIONAL_ID_NO}    value    ==    ${td_json['Student']['NationalID']}

    # Select and Fill Student Info
    Browser.Select Options By    ${DDL_STUDENT_TITLE}            label                                   ${td_json['Student']['Title']}
    Browser.Select Options By    ${DDL_STUDENT_GENDER}           label                                   ${td_json['Student']['Gender']}
    # Browser.Type Text    ${DTP_STUDENT_DATE_OF_BIRTH}    ${td_json['Student']['DateOfBirth']}
    Browser.Fill Text            ${DTP_STUDENT_DATE_OF_BIRTH}    ${td_json['Student']['DateOfBirth']}
    Browser.Select Options By    ${DDL_STUDENT_RELIGION}         label                                   ${td_json['Student']['Religion']}
    Browser.Select Options By    ${DDL_STUDENT_RACE}             label                                   ${td_json['Student']['Race']}
    Browser.Select Options By    ${DDL_STUDENT_NATIONALITY}      label                                   ${td_json['Student']['Nationality']}

Fill Address Info Into Form
    [Documentation]                    Fill the Address Info Into Form
    [Arguments]                        ${arg_student_id}                     ${arg_main_course_name}               ${arg_sub_course_name}
    ${td_json}                         Get Data From JSON File               ${arg_student_id}                     ${arg_main_course_name}                 ${arg_sub_course_name}
    # Fill all data in address form, and click next button
    Browser.Wait For Elements State    ${LBL_ADDRESS_HEADER}                 visible
    Browser.Fill Text                  ${TXT_ADDRESS_REGIST_ADDRESS_NO}      ${td_json['Address']['AddressNO']}
    Browser.Fill Text                  ${TXT_ADDRESS_REGIST_ALLEY}           ${td_json['Address']['Alley']}
    Browser.Fill Text                  ${TXT_ADDRESS_REGIST_VILLAGE_NO}      ${td_json['Address']['VillageNO']}
    Browser.Fill Text                  ${TXT_ADDRESS_REGIST_STREET}          ${td_json['Address']['Street']}
    Browser.Select Options By          ${DDL_ADDRESS_REGIST_PROVINCE}        label                                 ${td_json['Address']['Province']}
    Browser.Wait For Elements State    ${DDL_ADDRESS_REGIST_DISTRICT}        enabled
    Browser.Select Options By          ${DDL_ADDRESS_REGIST_DISTRICT}        label                                 ${td_json['Address']['District']}
    Browser.Wait For Elements State    ${DDL_ADDRESS_REGIST_SUB_DISTRICT}    enabled
    Browser.Select Options By          ${DDL_ADDRESS_REGIST_SUB_DISTRICT}    label                                 ${td_json['Address']['SubDistrict']}
