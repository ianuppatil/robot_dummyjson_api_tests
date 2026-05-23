*** Settings ***
Library    ../libraries/schema_validator.py

Resource   common_keywords.robot
Resource   schema_keywords.robot

*** Keywords ***
GET Product Should Return 200
    ${response}=    GET On Session    dummyjson    ${PRODUCT_PATH}    expected_status=200
    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Evaluate    $response.json()
    Dictionary Should Contain Key    ${body}    id
    Dictionary Should Contain Key    ${body}    title
    Dictionary Should Contain Key    ${body}    price
    Should Be Equal As Integers    ${body}[id]    1
    Should Not Be Empty    ${body}[title]

    ${schema}=    Get Product Response Schema
    Validate Json Schema    ${body}    ${schema}

GET Product Should Return 200 With Full Schema
    ${response}=    GET On Session    dummyjson    ${PRODUCT_PATH}    expected_status=200
    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Evaluate    $response.json()
    Should Be Equal As Integers    ${body}[id]    1
    Should Not Be Empty    ${body}[title]

    ${schema}=    Get Product Full Response Schema
    Validate Json Schema    ${body}    ${schema}

GET Product With ETag Should Return 304
    ${first_response}=    GET On Session    dummyjson    ${PRODUCT_PATH}    expected_status=200
    ${etag}=    Get From Dictionary    ${first_response.headers}    ETag
    Should Not Be Empty    ${etag}

    ${headers}=    Create Dictionary    If-None-Match=${etag}
    ${response}=    GET On Session    dummyjson    ${PRODUCT_PATH}    headers=${headers}    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    304
    Should Contain    ${response.reason}    Not Modified

PUT And DELETE Product Should Return 200
    ${payload}=    Create Dictionary    title=Updated by Robot Framework
    ${put_response}=    PUT On Session    dummyjson    ${PRODUCT_PATH}    json=${payload}    expected_status=200
    Should Be Equal As Integers    ${put_response.status_code}    200

    ${put_body}=    Evaluate    $put_response.json()
    Dictionary Should Contain Key    ${put_body}    id
    Dictionary Should Contain Key    ${put_body}    title
    Should Be Equal    ${put_body}[title]    Updated by Robot Framework

    ${product_schema}=    Get Product Response Schema
    Validate Json Schema    ${put_body}    ${product_schema}

    ${delete_response}=    DELETE On Session    dummyjson    ${PRODUCT_PATH}    expected_status=200
    Should Be Equal As Integers    ${delete_response.status_code}    200

    ${delete_body}=    Evaluate    $delete_response.json()
    Dictionary Should Contain Key    ${delete_body}    isDeleted
    Should Be True    ${delete_body}[isDeleted]

    ${delete_schema}=    Get Delete Response Schema
    Validate Json Schema    ${delete_body}    ${delete_schema}

