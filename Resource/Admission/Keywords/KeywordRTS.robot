*** Settings ***
Resource     keywordGlobal.robot
Resource     ../Variables/VariableRTS.robot
Variables    ../Others/OptionRTS.py


*** Keywords ***
Create the Standard Data
    [Documentation]    Create a Data set for testing
    # Random Student's Title

    ${selected}    FakerLibrary.Random Element    ${M4List}
    ${raw_dob}     FakerLibrary.Date Of Birth     minimum_age=15           maximum_age=16
    ${year_be}     BuiltIn.Evaluate               ${raw_dob.year} + 543

    # Random first and last name
    ${student_first_name}     FakerLibrary.First Name
    ${student_last_name}      FakerLibrary.Last Name
    # Random and groom NID
    ${raw_NID}                FakerLibrary.Ssn
    ${student_national_ID}    Set Variable                   ${raw_NID.replace('-', '')}
    ${student_email}          FakerLibrary.Free Email
    ${student_phone}          FakerLibrary.Numerify          08########
    # Random race, nationality, rerigion
    ${student_race}           FakerLibrary.Random Element    ${Race}
    ${student_national}       FakerLibrary.Random Element    ${Nationality}
    ${student_religion}       FakerLibrary.Random Element    ${Religion}
    # random weight, height and talent
    ${student_weight}         FakerLibrary.Pyint             min_value=40                   max_value=80
    ${student_height}         FakerLibrary.Pyint             min_value=150                  max_value=180
    ${student_talent}         FakerLibrary.Random Element    ${talent}

    # Compact them into Dictionary
    ${toBeStudent}    BuiltIn.Create Dictionary
    ...               Title=${selected['title']}
    ...               FirstName=${student_first_name}
    ...               LastName=${student_last_name}
    ...               NationalID=${student_national_ID}
    ...               Phone=${student_phone}
    ...               Email=${student_email}
    ...               DateOfBirth=${raw_dob.strftime('%d/%m/')}${year_be}
    ...               Race=${student_race}
    ...               Nationality=${student_national}
    ...               Religion=${student_religion}
    ...               Weight=${student_weight}
    ...               Height=${student_height}
    ...               Talent=${student_talent}

    # Random Education Info
    ${student_GPA}            FakerLibrary.Pyfloat           left_digits=1            right_digits=2    min_value=0    max_value=4
    ${former_school}          FakerLibrary.Random Element    ${former_school_list}
    ${former_graded_major}    FakerLibrary.Random Element    ${major}

    ${toBeEducation}    BuiltIn.Create Dictionary
    ...                 GPA=${student_GPA}
    ...                 FormerSchool=${former_school}
    ...                 GradedMajor=${former_graded_major}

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

    # Mock blank dictionaries from dumb the course info
    ${toBeCourse}                  BuiltIn.Create Dictionary                                                    Name=${EMPTY}                                           SubCourse=${EMPTY}    Preference=${EMPTY}
    # Compact all dictionaries into one
    ${root_dict}                   BuiltIn.Create Dictionary
    ...                            Student=${toBeStudent}
    ...                            Education=${toBeEducation}
    ...                            Address=${toBeAdress}
    ...                            Course=${toBeCourse}
    # Create a json file and data within
    ${json_string}                 BuiltIn.Evaluate                                                             json.dumps($root_dict, ensure_ascii=False, indent=4)    modules=json
    OperatingSystem.Create File
    ...                            ${CURDIR}/../../../Test-Data/${cust_code}/Raw/${student_national_ID}.json
    ...                            ${json_string}
    ...                            encoding=UTF-8
    RETURN                         ${student_national_ID}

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
    Browser.Fill Text            ${DTP_STUDENT_DATE_OF_BIRTH}    ${td_json['Student']['DateOfBirth']}
    Browser.Select Options By    ${DDL_STUDENT_RELIGION}         label                                   ${td_json['Student']['Religion']}
    Browser.Select Options By    ${DDL_STUDENT_RACE}             label                                   ${td_json['Student']['Race']}
    Browser.Select Options By    ${DDL_STUDENT_NATIONALITY}      label                                   ${td_json['Student']['Nationality']}

    Browser.Wait For Elements State    ${LBL_STUDENT_HEADER}    visible
    Browser.Fill Text                  ${TXT_STUDENT_WEIGHT}    ${td_json['Student']['Weight']}
    Browser.Fill Text                  ${TXT_STUDENT_HEIGHT}    ${td_json['Student']['Height']}
    Browser.Fill Text                  ${TXT_STUDENT_TELENT}    ${td_json['Student']['Talent']}

    Browser.Fill Text            ${TXT_STUDENT_FORMER_SCHOOL}      ${td_json['Education']['FormerSchool']}
    Browser.Select Options By    ${DDL_STUDENT_GRADUATED_MAJOR}    label                                      ${td_json['Education']['GradedMajor']}
    Browser.Fill Text            ${TXT_STUDENT_GPA}                ${td_json['Education']['GPA']}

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

Upload Files Into All File Uploader
    [Documentation]                    Upload Files Into All File Uploader
    Browser.Wait For Elements State    ${LBL_FILE_UPLOAD_HEADER}              visible
    ${TRANSCRIPT_PATH}                 Normalize Path                         ${CURDIR}/../Others/ใบระเบียนแสดงผลการเรียน.pdf
    ${HOUSE_REGIST_PATH}               Normalize Path                         ${CURDIR}/../Others/สำเนาทะเบียนบ้านนักเรียน.pdf
    ${ID_CARD_PATH}                    Normalize Path                         ${CURDIR}/../Others/สำเนาบัตรประชาชนนักเรียน.pdf
    ${MILITARY_PATH}                   Normalize Path                         ${CURDIR}/../Others/สำเนาหลักฐานแสดงการพันธะการเกณฑ์ทหาร.pdf
    ${PORTFOLIO_PATH}                  Normalize Path                         ${CURDIR}/../Others/แฟ้มสะสมผลงาน.pdf
    ${OTHER_FILE_PATH}                 Normalize Path                         ${CURDIR}/../Others/ไฟล์.pdf
    Browser.Upload File By Selector    ${UPL_DOC_TRANSCRIPT}                  ${TRANSCRIPT_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_HOUSE_REGISTRATION}          ${HOUSE_REGIST_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_ID_CARD}                     ${ID_CARD_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_MILITARY_CERTIFICATE}        ${MILITARY_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_PORTFOLIO}                   ${PORTFOLIO_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_OTHERS_FILE}                 ${OTHER_FILE_PATH}
