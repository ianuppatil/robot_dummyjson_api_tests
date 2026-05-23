*** Settings ***
Library    ../libraries/schema_validator.py

Resource   common_keywords.robot
Resource   schema_keywords.robot

*** Keywords ***
GET Auth Me Without Token Should Return 401
    ${response}=    GET On Session    dummyjson    ${AUTH_ME_PATH}    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    401

    ${body}=    Evaluate    $response.json()
    Dictionary Should Contain Key    ${body}    message
    Should Not Be Empty    ${body}[message]

Login With Available Credentials And Return Token
    ${primary_payload}=    Create Dictionary    username=${AUTH_USERNAME}    password=${AUTH_PASSWORD}
    ${primary_response}=    POST On Session    dummyjson    ${AUTH_LOGIN_PATH}    json=${primary_payload}    expected_status=any
    IF    ${primary_response.status_code} == 200
        Should Be Equal As Integers    ${primary_response.status_code}    200
        ${primary_body}=    Evaluate    $primary_response.json()
        ${login_schema}=    Get Login Response Schema
        Validate Json Schema    ${primary_body}    ${login_schema}
        Should Be Equal    ${primary_body}[username]    ${AUTH_USERNAME}
        Should Not Be Empty    ${primary_body}[accessToken]
        RETURN    ${primary_body}[accessToken]
    END

    ${fallback_payload}=    Create Dictionary    username=${FALLBACK_USERNAME}    password=${FALLBACK_PASSWORD}
    ${fallback_response}=    POST On Session    dummyjson    ${AUTH_LOGIN_PATH}    json=${fallback_payload}    expected_status=any
    Should Be Equal As Integers    ${fallback_response.status_code}    200

    ${fallback_body}=    Evaluate    $fallback_response.json()
    ${login_schema}=    Get Login Response Schema
    Validate Json Schema    ${fallback_body}    ${login_schema}
    Should Not Be Empty    ${fallback_body}[accessToken]
    RETURN    ${fallback_body}[accessToken]

POST Login And GET Auth Me Should Return 200
    ${token}=    Login With Available Credentials And Return Token
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${response}=    GET On Session    dummyjson    ${AUTH_ME_PATH}    headers=${headers}    expected_status=200
    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Evaluate    $response.json()
    Dictionary Should Contain Key    ${body}    id
    Dictionary Should Contain Key    ${body}    username
    Dictionary Should Contain Key    ${body}    email
    Should Not Be Empty    ${body}[username]

    ${schema}=    Get Auth Me Response Schema
    Validate Json Schema    ${body}    ${schema}

