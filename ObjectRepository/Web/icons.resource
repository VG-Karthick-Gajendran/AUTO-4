*** Settings ***
Documentation     This Icon file has all icon type locators of web application


*** Variables ***
# robocop: disable=section-variable-not-uppercase
${icon.home}    //span[contains(text(),"Home")]
${icon.top_menu}    //span[contains(text(),'replaceText')]
${icon.common.view}    //a[@id="btnView"]
${icon.common.view.details.navigation}    //div[@id="lbBottomNav"]//a[@title="replaceText"]
${icon.logout}    //span[text()="Logout"]//preceding-sibling::i
${icon.initiated.tasks.del}    //a[contains(@id,'InitRemove')]
${icon.content.section.search_icon}    //input[@id="btnSearch"]
${icon.inventory.tree_view.plus}    //a[(contains(@id,'replaceText1')) and (contains(@href,'replaceText2'))]
${icon.inventory.tree_view.plus.site}    //input[@value='replaceText']/ancestor::tr/td[1]/a
${icon.inventory.tree_view.plus.entity}    //input[starts-with(@value,'replaceText')]/ancestor::tr/td[4]/a/img
${icon.content.assign_doc.calendar}    //table[@id='txtBoxTargetDate']
${icon.create_trace_model.calendar}    //table[@id="txtTargetDt"]
${icon.change.assess.ccr_owner.section.remove}    //span[text()="replaceText"]/ancestor::div[contains(@class,"mspace")]//th//a[contains(@onclick,"Remove")]
${icon.change.assess.ccr_owner.section.content_type.doc.remove}    //span[text()="replaceText1"]/ancestor::div[contains(@class,"mspace")]//span[text()="replaceText2"]/parent::td/parent::tr//a[contains(@id,"Remove") and not(contains(@style,"none"))]
${icon.change.assess.ccr_owner.calendar}    //table[@id="WebDateChooser2"]
${icon.content.author.content_library.create.table.add_row}    //img[contains(@id,"Excel_Add")]
${icon.content.author.content_library.table.reference.search_icon}    //td/input[@fpeditor="Button"]
${icon.mytasks.document.approvedocument.impacteddocument}    //td//a[@class='icon-image viewIconSep']
${icon.content.author.content_library.create.table.delete_row}    //img[contains(@id,"Excel_Delete")]
${icon.content.author.content_library.create.table.insert_row}    //img[@id="FpTestfnExcel_Insert"]
${icon.create_tracematrix.doc_mapping.content_types}    //span[text()="replaceText1"]/ancestor::div[2]//tbody//span[text()="replaceText2"]/ancestor::tr//a/img[@alt="Expand "]
${icon.create_tracematrix.traceview.spreadview_tab.doc.expand}    (//span[contains(text(),'replaceText')]//preceding-sibling::a)[1]
${icon.assessment.assigned.validatedeliverables.contenttype.optional}    //span[text()='replaceText']//parent::div//span[contains(@id,'gvDevelopment')]//span[@class='fa fa-info-circle blue-info']
${icon.assessment.assigned.validatedeliverables.contenttype.mandatory}    //span[text()='replaceText']//parent::div//span[contains(@id,'gvDevelopment')]//span[@class='fa fa-info-circle red-info']
${icon.system.create.form.add_controls.control_creation.field.settings}    //div[@id="td_replaceText"]//a//i[@data-original-title="Settings"]
${icon.design.create_release_plan.estimated_start_date.calendar}    //table[@id="txtEstimatedStartDate"]
${icon.design.create_release_plan.estimated_target_date.calendar}    //table[@id="txtEstimatedEndDate"]
${icon.design.release_plan.manage_task}    //a[text()="replaceText"]/ancestor::td//following-sibling::td//a[contains(@id,"lnkReleaseView")]/img
${icon.design.screen.close}    //span[contains(text(),"replaceText")]/following-sibling::button//img[contains(@class,"close-icon")]
${icon.design.redirection_arrow}    //a//input[contains(@class,"backArrow")]
${icon.design.release_plan.manage_task.create_actual_task.calendar}    //table[@id="txtTaskStartDate"]
${icon.content.author.document.comments.delete}    //div[@class="edit-ct"]//div[contains(@class,"btn-delete")]
${icon.vault.view.document.approved.search.parametric_section.search}    id=btnPSearch
${icon.design.feature_request.backlog.search_icon}    //input[@id="txtSearch"]//following-sibling::input[@id="btnSearch"]
${icon.bind.document.fromvault.tree_view.plus}    //a[contains(@href,'replaceText1')]/img[contains(@alt,"Expand replaceText2")]|//a[contains(@href,'replaceText1')]/img[contains(@alt,"replaceText2")]
${icon.system.retire.document.remove}    //a[@id="gvRetireDocuments_ctl01_lnkRemove"]
${icon.calendar.project.assign.summary}    //table[@id='WebDateChooser1']
${icon.system.bind.reference.category.expand}    //a[text()="replaceText"]/parent::td/preceding-sibling::td/a
${icon.audit.trail.eye.view}    //a[@class="icon-image viewIconSep"]
${icon.maintain.deliverable.tree}    //a[(contains(@id,'replaceText1')) and (text()='replaceText2')]/parent::td/preceding-sibling::td/a
${icon.maintain.deliverable.tree.entity}     //a[(contains(@id,'replaceText1')) and (contains(text(),'replaceText2'))]/parent::td/preceding-sibling::td/a
${icon.content.terminate.saved.deliverable}    //a[contains(@id,'lnkSaveRemove')]
${icon.admin.offline.login.password.settings}    //img[@id="imgOffLinePasswordSetting"]    
${icon.risk.create.riskmodel.savegrid.remove}    //a[@id="gvRiskModelSave_ctl01_lnkInitRemove"]
${icon.inventory.tree_view.plus.entity.DM}    //input[@value="replaceText"]