*** Settings ***
Documentation     This radiobutton file has all radiobutton type locators of web application


*** Variables ***
# robocop: disable=section-variable-not-uppercase
${radiobutton.initiate_document.authoring_for}    //label[text()='replaceText']
${radiobutton.initiate_document.task_type}    //label[text()='replaceText']
${radiobutton.content.assign.authoring.assignment}    //label[text()='replaceText']
${radiobutton.common.value}    //input[contains(@value,'replaceText')]
${radiobutton.system.create.entity_type.version}    //span[contains(@id,'VerReq')]/parent::span/span/b
${radiobutton.project.create.deliverables.phase_name}    //input[@name='rbtnSettingsPhaseName']//ancestor::td//label[text()='replaceText']
${radiobutton.project.create.deliverables.phase_name_required}    id=lblPhaseName
${radiobutton.project.create.define.form_field.rb1}    //input[contains(@value,'13821')]
${radiobutton.system.create.form.control_creation.settings.translation_req}    //div[@id="pnlPopup"]//label[@for="replaceText"]
${radiobutton.design.requirements.canvas.reference.id}    //span[text()="replaceText"]/ancestor::td/preceding-sibling::td//input[@type="radio"]
${radiobutton.system.create.decision_tree.section.action.decision_required}    //input[contains(@value,'replaceText')]/..//label
${radiobutton.risk.riskmodel.additional_factors.field_type}    //label[contains(@for,"rbtnreplaceText")]
${radiobutton.content.authoring.massupload.assignment}    //label[contains(@for,'replaceText')]
${radiobutton.content.authoring.massupload.approval}    //label[contains(@for,'replaceText')]
${radiobutton.common.value.label}    //input[contains(@value,'replaceText')]/following-sibling::label
${radiobutton.ccr.planimplementation.deliverablethroughproject.no}    //label[@for="replaceText"]
${radiobutton.ccr.planimplementation.deliverablethroughproject.save}    //input[@id="btnAssignProject"]
${radiobutton.system.settings.value}    //span[text()='replaceText1']/parent::div/parent::div/following-sibling::div/ol/li/input[@value="replaceText2"]

