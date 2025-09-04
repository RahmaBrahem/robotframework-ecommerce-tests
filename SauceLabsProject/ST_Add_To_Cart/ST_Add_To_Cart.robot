# Copyright (c) 2025 RahmaBrahem
# Licensed under the MIT License.
# See the LICENSE file in the project root for license information.
*** Settings ***
Documentation    code factorisé 
Metadata    Author    Rahma
Library    SeleniumLibrary
Resource    ./Function/function.robot
Resource    ../ST_Connexion/Function/function.robot    

*** Test Cases ***   
Se connecter
    Ouvrir le navigateur
    Login User    ${valid_user_standard}    ${passwordGeneral}
Filtrer et Ajouter un article au panier
    Filtrer les prix low to high
    Add To Cart