# Copyright (c) 2025 RahmaBrahem
# Licensed under the MIT License.
# See the LICENSE file in the project root for license information.
*** Settings ***
Documentation    code factorisé 
Library    SeleniumLibrary
Resource    ../Variables/variables.robot

*** Keywords ***
Ouvrir le navigateur 
    Open Browser    ${url}    ${browser}
Login User
    [Arguments]    ${userName}    ${password}
    Wait Until Element Is Visible    ${champ_username}
    Input Text    ${champ_username}    ${userName}
    Input Password    ${champ_password}    ${password}
    Click Element    ${login_button}