*** Settings ***
Resource    ../resources/keywords.robot
Test Setup  Open Todo App
Test Teardown  Close Todo App

*** Test Cases ***
Delete Todo
    Add Todo    Task To Delete
    Long Press    xpath=//android.widget.TextView[@text='Task To Delete']
    Click Element    id=com.avjindersinghsekhon.minimaltodo:id/deleteToDoItem
    Page Should Not Contain Text    Task To Delete
