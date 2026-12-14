*** Settings ***
Resource       ../resources/api.resource
Suite Setup    Start API Session

*** Test Cases ***
Get Single Post Should Return 200
    [Documentation]    Verify GET /posts/1 returns expected post data.
    [Tags]    api    smoke
    ${resp}=    Get Post By Id    1
    Should Be Equal As Integers    ${resp.json()}[id]    1
    Should Not Be Empty    ${resp.json()}[title]

Get Missing Post Should Return 404
    [Documentation]    Verify GET /posts/99999 returns 404.
    [Tags]    api    negative
    Get Post By Id    99999    expected_status=404

Create Post Should Return 201
    [Documentation]    Verify POST /posts creates a resource.
    [Tags]    api    smoke
    ${resp}=    Create New Post    Robot Framework    Testing REST APIs
    Should Be Equal As Strings    ${resp.json()}[title]    Robot Framework
