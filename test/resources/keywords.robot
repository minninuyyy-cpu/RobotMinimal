*** Settings ***
Library    AppiumLibrary
Resource   variables.robot

*** Keywords ***
Open Todo App
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=UiAutomator2

Close Todo App
    Close Application

Add Todo
    [Arguments]    ${todo}
    Click Element    id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
    Input Text      id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText    ${todo}
    Click Element   id=com.avjindersinghsekhon.minimaltodo:id/makeToDoFloatingActionButton
