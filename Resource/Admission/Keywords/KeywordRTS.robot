*** Settings ***
Resource        keywordGlobal.robot
Resource        ../Variables/VariableRTS.robot
Variables       ../Others/OptionRTS.py


*** Keywords ***
Fill The More Personal Info Into Application Form
    [Documentation]    Fill The Personal Info Into Application Form
    [Arguments]    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}
    ${td_json}    Get Data From JSON File    ${arg_student_id}    ${arg_main_course_name}    ${arg_sub_course_name}

    Browser.Wait For Elements State    ${LBL_STUDENT_HEADER}    visible
    Browser.Fill Text    ${TXT_STUDENT_WEIGHT}    50
    Browser.Fill Text    ${TXT_STUDENT_HEIGHT}    160
    Browser.Fill Text    ${TXT_STUDENT_TELENT}    ทดสอบความสามารถพิเศษ

Create the Standard Data
    [Documentation]    Create a Data set for testing
    [Arguments]    ${arg_grade}
    # Random Student's Title

    ${selected}    FakerLibrary.Random Element    ${M4List}
    ${raw_dob}    FakerLibrary.Date Of Birth    minimum_age=15    maximum_age=16
    ${year_be}    BuiltIn.Evaluate    ${raw_dob.year} + 543

    # Random first and last name
    ${student_first_name}    FakerLibrary.First Name
    ${student_last_name}    FakerLibrary.Last Name
    # Random and groom NID
    ${raw_NID}    FakerLibrary.Ssn
    ${student_national_ID}    Set Variable    ${raw_NID.replace('-', '')}
    ${student_email}    FakerLibrary.Free Email
    ${student_phone}    FakerLibrary.Numerify    08########
    # Random race, nationality, rerigion
    ${student_race}    FakerLibrary.Random Element    ${Race}
    ${student_national}    FakerLibrary.Random Element    ${Nationality}
    ${student_religion}    FakerLibrary.Random Element    ${Religion}
    # random weight, height and talent
    ${student_weight}    FakerLibrary.Pyint    min_value=40    max_value=80
    ${student_height}    FakerLibrary.Pyint    min_value=150    max_value=180
    ${student_talent}    FakerLibrary.Random Element    ${talent}

    # Compact them into Dictionary
    ${toBeStudent}    BuiltIn.Create Dictionary
    ...    Title=${selected['title']}
    ...    Gender=${selected['gender']}
    ...    FirstName=${student_first_name}
    ...    LastName=${student_last_name}
    ...    NationalID=${student_national_ID}
    ...    Phone=${student_phone}
    ...    Email=${student_email}
    ...    DateOfBirth=${raw_dob.strftime('%d/%m/')}${year_be}
    ...    Race=${student_race}
    ...    Nationality=${student_national}
    ...    Religion=${student_religion}
    ...    Weight=${student_weight}
    ...    Height=${student_height}
    ...    Talent=${student_talent}

    # Random Education Info
    ${student_GPA}    FakerLibrary.Pyfloat    left_digits=1    right_digits=2    min_value=0    max_value=4
    ${former_school}    FakerLibrary.Random Element    ${former_school_list}
    ${former_graded_major}    FakerLibrary.Random Element    ${major}

    ${toBeEducation}    BuiltIn.Create Dictionary
    ...    GPA=${student_GPA}
    ...    FormerSchool=${former_school}
    ...    Talent=${student_talent}
    ...    GradedMajor=${former_graded_major}

    # Random and groom adress No.
    ${front}    BuiltIn.Evaluate    random.randint(1, 999)    modules=random
    ${back}    BuiltIn.Evaluate    random.randint(1, 99)    modules=random
    # Random Village No. from 1-12
    ${address_Moo}    BuiltIn.Evaluate    random.randint(1, 12)    modules=random
    # Random Allay from 1-9
    ${address_soi}    BuiltIn.Evaluate    random.randint(1, 9)    modules=random
    # Random street
    ${address_street}    FakerLibrary.Random Element    ${Street}
    # Radom and groom Province, District, Sub-district and Postcode
    ${address_item}    Get Random From JSON File    ${CURDIR}/../others/thai_address_database.json
    # Compact them into Dictionary
    ${toBeAdress}    BuiltIn.Create Dictionary
    ...    AddressNO=${front}/${back}
    ...    VillageNO=${address_Moo}
    ...    Alley=${address_soi}
    ...    Street=${address_street}
    ...    Province=${address_item['province']}
    ...    District=${address_item['amphoe']}
    ...    SubDistrict=${address_item['district']}
    ...    Postcode=${address_item['zipcode']}

Upload Files Into All File Uploader
    [Documentation]    Upload Files Into All File Uploader
    Browser.Wait For Elements State    ${LBL_FILE_UPLOAD_HEADER}    visible
    ${IMAGE_PATH}    Normalize Path    ${CURDIR}/../../Others/PNG.png
    Browser.Upload File By Selector    ${UPL_DOC_TRANSCRIPT}    ${IMAGE_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_HOUSE_REGISTRATION}    ${IMAGE_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_ID_CARD}    ${IMAGE_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_MEDICAL_CERTIFICATE}    ${IMAGE_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_PORTFOLIO}    ${IMAGE_PATH}
    Browser.Upload File By Selector    ${UPL_DOC_OTHERS_FILE}    ${IMAGE_PATH}
