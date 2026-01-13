
*** Variables ***
${label.execution.Expected.Result}    //input[contains(@id,'ImageButton')]
${textbox.Tranfer.Tenure.days}    //input[@id="txtTranferTenure"]
${image.Audit.trail.expand.button}    //img[@id="aud1_lmgAudiTrial"]
${label.Audit.trail.Activivity.header}    //span[text()='Activity']
${button.Audit.Trail.Attachments}    //span[text()='Attachments ']
${textbox.Attachment.Title}    //input[@id="txtAttachments"]
${label.Audit.Trail.upload.browse.button}     //tr[@id="UploadControl_FI0"]/td[3]
${label.Attachment.title}    //span[text()='Uploaded Attachments']
${label.Attachment.title.verfication}    //span[text()='Attachment Title']/parent::th/parent::tr/following-sibling::tr/child::td[2]/span
${checkbox.Audit.Attachment.selection}    //span[text()='replaceText-1']/parent::td/following-sibling::td[8]/center/input[@type="checkbox"]
${icon.Attachment.Remove}    //a[contains(@id,'lnkProRemove')]
${textbox.attachment.termination.comments}    //textarea[@autocomplete="off"]
${button.terminate.comments.submit}    //div[contains(@class,'row modal')]/child::div/input[@autocomplete="off"]
${button.notification.Attchment.removed}    //span[text()='Attachment has been removed']/parent::div/parent::div/parent::div/parent::div/following-sibling::div/child::div/input
${button.upload.file.confirmation.on}    //span[text()='Uploaded Successfully']/ancestor::div[@id="val1_pnlConfirmMessage"]/child::div[3]/child::div/following-sibling::div/child::div/input
${button.upload.attchment.close}    //a[@id="lbClose"]
${textbox.transfer.tenure.field}    //input[@id="txtTranferTenure"]
${label.exception.content.type.add.deliverable}    //select[contains(@id,'ddlVT')]
${label.exception.content.type.Action}    //span[contains(@id,'ddlAction')]
${dropdown.exeption.add.deliverables}    //select[contains(@id,'replaceText1')]/option[text()='replaceText2']
${dropdown.exeption.select.Action}    //li[text()='replaceText']
${dropdown.exception.select.Document}    //span[contains(@id,'ddlValdocNo')]
${button.exception.deliverables.save}    //input[@name="deliverable$btnSaveEnties"]
${button.execution.create.exception}    //input[@id="btnCreateDeviation"]
${label.execution.saved.exception.grid}    //span[text()='Saved Deviation']
${label.saved.exception.value}    //span[contains(@id,'lblgvValDocCode')]
${label.saved.Deviation.exception.No}    //a[contains(text(),'replaceText')]
${label.saved.Deviation.exception.No}    //a[contains(text(),'replaceText')]
${label.Execution.suspended.exception.doc.No}    //a[contains(text(),"replaceText")]
${dropdown.decision.value}    //span[contains(@id,'select2-ddlDecision-container')]/parent::span/span/b
${dropdown.decision.value.verification}    //li[contains(text(),"replaceText")]
${dropdown.exception.template.selection}    //span[contains(@id,'select2-ddlGroupType-container')]/parent::span/span/b
${dropdown.exception.template.selection.list}    //li[contains(@id,'select2-ddlGroupType')]
${button.Edit.Screen.Submit}    //input[@id="btnUpdate"]
${Dry_Run_Document_No}    //span[@id="txtDryRunCode"]
${button.excution.summary}    //input[@id="btnSummary"]
${button.execution.Summary.print}    //a[@id='btnprint']
${label.execution.Dry_Run_Entity_number}    //span[@id='valMeta_lblEntityNotxt']
${label.complted.dry.run.report}    //a[text()='replaceText']
${textbox.execution.justication.comments}    //textarea[@name="txtnonExeReason"]
${iframe.Vault.Documents}    //iframe[@id="libsrc"]
${icon.Vault.tree.view.plus}    //a[text()='replaceText']/ancestor::tr/child::td/a[contains(@href,'TreeView')]
${label.Vault.Tab.Approved/WIP}    //a[text()='replaceText']/parent::li
${Icon.Vault.Document.selection}    //a[text()='replaceText']/parent::td | //a[contains(text(),'replaceText')]/parent::td
${iframe.Vault.documents.Approve.Doc.Deatils}    //iframe[@id="frmDetails"]
${Vault.Approved.doc.details.Summary}    //a[@id="btnSummary"] 
${Vault.Approved.doc.details.View.Deviation}    //a[@id="btnDeviation"]
${label.Vault.verification.Execution_ID}    //span[text()='replaceText']/parent::div/parent::div
${label.Electronic.Execution.Action}    //span[@id="txtAction"]
${label.Electronic.Execution.Deviation}    //input[@id="btnDeviation"]
${label.Electronic.Execution.Create.Deviation}    //input[@id="btnCreateDeviation"]
${textbox.comments.universal}    //textarea[@id="txtComments"]
${dropdown.execution.exception.select.document}    //li[contains(@id,'select2-deliverable_gvValType_ctl02_ddlValdocNo')]
${execution.re-execute.no.executable.rows.remaining}    //span[text()='No Executable Rows Remaining for Execution']




