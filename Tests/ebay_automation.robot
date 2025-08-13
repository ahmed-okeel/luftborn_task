*** Settings ***
Documentation    Include test case to automate ebay website 
...              
...              @author Ahmed Abdelkareem     


Resource        ebay_automation.resource  
Suite Setup       Load JSON Data

*** Variables ***
${URL}    https://www.google.com


*** Test Cases ***
Automate Ebay Website
    [Documentation]    this test case to automate open ebay main page and search for specific word and validata data 
    
    Navigate To Ebay Website 
    Search For Car Model And Log Result
    Filter For Manual Cars 
    
