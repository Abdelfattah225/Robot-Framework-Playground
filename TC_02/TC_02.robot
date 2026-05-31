*** Settings ***
Library   SeleniumLibrary

*** Variables ***
${LOGIN_PAGE_PATH}   file:///home/abdo/Workspace/ITI/18-RFW/Robot%20Framework/TC_02/loginPage.html
${EMAIL}    test@gmail.com    
${PASSWORD}    123456
*** Test Cases ***
TC_02
    open Browser    ${LOGIN_PAGE_PATH}    chrome
    Maximize Browser Window

    Input Text    id:email    ${EMAIL}
    Input Text    id:password    ${PASSWORD}
    Click Button    id:loginBtn

    Page Should Contain    Welcome, Abdelfattah
    Log To Console    Login successful!

    sleep    5s
    Close Browser

