*** Settings ***
Documentation     This Button file has all button type locators of web application


*** Variables ***
# robocop: disable=section-variable-not-uppercase
${button.submit/reset}    id=btnreplaceText
${button.save}    //input[@value='Save']
${button.content.assign.document.initiate}    btnInitiateDevelop
${button.content.assign.authoring.additional_entity}    //label[@for='rbtnIncludeAdditionalEntitiesYes']
${button.content.assign.authoring.decision_tree}    //table[@id='rbtnEnableDestree']//label[text()='replaceText']
${button.module}    //div[@id="menuScrollDiv"]//a[text()="replaceText"]
${button.module.tab}    //li[contains(@class,"selected")]//div[@class="megamenu-tab-links"]//span[text()="replaceText"]
${button.module.tab.content}    //div[@class="subs-inner" and @style="display: block;"]//div[contains(@class,"content-holder")]//div[@style="display: block;"]//h5[text()="replaceText"]
${button.success_alert.ok}    //input[@id='btnMessageOk']
${button.calendar.date.options}    //td[text()='replaceText1' and contains(@id,'replaceText2')]
${button.massupload.calendar.date.options}    //div[contains(@style,'visibility: visible;')][@class="calender-dropdown"]//td[text()='replaceText1' and contains(@id,'replaceText2')]
${button.calendar.today_date}    //td[contains(text(),'Today: ') and contains(@id,'replaceText')]
${button.electronic_sign.submit/cancel}    id=val1_btnreplaceText
${button.test.electronic_sign.submit/cancel}    id=btnverify
${button.notification_popup.ok}    id=btnMessageOk
${button.notification_popup.home}    id=val1_LinkButton1
${button.content.document.left_menu}    //button[contains(@id,'replaceText')]
${button.content.assign.authoring.peer_review.addcomment}    //button[text()='Add Comment']
${button.common.btn_name}    //input[@value='replaceText']
${button.content.author.doc.decision_tree.complete}    //input[@value="Complete"]
${button.content.author.doc.decision_tree.previous/next}    //a//span[text()='replaceText']
${button.notification.ok/cancel}    //input[@id="replaceText"]
${button.edit/save_draft}    //input[@value='replaceText' and @id='btnSaveDraft']
${button.content.author.doc.appended_popup.ok}    //input[@id="btnConfirmOk"]
${button.home_page.title.tabs}    //ul[@class='nav nav-tabs mb_1']//li[@role='subtab']/a[contains(text(),'replaceText')]
${button.home_page.title.subta'replaceText'bs}    //div[@id='Tasktab']//li[@role='subtab']/a[contains(text(),'replaceText')]
${button.content.assign.authoring.peer_review.add_chat}    //button[@id='chat-msg-btn-add']
${button.content_library.tabs}    //div[@id='UltraWebTab1_header']//span[contains(text(),'replaceText')]
${button.content_library.saved.notification.ok}    (//input[@id="replaceText"])[2]
${button.content_generation.process_flow_diagram}    //input[@id="btnProcessFlowDiagram"]
${button.content.assign.document.add_approver}    //input[@id='vgw_btnAddApprovers']
${button.content.assign.document.delete}    //div[@id="vgw_ApproverTable"]//center//a[contains(@id,'Remove') and contains(@href,'true')]
${button.content.assign.document.approver.save}    //input[@id='vgw_btnESave']
${button.content.author.document.trace_matrix.uncovered_test_cases}    //a[@id='btnUnCover']
${button.content.author.document.trace_matrix.uncovered_test_cases.close}    //a[@id='lbClose']
${button.page_no}    //td//a[text()='replaceText']
${button.content.document.workflow.group_plus}    //input[@class='Group-plus']
${button.tab_title.document_id}    //span[@id='txtValDocNoTitle']
${button.verify_mapping}   (//a[text()='Verify Mapping'])[2]
${button.document.add_reply.reply_button}    //button[text()='Reply']
${button.document.add_attachments.upload}    //input[@value="Upload"]
${button.document.add_attachments.browse}    (//a[contains(text(),"Browse")])[2]
${button.document.edit}    //input[@value='Edit']
${button.alert_notification.mapping.ok}    //span[contains(text(),'replaceText')]/ancestor::div[contains(@class,'container-fluid popup')]//input
${button.assessment.create.framework.delivrable_option}    (//span[text()='replaceText1']//following::label[text()='replaceText2'])[1]
${button.inventory.entityname}    //input[contains(@value,'replaceText')]
${button.project.create.define.entity.save}    //span[text()='Save']
${button.project.create.define.next}    id=btnvwVPOneNext
${button.project.create.deliverables.next}    id=btnvwVPTwoNext
${button.project.create.phase.next}    id=btnvwVPThreeNext
${button.content.create.tracematrix.calendar}    //table[@id='txtTargetDt']
${button.system.create.bind_task.entity.save}    //input[starts-with(@id,"replaceText") and @value="Save"]
${button.content.initiate.ccr.calendar}    //table[@id='txtBoxClosureDate']
${button.content.initiate.ccr.additionaldeliverables.save}    //input[@name='btnSaveEnties']
${button.ccr.stakeholder.stakeholderassessment.sec1}    //table[@id='gvCurSH']//following::h4//span[@id='gvCurSH_ctl02_lnbsectionName']
${button.report.adhocreport.fields.formfields.save}    //input[contains(@id,'replaceText')]
${button.ccr.plan.implementaionpage.authoring.assign}    //table[@id='grvDevelopment']//following::input[contains(@name,'grvDevelopment') and @value='Assign']
${button.content.create.trace_matrix.save_docs.trace_matrix}    //a[@id="btnGenerateTrace"]
${button.report.view.audit_trail_report.search}	   //input[@id='ASPxSplitter1_btnSearch']
${button.content.author.deliverables.impactdeliveriables.table2}    //table[@id='FpReqExcel_cmdTable']//span//nobr[contains(text(),'Table 2')]
${button.ccr.plan.implementaionpage.authoring.contenttype.assign}    //table[@id='grvDevelopment']//following::span[text()='replaceText']//following::input[contains(@name,'grvDevelopment') and @value='Assign']
${button.common.name}    //input[@name='replaceText']
${button.content.author.content_library.import.browse}    //input[@class="uploadButton"]
${button.content.author.content_library.table.search.save}    //input[@id="btnSave"]
${button.content.author.content_library.import.upload.save}    //input[@id="btnShows"]
${button.content.save}    //input[@name='btnSave']
${button.execution.execute.electronic_execution.status}	   //label[text()='replaceText']
${button.execution.execute.electronic_execution.record}	   //a[@id='WebSplitter1_btnRecord']
${button.execution.execute.electronic_execution.image}    //a[@id='WebSplitter1_btnimage']
${button.execution.execute.electronic_execution.test.excel_image}    //div[@id='divtools']//span[text()='Image']
${button.execution.execute.electronic_execution.test.pdf_image}    //a[@class='imagetool' and contains(@id,'A')]
${button.execution.execute.electronic_execution.test.pdf_file}    //a[@class='Filetool']
${button.execution.execute.electronic_execution.test.pdf_record}    //a[@id='btnrecorddata']
${button.execution.execute.electronic_execution.test.pdf_submit}    id=btneditsubmitdata
${button.execution.execute.electronic_execution.capture_screenshot}    id=btnScreenSnapshot
${button.execution.execute.electronic_execution.test_screensnap}    id=btnscreen_snap
${button.execution.execute.electronic_execution.textbox_properties.ok}    //button[text()='OK']
${button.execution.execute.electronic_execution.table.cell.bold}    (//i[@class='dx-icon dx-icon-bold'])[6]
${button.execution.execute.electronic_execution.image_capture}    id=CaptureOk
${button.execution.execute.electronic_execution.file}    //a[@id='WebSplitter1_btnfile']
${button.execution.assign.submit}    //input[@id='btnSubmit']
${button.home.dashboard.settings}    //button[@class='btn btn-default setting-btn']//img
${button.home.dashboard.chart.generate}    id=GenerateChart
${button.assessment.create.template.business_rule.save}    id=btnSaveBusiness
${button.assessment.create.template.validation_criteria.save}    //span[text()="Validation Criteria"]/ancestor::div//input[@id="btnSave"]
${button.assessment.create.template.business_rule_assessment.save}    id=btnAddBusinessRule
${button.assessment.perform_assessment.accept}    //input[contains(@id,"btnAcceptSection")]
${button.system.create.form.control_creation.settings.save}    //input[@id="btnClick"]
${button.system.create.form.control_creation.save}    id=btnSaveFields
${button.design.menu_tab}    //div[@id="UCTabEntityDetails_dvMenuList"]//span[text()[normalize-space()="replaceText"]]
${button.design.create_release_plan.resource.save}    id=btnSaveResGrp
${button.design.create_release_plan.feature_req.add}    id=btnFRselect
${button.design.risk_assessment.risk_id.risk_assessment.save}    id=Button1
${button.system.create.decision_tree.section.answer.add}    id=UltraWebTab1_grvSections_ctl02_btnAddAnswer
${button.system.create.decision_tree.section.answer.decision_required}    //a[text()='Add']
${button.system.create.decision_tree.section.action.content_library.add}    //input[@class='btnn btn-secondary add-btn' and @id='btnAdd']
${button.content.author.external_document.pdf.col_type.setting.save}    btnpropertysave
${button.content.author.external_document.pdf.page}    //button[text()='Page 3(1)']
${button.content.assign.document.add_reviewer}    id=vgw_btnAddReviewers
${button.vault.view.document.approved.search.parametric_section.save_search}    id=btnSaveSearch
${button.report.view.audit_trial_report.page_count}    //tr[@class='paginationno']//table//td
${button.report.view.audit_trial_report.page}    //a[text()='replaceText']
${button.report.view.audit_trial_report.page_double_right}    //i[@class='fa fa-angle-double-right']/ancestor::td/preceding-sibling::td/a[text()='...']
${button.vault.view.document.approved_doc_details.table.pdf.download.comment.submit}    //input[contains(@onclick,'Submitvalue')]
${button.initiate.content_library.new_task_type}    //label[contains(text(),'replaceText')]
${button.content.author.external_document.word.search.back}   //button[@result='back']
${button.content.author.external_document.word.search.replace}    //button[text()='Replace']
${button.risk.create.riskmodel.select_risk_factors.save_risk_factor}    id=btnFactorSave
${button.content.author.external_document.word.search.ok}    //button[@result='ok']
${button.universal.submit}    //input[@id="btnSubmit"]
${button.home.icon}    //span[contains(text(),'Home')]
${button.home.settings}    //button[@id="btnsettings"]
${button.home.dashboard.save}    //button[@id="tasksett"]
${button.home.Dashboard.Tab}    //a[text()='Dashboard']/parent::li[@id="dashboardtab"]
${button.content.author.document.review_changes_popup.next}    //div[@id="id-review-button-next"]
${button.common.accept}    //input[@id='btnAccept']
${button.boundTo}    //input/following-sibling::label[text()='replaceText']
${button.design.sprint.calendar.startdate.todaydate}    //div[@id="txtEstimatedStartDate_container"]//td[@class='calender-today']
${button.content.author.massupload.add}    //input[@value="Add"]
${button.content.massupload.calender}    //table[contains(@id,'txtBoxTargetDate')][@style="width:120px;height:20px;"]
${button.content.bind.document.vault.add}    //input[@name="btnAdd"]
${button_create}    //input[@id='btnCreate']
${tree.click}   //div[@id='trvEntity']//a[text()='replaceText']/ancestor::tr//img
${Subtree.click}    //div[@id='trvEntity']//a[text()='replaceText']/parent::td/parent::tr/td[2]/a/img
${checkboxtree.click}    //div[@id='trvEntity']//a[contains(text(),'replaceText')]/parent::td/input
${button.system.epic}    //*[@id="VM001"]/ul/li[23]/a/div[2]
${button.External.Document.Saved.Popup}    //input[contains(@id, 'replaceText') and @autocomplete='off']
${button.system.entity.groups_selection.AddGroup}    //*[contains(@id,"replaceText")]
${button.common.btn_name.contains}    //input[contains(@value,'replaceText')]
${button.home.inventory.entity.status.projectsummary}    //a[@id="btnProjectSummary"]
${button.ccr.planimplementation.authoringgrid.table.assign}    //table[@id='grvDevelopment']//span[contains(@id,'lblDevDoc1') and contains(text(),"Under Assign")]//parent::td/following-sibling::td/center/div/input[contains(@name,'grvDevelopment') and @value='Assign']
${button.ccr.planimplementation.executiongrid.table.assign}    //table[@id='grvExecution']//following::span[contains(@id,'grvExecution') and text()="Under Assign"]//parent::td//following::input[contains(@name,'grvExecution') and @value='Assign' and @disabled='disabled']
${button.ccr.planimplementation.executiongrid.table.underassign.assign}    //table[@id='grvExecution']//span[contains(@id,'lblExeDoc') and contains(text(),"Under Assign")]//parent::td/following-sibling::td/div/center/input[contains(@name,'grvExecution') and @value='Assign']
${button.ccr.planimplementation.authoringgrid.status.attachment.docoption}    //input[contains(@id,"rdbCCRreferaceDocument") and contains(@id,"grvDevelopment")]
${button.ccr.planimplementation.authoringgrid.status.attachment.adddocumnet}    //input[contains(@id,"btnADDDocument") and contains(@id,"grvDevelopment")]
${button.risk.model.derivate.factor.add}    //input[@id="replaceText"]
${button.sytem.review.order.add}     //input[@name="vgw$btnAddReviewers"]
${button.worflow.review.order.save}    //input[@id="vgw_btnESave"]
${button.system.edit.workflow.groupuser}    //input[@id="grvReview_ctl03_txtGroupUser"]
${button.system.edit.workflow.searchgroup}    //input[@id="txtSearchGroup"]
${button.system.edit.workflow.submit}    //input[@id="btnESave"]
${button.system.create.referencefolder.name}    //input[@id="Panel_btnParent"]
${button.system.create.referencefolder.child}    //input[@id="Panel_btnChild"]
${button.system.bind.reference.submit}    //div[contains(@class,"row")]/input[@value='Submit']
${tree.click.bind.reference}    //a[text()='replaceText']/parent::td/preceding-sibling::td//img
${subtree.click.bind.reference}    //a[text()='replaceText']/parent::td/parent::tr/td[2]/a/img
${button.content.saved.trace.model.termination}    //input[@id="btnTermYes"]
${button.system.create.effectivedate.calendar}    //table[@id='txtEffectiveDate']
${button.vault.recovery.document.version}    (//span[contains(@id,'lblVersion')][text()="replaceText"]/ancestor::td/following::td/input[@value="rbtnRecovery"])[1]
${button.vault.documnet.recovery.type}    //label[contains(@for,"rblModule")][text()="replaceText"]
${button.invalid.userid.alert}    //input[@id="btnerrorok"]
${button.execution.execute.electronic_execution.edit}	   //a[@id='WebSplitter1_btnEdit']
${button.execution.execute.electronic_execution.editsubmit}	   //a[@id='WebSplitter1_btneditsubmit']
${button.execution.execute.electronic_execution.reasontoedit}	   //a[@id='WebSplitter1_tcExecution_T1T']
${button.alert.no.executable.rows.remaining}    //input[@id="btnerrok"]
${button.Failuremode.save}    //input[@id='btnFailureModeSubmit']
${button.actionplan.save}    //input[@id='btnActionPlanSave']
${button.actionplan.popup}    //input[@id='btnConfirmOk']
${button.document.dm.upload}    //input[contains(@id,"uploadControl_TextBox0_Input")]
${button.home_page.title.subtabs}    //div[@id='Tasktab']//li[@role='subtab']/a[contains(text(),'replaceText')]
${button.design.create_release_plan.resource.save}    id=DMRPWfusers_btnSaveWorkflow 
${button.design.create_release_plan.resource.save1}     id=btnSaveResGrp
${button.design.createreleaseplan.adduser}    //a[contains(@id,'replaceText')]
${button.designassign.submit}    //div[@id='trButtons']/div[1]/div/input[@id='btnSave']
${button.design.requirement.initiate}    //input[@id='btnInitiate']
${button.viewcoverage}    //input[contains(@value,'replaceText')]
${button.design.releaseplansummary.form}    (//div[@class='site-main-icon'])[2]//*[@id='btnNextSection']
${button.document.add_attachments.upload.multipe.featurerequest}    //input[@id="btnUpload"]
${button.designmanager.document.entityversion.add}    //input[@id="UltraWebTab1_TabPanel4_btnAddVersion"]
${button.uniqueid.menu_tab}    //div[@id="updpnlCreateUser"]//span[text()[normalize-space()="replaceText"]]
${button.entityversion.submit}     //input[contains(@id,'UltraWebTab1_TabPanel4_btnEntityVersionSubmit')]
${button.riskframework.businessrule.save}    //input[@name="btnBusinessSave"]
