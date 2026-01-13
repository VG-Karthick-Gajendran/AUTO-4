*** Settings ***
Documentation     This Frame file has all frame type locators of web application


*** Variables ***
# robocop: disable=section-variable-not-uppercase
${iframe.framecontent}    //iframe[@id="framecontent"]
${iframe.content.document_frame}    //iframe[@id="iframDoc"]
${iframe.content.document.frame_editor}    //iframe[@name="frameEditor"]
${iframe.library_frame.screen}    //iframe[@id="lbIframe"]
${iframe.fix.table_header&type}    id=ifrmeDetails
${iframe.view_icon.view_details.frame}    //iframe[@id="lbIframe"]
${iframe.home.inventory_details}    //iframe[@id='WebSplitter1_InventoryDetails']
${iframe.assessment.create.framework}    //iframe[@id='EntFields_gvMain_ctl02_gvIni_ctl02_txtLTA_DesignIFrame']
${iframe.project.create.project_desc}    //iframe[@id='txtProjDesc_DesignIFrame']
${iframe.project.create.define.form_field}    //iframe[contains(@id,'EntFields_gvMain')]
${iframe.execution.execute.electronic_execution}    //iframe[@id='iframToolBar']
${iframe.execution.execute.electronic_execution.actual_result}    //iframe[contains(@id,'WebSplitter1_tcExecution_txtExeCol')]
${iframe.execution.execute.electronic_execution.actual_result1}    //iframe[@id='WebSplitter1_tcExecution_txtExeCol4_designEditor']
${iframe.execution.execute.electronic_execution.test.pdf_evidence}    //iframe[@id='txtevidence_designEditor']
${iframe.execution.execute.electronic_execution.exception_template}    id=EntFields_gvMain_ctl02_gvIni_ctl02_txtLTA_DesignIFrame
${iframe.execution.execute.electronic_execution.evidence}    //iframe[contains(@id,'WebSplitter1_tcExecution_txtExeCol')]
${iframe.execution.execute.electronic_execution.summary.execution_summary}    id=txtDescription_tw_DesignIFrame
${iframe.execution.execute.electronic_execution.summary.analysis}    id=gvSummary_ctl02_txtDescription_DesignIFrame
${iframe.execution.execute.electronic_execution.summary.conclusion}    id=gvSummary_ctl03_txtDescription_DesignIFrame
${iframe.home.document.chart.execution.view_document}    //iframe[@id="IframDoc"]
${iframe.system.create.form.control_creation.settings.helptext}    id=txtHelp1_DesignIFrame
${iframe.design.feature_request.action.create.accept_criteria}    id=grdProductBackLogUserStory_ctl04_ftbTitle_DesignIFrame
${iframe.design.feature_request.story_point_assessment}    id=frameStoryPoint
${iframe.design.release_plan.create_task.description}    //iframe[contains(@id,"ftbTitle_DesignIFrame")]
${iframe.design.requirements.create_req_category}    id=dmReqIframe
${iframe.design.requirements.initiate_req_category} 
${iframe.vault.view.document.doc_details}    id=libsrc
${iframe.vault.view.document.approved_doc_details}    id=frmDetails
${iframe.content.template.description}    //iframe[@id="txtBoxDesc_DesignIFrame"]
${iframe.Retire.Intiate.Scope}    //iframe[@id='grdFields_ctl02_txtFieldValue_DesignIFrame']
${iframe.Retire.Intiate.Description}    //iframe[@id='grdFields_ctl03_txtFieldValue_DesignIFrame']
${iframe.system.bind.reference}    //iframe[@id="frmBindRef"]
${iframe.execution.execute.electronic_execution.reason_to_edit}    //iframe[contains(@id,'WebSplitter1_tcExecution_txtReasonCol_designEditor')]
${iframe.design.feature_request.action.create.source}    //span[@id='select2-grdProductBackLogUserStory_ctl05_ddlTitle-container']
${iframe.design.feature_request.action.create.priority}    //span[@id='select2-grdProductBackLogUserStory_ctl06_ddlTitle-container']
${iframe.design.releasesummary.scopetab}    //iframe[@id='ftbTextArea_DesignIFrame']
${iframe.design.inventory.releasesplandeatilstab}    //iframe[@id='WebSplitter1_InventoryDetails']