*** Settings ***
Documentation     This links file has all link type locators of web application


*** Variables ***
# robocop: disable=section-variable-not-uppercase
${link.content_library.select}    id=lnktestFn
${link.document.auto_mapping.fix/show}    //input[@id='gvMappingTable_ctl02_btnOpenCon' and @value='replaceText']
${link.document.attachments.add}    //span[text()="Attachments"]/parent::div/following-sibling::div//a[text()="Add"]
${link.system.create.entity.set_validation_rule}    //a[contains(@id,'btnValidationCriteria')]
${link.ccr.intitiate.entity.selecteddocument.select}    //a[@id='btnSelect']
${link.report.generate.adhocreport.fields}    //span[text()='replaceText']//parent::a//span
${link.content.author.impacteddeliverables.deliverables.processcondition}    //td[11]//a[@runat='server' and not (contains(text(),'N/A'))]
${link.content.selecteddeliverabletomaintain.completeddeliverable}    //span[@id='lblCompleatReq']//following::a[contains(text(),"replaceText")]
${link.content.author.content_library.select_task.create}    id=btnADD
${link.content.author.content_library.select_task.create.select_req}    id=btnSelect
${link.content.author.content_library.select_task.create.import}    id=btnImport
${link.content.author.content_library.import.browse.upload}    id=btnImportDoc
${link.execution.execute.electronic_execution.table_file_evidence}    //a[text()='[replaceText]']
${link.create_tracematrix.traceview.trace_dependencies.tracematrix_links}    //area[@shape="RECT" and contains(@onclick,"LNK")]
${link.create_tracematrix.traceview.trace_dependencies.tracematrix.specific_link}    //area[@shape="RECT" and contains(@onclick,"replaceText")]
${link.assessment.create.template.section_name.add}    //input[@id="btnAddSectionDet"]
${link.assessment.create.template.business_rule.gxp_impact.add}    //span[text()="GxP Impact"]/parent::td/following-sibling::td//input[@value="Add"]
${link.assessment.create.template.business_rule.gxp_noimpact.add}    //span[text()="GxP No Impact"]/parent::td/following-sibling::td//input[@value="Add"]
${link.assessment.create.template.business_rule_assessment.add}    id=btnAddBusinessRuleName
${link.assessment.perform_assessment.action}    //input[@value="Action" and contains(@class,"link")]
${link.assessment.perform.assessment.assigned.validatedeliverables.update}    //div[@id='divAddDeliverablebtn']//input[@name='btnUpdateDeliverables']
${link.assessment.create.assessment.section_name}    //div[@class='ajax__tab_header']//following-sibling::span//a[text()='replaceText']
${link.system.create.form.control_creation.settings.add}    //div[@class="settings-popup"]//span[text()="Add"]
${link.design.tablink}    //div[contains(@class,"tabLink")]//a[text()="replaceText"]
${link.design.feature_request.backlog.story_point}    //font[text()="replaceText"]/ancestor::td//following-sibling::td//a[contains(@id,"hypStoryPoint")]
${link.design.create_release_plan.deliverables.add}    id=lnkReqDelADD
${link.design.sprint.status.awaiting}    //a[text()="replaceText"]/ancestor::td/following-sibling::td//a[text()="Awaiting To Start" and contains(@id,"lblStatus")]
${link.design.value.task_id}    //span[contains(text(),"replaceText")]/parent::td/preceding-sibling::td//a
${link.design.task_id}    //a[text()="replaceText"]
${link.design.testcase.task_id}    //td[3]//span[contains(text(),"replaceText")]/parent::td/preceding-sibling::td//a
${link.design.testlab.task_id}    //td[2]//span[contains(text(),"replaceText1")]/parent::td/preceding-sibling::td//a[text()="replaceText2"]
${link.design.create_testcase.reference}    //a//span[@id="lblReference"]
${link.design.release_plan.manage_task.tab}    //a[contains(@class,"Link") and text()="replaceText"]
${link.design.select_all}    //a[text()="Select all"]
${link.design.release_plan.select_plan}    //span[contains(text(),"replaceText1")]/parent::td/preceding-sibling::td//a[text()="replaceText2"]
${link.system.create.decision_tree.section.add}    id=UltraWebTab1_btnAddSection
${link.system.create.decision_tree.section.answer.add}    id=UltraWebTab1_grvSections_ctl02_btnAddAnswer
${link.system.create.decision_tree.section.answer.decision_required}    //a[text()='Add']
${link.execution.execute.electronic_execution.table.image}    //td//a[text()='replaceText']
${link.home.content_flow.execution_id}    //div[@id='ContentflowDiagram']//*[name()='svg']//*[name()='text' and contains(text(),'replaceText')]
${link.execution.execute.electronic_execution.table.cell.image}    //a[contains(text(),'replaceText')]
${link.vault.view.document.approved_doc_details.view}    //font[text()="replaceText"]/ancestor::tr//td/a
${link.content.author.external_document.check_in}    //input[@value='Check In']
${link.content.author.external_document.check_out}    //a[text()='Check Out']
${link.risk.create.riskmodel.derivative_factor.add}    //input[@id="btnAddFormula"]
${link.risk.create.riskmodel.derivative_factor.factor_name.add}    //span[contains(@id,"RowNo") and text()="replaceText"]/ancestor::td//input[@value="Add"]
${link.risk.create.riskmodel.business_rule.operator.add}    //span[contains(@id,"lblName") and text()="replaceText"]/ancestor::tr//input[contains(@id,"lnkRevAddDtl")]
${link.risk.create.riskmodel.business_rule.process_cond.add}    //span[contains(@id,"lblName") and text()="replaceText"]/ancestor::tr//td[@class="width-5"]//input[contains(@id,"lnkRevAdd")]
${link.vault.view.document.firstvalue}    (//img[contains(@src,'file')]/parent::a/parent::td/following-sibling::td/a)[1]
${link.vault.recovery.authoring.document.firstvalue}    //a[@id="GvModule_ctl02_lnkValDocCode"]
${link.design.requirement.reviewtaskid}   //table[@class='table table-bordered grid-view-hover resizeGridViewColumn JColResizer']//tr[3]/td[1]
${link.design.CA.task_id}    //table[@id='replaceText']/tbody/tr[3]/td[2]
${link.design.testlab.Exetask_id}    //a[contains(text(),"replaceText")]
${link.design.testlab.Exetask_id1}    //table[@class='table table-bordered grid-view-hover resizeGridViewColumn JColResizer']/tbody/tr[2]/td[1]//*[@id="gvAll_ctl02_lnkMyTask"]
${link.design.testlab.Exetask_id2}    //table[@class='table table-bordered grid-view-hover resizeGridViewColumn JColResizer']/tbody/tr[3]/td[1]//*[@id="gvAll_ctl03_lnkMyTask"]
${link.design.riskassessment.crticalityassessment.riskidclick}    //*[contains(text(), 'T03-VSP')]
${link.design.riskassessment.Failuremode.reqidclick}    //table[@id="gvTempColumnDetails_DXMainTable"]/tbody/tr[3]/td[1]//a[contains(text(), "FRS")]
${link.design.riskassessment.crticalityassessment.reqidclick}    //table[@id="gvTempColumnDetails_DXMainTable"]/tbody/tr[2]/td[2]//a[contains(text(), "FRS")]|//table[@id="gvTempColumnDetails_DXMainTable"]/tbody/tr[3]/td[2]//a[contains(text(), "FRS")]
${link.design.riskassessment.crticalityassessment.actionplan}    //*[contains(text(), 'CC-ID - ')]
${link.design.testlab.defecrcosure}    //table[@id='grdDefectSearch']/tbody/tr[3]/td[1]/*[@id='grdDefectSearch_ctl03_lnkDefectId']
${link.design.riskassessment.crticalityassessment.actionplanItem}    //table[@id="gvActionPlanExt"]/tbody/tr[2]/td[3]//a[contains(text(),"Update")]
${link.design.riskassessment.crticalityassessment.riskcontrol}    //*[contains(text(), 'RAID - 012')]
${link.design.riskassessment.riskcontrolnew}    //table[@id="gvTempColumnDetails_DXMainTable"]/tbody/tr[2]/td[11]//a[contains(text(),"RAID")]
${link.design.taskidin.requirementtab}    //table[@id="gvAll"]/tbody/tr[2]/td[1]//a[contains(text(),"Task")]
${link.designmanager.defectid}     //table[@id='grdDefectSearch']/tbody/tr[2]/td[1]/*[@id='replaceText']
${link.design.releasesummary.tab}    //a[@id="replaceText"]
${link.design.inventory.releaseplandetails.tab}    //div[contains(@id,"tabs")]//a[text()="replaceText"]
${link.design.releasesummary.initiate}    //a[@id="lnkInitiate"]
${link.design.releasesummary.releaseplandetails.approveddeliverable.sec}     //div[@id="divValidationDeliverables"]
${link.design.value.testcase.task_id}    //span[contains(text(),"replaceText1")]/parent::td/preceding-sibling::td[1]/span[contains(text(),"replaceText2")]/parent::td/preceding-sibling::td//a
