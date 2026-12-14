*** Settings ***
Resource         ../resources/login.resource
Test Setup       Open Login Page
Test Teardown    Close Browser

*** Test Cases ***
Valid Login Should Succeed
    [Documentation]    Verify valid credentials reach the secure area.
    [Tags]    web    smoke
    Submit Credentials    tomsmith    SuperSecretPassword!
    Should See Secure Area

Invalid Login Should Show Error
    [Documentation]    Verify invalid credentials show an error message.
    [Tags]    web    negative
    Submit Credentials    wronguser    wrongpass
    Should See Invalid Login Error
