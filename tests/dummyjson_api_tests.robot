*** Settings ***
Documentation    Simple API smoke tests for https://dummyjson.com using Robot Framework RequestsLibrary.
Resource         ../resources/keywords/api_keywords.robot

Suite Setup      Create API Session
Suite Teardown   Close API Session

*** Test Cases ***
GET Product Returns HTTP 200
    [Tags]    get    smoke
    GET Product Should Return 200

GET Product With ETag Returns HTTP 304
    [Tags]    get    cache
    GET Product With ETag Should Return 304

GET Auth Me Without Token Returns HTTP 401
    [Tags]    get    auth
    GET Auth Me Without Token Should Return 401

POST Login Then GET Auth Me Returns HTTP 200
    [Tags]    post    get    auth
    POST Login And GET Auth Me Should Return 200

PUT And DELETE Product Return HTTP 200
    [Tags]    put    delete
    PUT And DELETE Product Should Return 200

