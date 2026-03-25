*** Settings ***
Library     String
Library     Browser
Resource    ../Variables/VariableGlobal.robot


*** Keywords ***
Open Website
    [Documentation]    To Open the Browser and navigate to the URL
    [Arguments]    ${arg_URL}
    ${browser_count}=    Browser.Get Browser Ids
    IF    len($browser_count) == 0
        New Browser    chromium    headless=False    channel=msedge    args=["--start-maximized"]
    END
    New Context    viewport=${None}
    New Page    ${arg_URL}

Click Update Button In Information List Page
    [Documentation]    Click the Update Button In Information List Page
    [Arguments]    ${year}    ${program}
    ${btn}=    String.Format String    ${BTN_INFO_LST_UPDATE}    ${year}    ${program}
    Browser.Click    ${btn}

Click Delete Button In Information List Page
    [Documentation]    Click the Delete Button In Information List Page
    [Arguments]    ${year}    ${program}
    ${btn}=    String.Format String    ${BTN_INFO_LST_DELETE}    ${year}    ${program}
    Browser.Click    ${btn}
