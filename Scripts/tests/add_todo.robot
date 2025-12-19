*** Settings ***
Resource    ../resources/keywords.robot
Test Setup  Open Todo App
Test Teardown  Close Todo App

*** Test Cases ***
Add New Todo Successfully
    Add Todo    Buy groceries
    Page Should Contain Text    Buy groceries
