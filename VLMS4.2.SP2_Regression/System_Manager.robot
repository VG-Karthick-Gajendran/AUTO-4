*** Settings ***
Documentation   This suite contains test cases of System Manager for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    SM_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    SM_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC_Create Building
    [Documentation]    TC to create a Building
    ${building_data}    Read TestData From Excel    TC_01    Building
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Building    Create Building
    Enter details to create building   ${building_data}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Confirmation Popup    ${Building_data}[BuildingName] Building has been created    ${building_data}[ButtonOption]

TC_Create Room
    [Documentation]    TC to create a Room inside a building
    ${room_data}    Read TestData From Excel    TC_02    Room
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Room    Create Room
    Enter details to create Room    ${room_data}  
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Confirmation Popup    ${room_data}[RoomName] Building has been created    ${room_data}[ButtonOption]

TC_Create Entity Type with Automated Entity No
    [Documentation]    Create Entity Type And Verify It.
    ${Group_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    EntityType
    ${system_entity_data}    Read TestData From Excel    TC_05    EntityType  
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Entity Type
    Create Entity Type    ${system_entity_data}
    Verify Entity Type Is Routed For Review/Approval    ${system_entity_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Audit Trail Report Page For Entity Type
    Verify Audit Trail Status    ${system_entity_data}    ${ENTITY_TYPE_ID}
    ${entity_data}    Read TestData From Excel    TC_06    Entity
    Navigate To Module Tab    ${entity_data}[Module]    ${entity_data}[Function]    ${entity_data}[Item]    ${entity_data}[PageName]
    Create Entity For Automated Entity No   ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application

TC_Create Entity Type with Hybrid Entity No
    [Documentation]    Create Entity Type And Verify It.
    ${Group_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    EntityType
    ${system_entity_data}    Read TestData From Excel    TC_06    EntityType
    ${entity_data}    Read TestData From Excel    TC_07    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Entity Type
    Create Entity Type    ${system_entity_data}
    Verify Entity Type Is Routed For Review/Approval    ${system_entity_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    ${entity_data}[Module]    ${entity_data}[Function]    ${entity_data}[Item]    ${entity_data}[PageName]
    Create Entity    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application

TC_Intiate Retirement
    [Documentation]    This keyword is used to initiate and create Retirement
    ${Retirement_data}    Read TestData From Excel    TC_01    Retirement
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Retire    Select Retirement
    Intiate Retirement    ${Retirement_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Audit Trail Report    System Manager    Retire
    Verify Audit Trail Status    ${Retirement_data}    ${Retirement_data}[Retirement Name]

TC_Create Epic
    [Documentation]    TC_01 Create Content And Verify The Epic
    ${epic_data}    Read TestData From Excel    TC_01    Epic
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Epic    Create Epic
    Enter The Details To Create Epic   ${epic_data}    ${USER}    ${USER_PASSWORD}

TC_Create Defect
    [Documentation]    TC_01 Create Content And Verify The Defect
    ${Defect_data}    Read TestData From Excel    TC_01    Defect
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Defect    Create Defect Masters
    Enter The Details To Create Defect   ${Defect_data}    ${USER}    ${USER_PASSWORD}

TC_Create External Process Form
    [Documentation]    This testcases used to create External Process Form
    ${form_data}    Read TestData From Excel    TC_01    EPM Form
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Form    Select Form List    True
    Enter Details in External Process Map Form  ${form_data}   ${USER}    ${USER_PASSWORD}

TC_Create GxP Assessment Decision Tree Calculated Type
    [Documentation]    This testcases used to create GxP Assessment Decision Tree Calculated Type
    ${decision_tree_data}    Read TestData From Excel    TC_02    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Decision Tree Page    System    Create    Decision Tree    Create Decision Tree    True
    Enter Details in Decision Tree    ${decision_tree_data}    ${USER}    ${USER_PASSWORD}

TC_Create Content Generation Decision Tree with Duplicate
    [Documentation]    This testcases used to create Content Generation Decision Tree with Duplicate
    ${decision_tree_data}    Read TestData From Excel    TC_03    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Decision Tree Page    System    Create    Decision Tree    Create Decision Tree    True
    Enter Details in Decision Tree    ${decision_tree_data}    ${USER}    ${USER_PASSWORD}