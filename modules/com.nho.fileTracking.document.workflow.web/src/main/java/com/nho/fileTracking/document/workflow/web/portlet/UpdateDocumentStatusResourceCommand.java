package com.nho.fileTracking.document.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.service.DLFileEntryLocalService;
import com.liferay.document.library.kernel.service.DLFileVersionLocalService;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.UserLocalService;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;
import com.liferay.portal.kernel.workflow.WorkflowConstants;
import com.liferay.portal.kernel.workflow.WorkflowTaskManagerUtil;
import com.nho.fileTracking.document.workflow.web.constants.ComNhoFileTrackingDocumentWorkflowWebPortletKeys;

import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTWORKFLOWWEB,
                "mvc.command.name=update/document/status"
        },
        service = MVCResourceCommand.class
)
public class UpdateDocumentStatusResourceCommand implements MVCResourceCommand {

    private static Log _log = LogFactoryUtil.getLog(UpdateDocumentStatusResourceCommand.class.getName());

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
        long fileEntryId = ParamUtil.getLong(resourceRequest, "fileEntryId");
        long taskId = ParamUtil.getLong(resourceRequest, "taskId");
        long assignUserId = ParamUtil.getLong(resourceRequest, "assignUserId");
        String action = ParamUtil.getString(resourceRequest, "action");
        String comment = ParamUtil.getString(resourceRequest, "comment");

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();

//        String documentTitle = "";
//        String documentStatus = "";
//        String uploadedByUserName = "";
//        String uploaderEmail = "";

        try {
            DLFileEntry fileEntry = _dlFileEntryLocalService.getDLFileEntry(fileEntryId);

            if (fileEntry == null) {
                responseJSON.put("status", "error");
                responseJSON.put("message", "FileEntry not found!");
                resourceResponse.getWriter().write(responseJSON.toString());
                return false;
            }

//            documentTitle = fileEntry.getTitle();
//            uploadedByUserName = fileEntry.getUserName();

            // Latest File Version
            DLFileVersion latestFileVersion = _dlFileVersionLocalService.getLatestFileVersion(fileEntryId, false);
            long fileVersionId = latestFileVersion.getFileVersionId();

            // Uploader info
            long uploaderUserId = fileEntry.getUserId();
//            User uploaderUser = _userLocalService.getUser(uploaderUserId);
//            uploaderEmail = uploaderUser.getEmailAddress();

            // ServiceContext
            ServiceContext serviceContext = new ServiceContext();
            serviceContext.setCompanyId(fileEntry.getCompanyId());
            serviceContext.setScopeGroupId(fileEntry.getGroupId());
            serviceContext.setUserId(themeDisplay.getUserId());
            if(("approve".equalsIgnoreCase(action))||("reject".equalsIgnoreCase(action))){
            // Determine status
            int status;
            if ("approve".equalsIgnoreCase(action)) {
                status = WorkflowConstants.STATUS_APPROVED;
//                documentStatus = "Approved";
            } else if ("reject".equalsIgnoreCase(action)) {
                status = WorkflowConstants.STATUS_DENIED;
//                documentStatus = "Rejected";
            } else {
                throw new IllegalArgumentException("Invalid action: " + action);
            }

           
            // Workflow context
            Map<String, Serializable> workflowContext = new HashMap<>();
            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_NAME, DLFileEntry.class.getName());
            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK, String.valueOf(fileVersionId));
            workflowContext.put(WorkflowConstants.CONTEXT_USER_ID, uploaderUserId);

            // Update document status
            _dlFileEntryLocalService.updateStatus(themeDisplay.getUserId(), fileVersionId, status, serviceContext, workflowContext);

            }
            //  Complete / Return Workflow Task
            if (taskId > 0) {
                if ("approve".equalsIgnoreCase(action)) {
                    // Complete workflow task
                    WorkflowTaskManagerUtil.completeWorkflowTask(
                            themeDisplay.getCompanyId(),
                            themeDisplay.getUserId(),
                            taskId,
                            "final-approve",
                            "Approved by " + themeDisplay.getUser().getFullName(),
                            new HashMap<>()
                    );
                } else if ("reject".equalsIgnoreCase(action)) {
                    //  Reject: task assigned back to uploader (creator)
                    WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
                            themeDisplay.getCompanyId(),
                            themeDisplay.getUserId(),   
                            taskId,
                            uploaderUserId,   
                            "Assigned after reject"+" "+comment,
                            null,
                            new HashMap<>()
                    );
                }else if ("assign".equalsIgnoreCase(action)) {
                    //  Assign task to user sent from frontend
                    if (assignUserId > 0) {
                        WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
                                themeDisplay.getCompanyId(),
                                themeDisplay.getUserId(),
                                taskId,
                                assignUserId,
                                comment,
                                null,
                                new HashMap<>()
                        );
                    }
            }
           }

            responseJSON.put("status", "success");
            responseJSON.put("message", "Document " + action + "d successfully!");


            resourceResponse.getWriter().write(responseJSON.toString());

        } catch (Exception e) {
            _log.error("Error updating document status", e);
            try {
                responseJSON.put("status", "error");
                responseJSON.put("message", e.getMessage());
                resourceResponse.getWriter().write(responseJSON.toString());
            } catch (Exception ex) {
                throw new PortletException(ex);
            }
        }

        return false;
    }
    
    @Reference
    private DLFileEntryLocalService _dlFileEntryLocalService;
    
    @Reference
    private DLFileVersionLocalService _dlFileVersionLocalService;
    
    @Reference
    private UserLocalService _userLocalService;


}
