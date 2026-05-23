*** Settings ***
Documentation    Simple API smoke tests for https://dummyjson.com using Robot Framework RequestsLibrary.
Resource         ../resources/keywords/api_keywords.robot

Suite Setup      Create API Session
Suite Teardown   Close API Session

*** Test Cases ***
01 GET Product Returns HTTP 200
    [Documentation]    Validate basic GET /products/1 response and key product fields.
    [Tags]    get    smoke
    GET Product Should Return 200

02 GET Product With ETag Returns HTTP 304
    [Documentation]    Validate conditional GET with ETag returns 304 Not Modified.
    [Tags]    get    cache
    GET Product With ETag Should Return 304

03 GET Auth Me Without Token Returns HTTP 401
    [Documentation]    Validate protected endpoint returns 401 when no bearer token is sent.
    [Tags]    get    auth
    GET Auth Me Without Token Should Return 401

04 POST Login Then GET Auth Me Returns HTTP 200
    [Documentation]    Validate login flow and authenticated access to /auth/me.
    [Tags]    post    get    auth
    POST Login And GET Auth Me Should Return 200

05 PUT And DELETE Product Return HTTP 200
    [Documentation]    Validate update and delete operations for product endpoint.
    [Tags]    put    delete
    PUT And DELETE Product Should Return 200

06 GET Product Returns HTTP 200 With Full Schema Validation
    [Documentation]    Validate GET /products/1 response against strict full product schema.
    [Tags]    get    schema
    GET Product Should Return 200 With Full Schema
