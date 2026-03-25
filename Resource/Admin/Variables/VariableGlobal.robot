*** Variables ***
${TXT_SIGN_IN_USERNAME}         xpath=//input[@name='username']
${TXT_SIGN_IN_PASSWORD}         xpath=//input[@name='password']
${BTN_SIGN_IN_SIGN_IN}          xpath=//button[@id='btnLogin']

# แดชบอร์ด
${NAV_DASHBOARD}                xpath=//a[@href='/Home' and contains(@class, 'mm-active')]
# ผู้สมัคร
${NAV_APPLICANT}                xpath=//a[@href='/Applicant']
# จัดการการรับสมัคร
${NAV_REG_MGMT}                 xpath=//a[contains(.,'จัดการการรับสมัคร')]
${NAV_REG_MGMT_INFO}            xpath=//a[@href='/Information']
${NAV_REG_MGMT_FORM}            xpath=//a[@href='/ApplicantForm']
${NAV_REG_MGMT_MAIN_COURSE}     xpath=//a[@href='/CourseGroup']
${NAV_REG_MGMT_SUB_COURSE}      xpath=//a[@href='/Course']
${NAV_REG_MGMT_NOTIFY}          xpath=//a[@href='/PopUp']
# สถานที่สอบ
${NAV_EXAM_LOCATION}            xpath=//a[@href='/ExamLocation']
# ประกาศผลสอบ
${NAV_RESULT_ANNOUNCE}          xpath=//a[@href='/ExamAnnounce']
# ประกาศคะแนนสอบ
${NAV_SCORE_ANNOUNCE}           xpath=//a[@href='/ExamScore']
# ตั้งค่าระบบ
${NAV_SETTING}                  xpath=//a[contains(.,'ตั้งค่าระบบ')]
${NAV_SETTING_PARAMETER}        xpath=//a[@href='/Parameter']
${NAV_SETTING_CONFIG}           xpath=//a[@href='/Config']
# รายงาน
${NAV_REPORT}                   xpath=//a[@href='/Report']
# ออกจากระบบ
${NAV_SIGNOUT}                  xpath=//a[@href='/Login/Logout']

# ข้อมูลการรับสมัคร
${BTN_INFO_LST_CREAT}           xpath=//a[@href='/Information/Detail']
${BTN_INFO_LST_UPDATE}          xpath=//tr[td[contains(text(),'${0}')] and td[contains(text(),'${1}')]]//a[contains(@href,'/Information/Detail/') and contains(@class,'btn-primary')]
${BTN_INFO_LST_DELETE}          xpath=//tr[td[contains(text(),'${0}')] and td[contains(text(),'${1}')]]//a[contains(@class,'btn-danger')]
