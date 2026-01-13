*** Variables ***

${content.validation.plan.template.number}    //span[@id="txtTemplateNo"]
${iframe.template.decription}    //iframe[@id="txtBoxDesc_DesignIFrame"]
${content.validation.plan.template.Decription}    //body[contains(@class,'dxheDesignViewArea')]
${content.validation.plan.template.section.selection}    //a[text()='replaceText']/preceding-sibling::input
${content.validation.plan.template.Checkbox.routing}    //input[@id="chkConfirm"]
${Assesment.validation.plan.ID}    //span[@id="lblValPlanCode"]
${Assesment.validation.Summary.ID}    //span[@id="lblValSummaryCode"]
${Assesment.validation.plan.Cat/Sub.selection.tree}    //a[text()='replaceText']/parent::td/preceding-sibling::td/a
${Assesment.validation.plan.Entity.selection.tree}    //a[contains(text(),'replaceText')]/parent::td/input
${Assesment.validation.plan.Entity.save}    //input[@name="btnEntitySave"]
${Assesment.validation.plan.save}    //input[@name="btnSave"]
${Assesment.Validation.Plan.view.icon}    //a[@id="grvSelectEntity_ctl02_lnk"]
${Accept.Review.Validation.Plan.header}    //span[@id="lblCreateValidationPlan"]
${Accept.Review.Validation.plan}    //input[@name="btnAccept"]
${Validation.plan.Review.completed}    //input[@id="chkReviewed"]
${Validation.plan.Confirm.ready_for_routing.disabled}    //input[@disabled="disabled"]/parent::span/parent::div
${button.Assesment.template.Validation.Standard.Tab.selection}    //a[contains(text(),'VSR')]
${button.Assesment.template.validation.standard.multiselect}    //input[@class="select2-search__field"]
${button.Assesment.template.Risk.Assesment.Tab.selection}    //a[contains(text(),'RA_decision tree')]
${dropdown.assessment.create.template.business_rule_assessment.select_ra_assessment.without.DT}    //option[text()="RA_decision tree" and @selected]/ancestor::tr[1]//td//select[contains(@id,"ddlResult")]
${label.system.entity.newgroups_selection.with.forward.icon}       //input[contains(@name,'replaceText')]
${link.assesment.assesment.complete.button}    //input[@value="Complete Action" and contains(@class,"link")]
${label.assesment.gxp_impact}    //label[text()='GxP Impact']
${label.assessment.perform_assessment.section_tab}    //a[text()="GxP_without DT" and @disabled]
${dropdown.Assesment.Risk.Severity}    select2-grdSections_ctl02_gvRiskDtNo_ctl04
${dropdown.Assesment.Risk.Severity1}     //span[contains(@id,'replaceText')]/parent::span/span/b
${dropdown.Assesment.Risk.Probabiltity}    select2-grdSections_ctl02_gvRiskDtNo_ctl04
${dropdown.Assesment.Risk.Detectablity}    select2-grdSections_ctl02_gvRiskDtNo_ctl04
${Checkbox.Assesment.validation.standard.selection}    //span[text()='Validation Standard']/parent::div/following-sibling::div/div/table/tbody/tr/td/input
${button.system.entity.groups_selection.AddGroup}    //input[@id="btnAddGroup"]
${textbox.Project.Duration.Days}    //input[contains(@id,'txtDuration')]    
${Dropdown.Project.Activity.Selection}    //span[contains(@id,'drActivity-container')]/parent::span/span/b
${Dropdown.Project.Document.Selection.click}   //span[contains(@id,'ddlValdocNo')]/parent::span[@aria-disabled="false"]/span/b
${Dropdown.Project.Document.Selection}   //li[contains(@id,'ddlValdocNo')]
${Content.Project.grid.Expand}    //img[@id="imgProject"]
${Label.Content.Project.grid.selection}    //a[@id="grdviewDTAP_ctl02_lnkDTAPTaskId"]
${icon.Assesmnet.Section.Expand}    //img[@id="grdSections_ctl02_imgTitlePanel"]
${label.project.calendar.apply}    //input[@id="btnUpdateDate"]
${label.external.document.verify.mapping}    //a[@id="btnAutoMapping"]
${Checkbox.confirm.ready.for.routing}    //input[@id="chkconfirm"]
${Tree.view.validation.summary}    //a[@id="trvEntityn0"]
${button.Assesment.Activate}    //input[@id="btnActivate"]
${Textbox_Assesment.Validation_Standard}    //input[@class="select2-search__field"]
${Textbox_Assesment_Validation_Standard_Selection}    (//li[contains(@id,'ddlValidationStandard')])[1]
${Checkbox.Assesment.Validation.Plan.Confirm.Ready.For_Routing}    //input[@disabled="disabled"]/parent::div/input[@id="chkReviewed"]
${button.Assesment.Yes.Approve.Validation.Plan}    //input[@disabled="disabled"]/ancestor::ol/li/child::span/span/input/following-sibling::label[text()='Yes']
${label.content.manger.Upload.Document.Authored.Externally.Tab}    //a//span[contains(text(),"Upload Document Authored Externally")]
${label.content.manger.document.mapping.alert.tab}    //div[@id="pnlExtUserAlert"]
${label.content.manger.document.mapping.alert.text}    //span[@id="lblExntUserAlert"]
${button.Assesment.template.Risk.Assesment.Tab.selection}