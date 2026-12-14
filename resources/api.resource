*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Keywords ***
Start API Session
    Create Session    api    ${BASE_URL}    verify=${True}

Get Post By Id
    [Arguments]    ${post_id}    ${expected_status}=200
    ${resp}=    GET On Session    api    /posts/${post_id}    expected_status=${expected_status}
    RETURN    ${resp}

Create New Post
    [Arguments]    ${title}    ${body}    ${user_id}=1
    &{payload}=    Create Dictionary    title=${title}    body=${body}    userId=${user_id}
    ${resp}=    POST On Session    api    /posts    json=${payload}    expected_status=201
    RETURN    ${resp}
