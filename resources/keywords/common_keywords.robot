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

