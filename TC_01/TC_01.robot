*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_01
    Open Browser    https://www.google.com/    chrome
    Maximize Browser Window
    Input Text    name:q    Robot Framework Tutorial
    Sleep    10s
    Close Browser