*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${LOGIN_URL}       https://the-internet.herokuapp.com/login
${BROWSER}         headlesschrome
${USERNAME_LOC}    id=username
${PASSWORD_LOC}    id=password
${SUBMIT_LOC}      css=button[type="submit"]

*** Keywords ***
Open Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}

Submit Credentials
    [Arguments]    ${username}    ${password}
    Input Text      ${USERNAME_LOC}    ${username}
    Input Text      ${PASSWORD_LOC}    ${password}
    Click Button    ${SUBMIT_LOC}

Should See Secure Area
    Wait Until Page Contains    You logged into a secure area!    timeout=10s

Should See Invalid Login Error
    Wait Until Page Contains    Your username is invalid!    timeout=10s
