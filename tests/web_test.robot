*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}         https://the-internet.herokuapp.com/login
${BROWSER}     headlesschrome
${USERNAME}    tomsmith
${PASSWORD}    SuperSecretPassword!

*** Test Cases ***
Valid Login Should Succeed
    [Documentation]    Verify login works on demo site.
    Open Browser    ${URL}    ${BROWSER}
    Input Text      id=username    ${USERNAME}
    Input Text      id=password    ${PASSWORD}
    Click Button    css=button[type="submit"]
    Page Should Contain    You logged into a secure area!
    [Teardown]    Close Browser
