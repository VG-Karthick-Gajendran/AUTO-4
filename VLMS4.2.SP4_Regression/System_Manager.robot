*** Settings ***
Documentation   This suite contains test cases of System Manager for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    SM_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    SM_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression    System_test
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC_Create Building
    [Tags]    Regression
    [Documentation]    TC to create a Building
    ${building_data}    Read TestData From Excel    TC_01    Building
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Building    Create Building
    Enter details to create building   ${building_data}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Confirmation Popup    ${Building_data}[BuildingName] Building has been created    ${building_data}[ButtonOption]
    Logout From VLMS Application

TC_Create Room
    [Tags]    Regression
    [Documentation]    TC to create a Room inside a building
    ${room_data}    Read TestData From Excel    TC_02    Room
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Room    Create Room
    Enter details to create Room    ${room_data}  
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Confirmation Popup    ${room_data}[RoomName] Building has been created    ${room_data}[ButtonOption]
    Logout From VLMS Application
    
TC_Create Entity Type with Automated Entity No
    [Tags]    Regression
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
    [Tags]    Regression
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
    [Tags]    Regression
    [Documentation]    This keyword is used to initiate and create Retirement
    ${Retirement_data}    Read TestData From Excel    TC_01    Retirement
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Retire    Select Retirement
    Intiate Retirement    ${Retirement_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Audit Trail Report    System Manager    Retire
    Verify Audit Trail Status    ${Retirement_data}    ${Retirement_data}[Retirement Name]
    Logout From VLMS Application
    
TC_Create Epic
    [Tags]    Regression
    [Documentation]    TC_01 Create Content And Verify The Epic
    ${epic_data}    Read TestData From Excel    TC_01    Epic
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Epic    Create Epic
    Enter The Details To Create Epic   ${epic_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create Defect
    [Tags]    Regression
    [Documentation]    TC_01 Create Content And Verify The Defect
    ${Defect_data}    Read TestData From Excel    TC_01    Defect
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Defect    Create Defect Masters
    Enter The Details To Create Defect   ${Defect_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create External Process Form
    [Tags]    Regression
    [Documentation]    This testcases used to create External Process Form
    ${form_data}    Read TestData From Excel    TC_01    EPM Form
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Form    Select Form List    True
    Enter Details in External Process Map Form  ${form_data}   ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create GxP Assessment Decision Tree Calculated Type
    [Tags]    Regression
    [Documentation]    This testcases used to create GxP Assessment Decision Tree Calculated Type
    ${decision_tree_data}    Read TestData From Excel    TC_02    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Decision Tree Page    System    Create    Decision Tree    Create Decision Tree    True
    Enter Details in Decision Tree    ${decision_tree_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create Content Generation Decision Tree with Duplicate
    [Tags]    Regression
    [Documentation]    This testcases used to create Content Generation Decision Tree with Duplicate
    ${decision_tree_data}    Read TestData From Excel    TC_03    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Decision Tree Page    System    Create    Decision Tree    Create Decision Tree    True
    Enter Details in Decision Tree    ${decision_tree_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Verify User Is Able Initiate,Assign And Author Task For New Entity
    [Tags]    Regression
    [Documentation]    Initiate Task For New Entity On The Initiate Task Page.
    ${initiate_data}    Read TestData From Excel    TC_12    Initiate
    ${assign_doc_data}    Read TestData From Excel    TC_16    Assign
    ${author_data}    Read TestData From Excel    TC_18_1    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Authoring Task
    Initiate Authoring Task    ${initiate_data}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Success Message    ${initiate_data}[Message]    ${initiate_data}[ButtonOption]
    Set Suite Variable    ${NEW_ENTITY}    ${initiate_data}[EntityName]
    Navigate To Assign Document Authoring For New Entity    ${NEW_ENTITY}
    Assign Document Author    ${assign_doc_data}    ${USER}    ${USER_PASSWORD}
    Verify Author Is Assigned For Document Authoring    ${assign_doc_data}    ${assign_doc_data}[Button]
    Navigate To Author Define Delieverable Page    ${DOC_NO}
    Route Define Document For Peer Review/Approval for SystemCCR    ${USER}    ${USER_PASSWORD}    Author Document    ${author_data}
    Navigate To Approve Define Delieverable Page    ${DOC_NO}
    Approve Define Document For SystemCCR    ${USER}    ${USER_PASSWORD}    ${author_data}
    Set Suite Variable    ${DOC_NO}
    Logout From VLMS Application
    # Log Actual And Expected Results    ${initiate_data}[ActualResult]    ${initiate_data}[ExpectedResult]
    Log Actual And Expected Results    Task is Initiated For New Entity   Task should be Initiated For New Entity

TC_Verify System Allows To Bind New Entity
    [Setup]    Wait Until Time    240
    [Tags]    Regression
    [Documentation]    This testcase used to verify system allows to Bind New Entity with approval process
    ${bindtask_data}    Read TestData From Excel    TC_11    BindTask
    ${initiate_data}    Read TestData From Excel    TC_12    Initiate
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Bind Task Page
    ${EXPECTED_MESSAGE}    Enter Details To Create Bind New Entity    ${bindtask_data}    ${DOC_NO}    ${NEW_ENTITY}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Bind Task Review Page    ${BIND_TASK_NO}
    Accept And Transfer The Bind Task    ${bindtask_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
    Navigate To Bind Task Review Page    ${BIND_TASK_NO}
    Accept Transferred Bind Task    ${bindtask_data}    ${BIND_TASK_NO}    ${USER}    ${USER_PASSWORD}
    Review Bind Task    ${bindtask_data}    ${BIND_TASK_NO}    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${USER}    ${USER_PASSWORD}
    Navigate To Bind Task Page    ${BIND_TASK_NO}
    Route Bind Task For Approval    ${bindtask_data}    ${BIND_TASK_NO}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Bind Task Page    ${BIND_TASK_NO}
    Route Back Bind Task To Creator    ${bindtask_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Bind Task Page    ${BIND_TASK_NO}
    Route Bind Task For Approval    ${bindtask_data}    ${BIND_TASK_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Bind Task Approve Page    ${BIND_TASK_NO}
    Reject Approval Bind Task   ${bindtask_data}    ${BIND_TASK_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${USER}    ${USER_PASSWORD}
    Navigate To Bind Task Page    ${BIND_TASK_NO}
    Route Bind Task For Approval    ${bindtask_data}    ${BIND_TASK_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Bind Task Approve Page    ${BIND_TASK_NO}
    Approve Rejected Bind Task   ${bindtask_data}    ${BIND_TASK_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Audit Trail Report    System Manager    Bind Task
    Verify Bind Task Status    ${BIND_TASK_NO}
    Logout From VLMS Application
    
TC_Create Historical Document Form
    [Tags]    Regression
    [Documentation]    This testcases used to create Historical Document Form
    ${form_data}    Read TestData From Excel    TC_02    EPM Form
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Form    Select Form List    True
    Historical Document Form Creation With Textbox Control  ${form_data}   ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create Update Deliverables Assessment Decision Tree
    [Tags]    Regression
    [Documentation]    This testcases used to create Update Deliverables Assessment Decision Tree
    ${decision_tree_data}    Read TestData From Excel    TC_04    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Decision Tree Page    System    Create    Decision Tree    Create Decision Tree    True
    Enter Details Update Deliverables Assessment Decision Tree    ${decision_tree_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create Schedule Assessment Decision Tree
    [Tags]    Regression
    [Documentation]    This testcases used to create Schedule Assessment Decision Tree
    ${decision_tree_data}    Read TestData From Excel    TC_05    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Decision Tree Page    System    Create    Decision Tree    Create Decision Tree    True
    Enter Details Schedule Assessment Decision Tree    ${decision_tree_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create Intended Use And Bind With Entity
    [Tags]    Regression
    [Documentation]    This testcases used to create Intended Use And Bind With Entity
    ${intended_data}    Read TestData From Excel    TC_01    IndentedUse
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Intended Use    Create Intended Use    True
    Enter Details in Create Intended Use    ${intended_data}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Bind    Intended Use    Bind Entity Intended Use    True
    Bind Intended Use With Entity        ${intended_data}    ${intended_data}[IntendUseName]     ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Create Reference And Bind Reference
    [Tags]    Regression
    [Documentation]    This testcases used to create Reference And Bind Reference
    ${parentreference_data}    Read TestData From Excel    TC_01    Reference
    ${childreference_data}    Read TestData From Excel    TC_02    Reference
    ${reference_data}    Read TestData From Excel    TC_03    Reference
    ${vault_data}    Read TestData From Excel    TC_06    Vault
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Reference Folder    Create Reference Folder    True
    Enter Details in Create Reference Folder    ${parentreference_data}
    Enter Details in Create Reference Folder    ${childreference_data}    ${parentreference_data}[ParntFolderName]
    Navigate To Module Tab    System    Create    Reference    Create References    True
    Enter Details In Create References    ${reference_data}    ${parentreference_data}[ParntFolderName]     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Bind    Bind Reference    Bind References    True
    Bind Reference With Framework    ${reference_data}    ${parentreference_data}[ParntFolderName]    ${reference_data}[Title]     ${USER}    ${USER_PASSWORD}
    Bind Reference With Project    ${reference_data}    ${parentreference_data}[ParntFolderName]    ${reference_data}[Title]     ${USER}    ${USER_PASSWORD}
    Bind Reference With Category    ${reference_data}    ${parentreference_data}[ParntFolderName]    ${reference_data}[Title]     ${USER}    ${USER_PASSWORD}
    Bind Reference With SubCategory    ${reference_data}    ${parentreference_data}[ParntFolderName]    ${reference_data}[Title]     ${USER}    ${USER_PASSWORD}
    Bind Reference With Entity    ${reference_data}    ${parentreference_data}[ParntFolderName]    ${reference_data}[Title]     ${USER}    ${USER_PASSWORD}
    Bind Reference With Validation Standard    ${reference_data}    ${parentreference_data}[ParntFolderName]    ${reference_data}[Title]     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Vault    View    Document    Vault Documents    True
    Naviagte To Vault Documents Tabs    Reference    Entity
    Verify System Allows To View Reference For Entity    ${reference_data}[Title]    ${vault_data}    ${SITE_NAME}    ${vault_data}[Entity]
    Logout From VLMS Application

TC_Create Effort Estimation
    [Tags]    Regression
    [Documentation]    This testcases used to Create Effort Estimation
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Effort Estimation    Create Effort Estimation    True
    Create Effort Estimation For Content Type     ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_Create Code Configuration For Category
    [Tags]    Regression
    [Documentation]    This keyword is used to create Code Configuration For Category
    ${uniqueid_data}    Read TestData From Excel    TC_01    UniqueIDs
    ${category_data}    Read TestData From Excel    TC_01    CatSub
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Category     Create Category    True
    Create Code Configuration For Category    ${category_data}    ${uniqueid_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_Create Code Configuration For Content Type
    [Tags]    Regression
    [Documentation]    This keyword is used to create Code Configuration For Content Type
    ${uniqueid_data}    Read TestData From Excel    TC_02    UniqueIDs
    ${content_type_data}    Read TestData From Excel    TC_01    ContentType
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Content Type    Create Content Type    True
    Create Code Configuration For Content Type    ${content_type_data}    ${uniqueid_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC_Verify System Allows To Bind Inherit Objects
    [Tags]    Regression
    [Documentation]    This testcase used to verify system allows to Bind Inherit Objects
    ${bindtask_data}    Read TestData From Excel    TC_01    InheritObjects
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Bind    Inherit Objects    Inherit Objects    True
    Bind Inherit Objects    ${bindtask_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_Verify System Allows To Bind Task-Transfer Entity
    [Tags]    Regression
    [Documentation]    This testcase used to verify system allows to Bind Task -Transfer Entity
    ${transfertask_data}    Read TestData From Excel    TC_01    TransferEntity
    ${entity_data}    Read TestData From Excel    TC_10    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System     Create     Sub Category     Create Sub Category   True
    Enter Details To Create SubCategory    ${transfertask_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Design Manager    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Set Suite Variable    ${TRANSFER_ENTITY}    ${DM_ENTITY}
    Navigate To Create Bind Task Page
    Enter Details To Transfer Entity    ${transfertask_data}    ${TRANSFER_ENTITY}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_Verify User Is Able Initiate,Assign And AuthorDocument For Update Effectie Date
    [Tags]    Regression
    [Documentation]    Author Non execuable document to update effective date
    ${initiate_data}    Read TestData From Excel    TC_13    Initiate
    ${assign_doc_data}    Read TestData From Excel    TC_18    Assign
    ${author_data}    Read TestData From Excel    TC_18_1    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Authoring Task
    Initiate Authoring Task    ${initiate_data}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Success Message    ${initiate_data}[Message]    ${initiate_data}[ButtonOption]
    Assign Document Author    ${assign_doc_data}    ${USER}    ${USER_PASSWORD}
    Verify Author Is Assigned For Document Authoring    ${assign_doc_data}    ${assign_doc_data}[Button]
    Navigate To Author Define Delieverable Page    ${DOC_NO}
    Route Define Document For Peer Review/Approval for SystemCCR    ${USER}    ${USER_PASSWORD}    Author Document    ${author_data}
    Navigate To Approve Define Delieverable Page    ${DOC_NO}
    Approve Define Document For SystemCCR    ${USER}    ${USER_PASSWORD}    ${author_data}
    Set Suite Variable    ${DOC_NO}
    Logout From VLMS Application

TC_Verify System Allows To Update Effective Date
    [Tags]    Regression
    [Documentation]    To verify system allows to Update Effective Date
    ${effect_data}    Read TestData From Excel    TC_01    EffectDate
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Update Effective Date Page    ${DOC_NO}
    Enter Details To Update Effective Date    ${effect_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    Effective Date Updated    btnMessageOk
    Logout From VLMS Application
