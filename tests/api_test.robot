*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Get Single Post Should Return 200
    [Documentation]    Verify GET /posts/1 returns expected post data.
    Create Session    api    ${BASE_URL}
    ${resp}=    GET On Session    api    /posts/1    expected_status=200
    Should Be Equal As Integers    ${resp.json()}[id]    1
    Should Not Be Empty    ${resp.json()}[title]
