*** Settings ***
Documentation       Includes keywords for web scraping for ebay website
...                 (c) 2025 
...                 ---
...                 @author Ahmed Abdelkareem

Library         SeleniumLibrary
Library         JSONLibrary



*** Variables ***
${JSON_FILE}    ${CURDIR}/locators_and_vars.json

*** Keywords ***
Load JSON Data
    [Documentation]    this keyword to load data from kson file to use it 
    ${data}=    Load JSON From File    ${JSON_FILE}
    Set Suite Variable    ${JSON_DATA}    ${data}

Navigate To Ebay Website
    [Documentation]    this keyword to open google chroume and navigate to ebay website 
    Open Browser    ${JSON_DATA["config"]["google_url"]}    ${JSON_DATA["config"]["browser"]}
    Sleep           2s
    Maximize Browser Window
    Wait Until Element Is Visible    ${JSON_DATA["locators"]["search_input"]}
    Capture Page Screenshot    

Search For Car Model And Log Result
    [Documentation]    this keyword to Search For Car Model And Log Result
    Input Text    ${JSON_DATA["locators"]["search_input"]}    ${JSON_DATA["config"]["mazda_searh_keyword"]}    
    Click Button    ${JSON_DATA["locators"]["search_button"]}
    ${Result}    Get Text    ${JSON_DATA["locators"]["search_result_header"]}
    Log    message=${Result}
    Capture Page Screenshot
    
Filter For Manual Cars 
    [Documentation]    Filter For Manual Cars
    Scroll Element Into View    ${JSON_DATA["locators"]["manual_filter"]}
    Click Element    ${JSON_DATA["locators"]["manual_filter"]}
    Capture Page Screenshot