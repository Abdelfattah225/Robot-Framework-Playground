*** Settings ***
Library   SeleniumLibrary

*** Variables ***
${LOGIN_PAGE_PATH}   file:///home/abdo/Workspace/ITI/18-RFW/Robot%20Framework/TC_02/loginPage.html
${EMAIL}    test@gmail.com    
${PASSWORD}    123456
*** Keywords ***
Open Login Page
    Open Browser    ${LOGIN_PAGE_PATH}    chrome
    Maximize Browser Window
    sleep   4s
Log IN HTML Page
    [Arguments]    ${email}     ${pass}
    Input Text    id:email    ${email}
    Input Text    id:password    ${pass}
    sleep    3s
    Click Button    id:loginBtn

*** Test Cases ***
TC_02
    [Documentation]    This test case verifies the login functionality of the application.
    Open Login Page
    Log IN HTML Page    ${EMAIL}    ${PASSWORD}

    Page Should Contain    Welcome, Abdelfattah
    Log To Console    Login successful!
    sleep    3s

    Close Browser

