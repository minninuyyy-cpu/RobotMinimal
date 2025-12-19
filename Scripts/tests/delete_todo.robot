*** Settings ***
Resource    ../resources/keywords.robot
Test Setup  Open Todo App
Test Teardown  Close Todo App

*** Test Cases ***
Edit Existing Todo
    Add Todo    Old Task
    Long Press    xpath=//android.widget.TextView[@text='Old Task']
    Click Element    id=com.avjindersinghsekhon.minimaltodo:id/editToDoItem
    Input Text      id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText    Updated Task
    Click Element   id=com.avjindersinghsekhon.minimaltodo:id/makeToDoFloatingActionButton
    Page Should Contain Text    Updated Task
