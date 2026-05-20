*** Settings ***
Library    Collections
Library    RequestsLibrary

Resource   ../variables/api_variables.robot

*** Keywords ***
Create API Session
    ${headers}=    Create Dictionary    Content-Type=application/json
    Create Session    dummyjson    ${BASE_URL}    headers=${headers}    verify=${True}

Close API Session
    Delete All Sessions

GET Product Should Return 200
    ${response}=    GET On Session    dummyjson    ${PRODUCT_PATH}    expected_status=200
    Should Be Equal As Integers    ${response.status_code}    200

GET Product With ETag Should Return 304
    ${first_response}=    GET On Session    dummyjson    ${PRODUCT_PATH}    expected_status=200
    ${etag}=    Get From Dictionary    ${first_response.headers}    ETag
    Should Not Be Empty    ${etag}

    ${headers}=    Create Dictionary    If-None-Match=${etag}
    ${response}=    GET On Session    dummyjson    ${PRODUCT_PATH}    headers=${headers}    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    304

GET Auth Me Without Token Should Return 401
    ${response}=    GET On Session    dummyjson    ${AUTH_ME_PATH}    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    401

Login With Available Credentials And Return Token
    ${primary_payload}=    Create Dictionary    username=${AUTH_USERNAME}    password=${AUTH_PASSWORD}
    ${primary_response}=    POST On Session    dummyjson    ${AUTH_LOGIN_PATH}    json=${primary_payload}    expected_status=any
    IF    ${primary_response.status_code} == 200
        ${primary_body}=    Evaluate    $primary_response.json()
        RETURN    ${primary_body['accessToken']}
    END

    ${fallback_payload}=    Create Dictionary    username=${FALLBACK_USERNAME}    password=${FALLBACK_PASSWORD}
    ${fallback_response}=    POST On Session    dummyjson    ${AUTH_LOGIN_PATH}    json=${fallback_payload}    expected_status=any
    Should Be Equal As Integers    ${fallback_response.status_code}    200
    ${fallback_body}=    Evaluate    $fallback_response.json()
    RETURN    ${fallback_body['accessToken']}

POST Login And GET Auth Me Should Return 200
    ${token}=    Login With Available Credentials And Return Token
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${response}=    GET On Session    dummyjson    ${AUTH_ME_PATH}    headers=${headers}    expected_status=200
    Should Be Equal As Integers    ${response.status_code}    200

PUT And DELETE Product Should Return 200
    ${payload}=    Create Dictionary    title=Updated by Robot Framework
    ${put_response}=    PUT On Session    dummyjson    ${PRODUCT_PATH}    json=${payload}    expected_status=200
    Should Be Equal As Integers    ${put_response.status_code}    200

    ${delete_response}=    DELETE On Session    dummyjson    ${PRODUCT_PATH}    expected_status=200
    Should Be Equal As Integers    ${delete_response.status_code}    200

