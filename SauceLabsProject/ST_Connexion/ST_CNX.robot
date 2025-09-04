# Copyright (c) 2025 RahmaBrahem
# Licensed under the MIT License.
# See the LICENSE file in the project root for license information.
*** Settings ***
Documentation    code factorisé 
Metadata    Author    Rahma
Library    SeleniumLibrary
Resource    ./Function/function.robot

*** Test Cases ***
Se connecter avec invalid user locked
    [Tags]    invalidpath 
    Ouvrir le navigateur
    Login User    ${invalid_user_locked}    ${passwordGeneral}
    
Se connecter avec invalid user problem
    [Tags]    invalidpath
    Login User    ${invalid_user}    ${passwordGeneral}
    
Se connecter avec valid user
    [Tags]    validpath
    Login User    ${valid_user_standard}    ${passwordGeneral}