package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLFileEntryLocalService;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileVersionLocalService;
import com.liferay.document.library.kernel.service.DLFileVersionLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.dao.orm.QueryUtil;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.UserLocalService;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.liferay.portal.kernel.workflow.WorkflowConstants;
import com.liferay.portal.kernel.workflow.WorkflowTask;
import com.liferay.portal.kernel.workflow.WorkflowTaskManagerUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.Serializable;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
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
        long folderId = ParamUtil.getLong(resourceRequest, "folderId");
        long taskId = ParamUtil.getLong(resourceRequest, "taskId");
        long assignUserId = ParamUtil.getLong(resourceRequest, "assignUserId");
        String action = ParamUtil.getString(resourceRequest, "action");
        String comment = ParamUtil.getString(resourceRequest, "comment");
        long uploaderUserId =0;

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();

//        String documentTitle = "";
//        String documentStatus = "";
//        String uploadedByUserName = "";
//        String uploaderEmail = "";

        try {
//        	  if(("approve".equalsIgnoreCase(action))||("reject".equalsIgnoreCase(action))){
//            DLFileEntry fileEntry = _dlFileEntryLocalService.getDLFileEntry(fileEntryId);
//
//            if (fileEntry == null) {
//                responseJSON.put("status", "error");
//                responseJSON.put("message", "FileEntry not found!");
//                resourceResponse.getWriter().write(responseJSON.toString());
//                return false;
//            }
//
////            documentTitle = fileEntry.getTitle();
////            uploadedByUserName = fileEntry.getUserName();
//
//            // Latest File Version
//            DLFileVersion latestFileVersion = _dlFileVersionLocalService.getLatestFileVersion(fileEntryId, false);
//            long fileVersionId = latestFileVersion.getFileVersionId();
//
//            // Uploader info
//             uploaderUserId = fileEntry.getUserId();
////            User uploaderUser = _userLocalService.getUser(uploaderUserId);
////            uploaderEmail = uploaderUser.getEmailAddress();
//
//            // ServiceContext
//            ServiceContext serviceContext = new ServiceContext();
//            serviceContext.setCompanyId(fileEntry.getCompanyId());
//            serviceContext.setScopeGroupId(fileEntry.getGroupId());
//            serviceContext.setUserId(themeDisplay.getUserId());
//            if(("approve".equalsIgnoreCase(action))||("reject".equalsIgnoreCase(action))){
//            // Determine status
//            int status;
//            if ("approve".equalsIgnoreCase(action)) {
//                status = WorkflowConstants.STATUS_APPROVED;
////                documentStatus = "Approved";
//            } else if ("reject".equalsIgnoreCase(action)) {
//                status = WorkflowConstants.STATUS_DENIED;
////                documentStatus = "Rejected";
//            } else {
//                throw new IllegalArgumentException("Invalid action: " + action);
//            }
//
//           
//            // Workflow context
//            Map<String, Serializable> workflowContext = new HashMap<>();
//            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_NAME, DLFileEntry.class.getName());
//            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK, String.valueOf(fileVersionId));
//            workflowContext.put(WorkflowConstants.CONTEXT_USER_ID, uploaderUserId);
//
//            // Update document status
//            _dlFileEntryLocalService.updateStatus(themeDisplay.getUserId(), fileVersionId, status, serviceContext, workflowContext);
//
//            }
//        }
            //  Complete / Return Workflow Task
                if ("approve".equalsIgnoreCase(action)) {
                    // Complete workflow task
//                    WorkflowTaskManagerUtil.completeWorkflowTask(
//                            themeDisplay.getCompanyId(),
//                            themeDisplay.getUserId(),
//                            taskId,
//                            "final-approve",
//                            "Approved by " + themeDisplay.getUser().getFullName(),
//                            new HashMap<>()
//                    );
                	approveFolderTasks(themeDisplay, folderId,"");
                } else if ("reject".equalsIgnoreCase(action)) {
                    //  Reject: task assigned back to uploader (creator)
//                    WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
//                            themeDisplay.getCompanyId(),
//                            themeDisplay.getUserId(),   
//                            taskId,
//                            uploaderUserId,   
//                            "Assigned after reject"+" "+comment,
//                            null,
//                            new HashMap<>()
//                    );
                	rejectFolderTasks(themeDisplay,folderId,comment);
                }else if ("assign".equalsIgnoreCase(action)) {
                    //  Assign task to user sent from frontend
                    if (assignUserId > 0) {
//                        WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
//                                themeDisplay.getCompanyId(),
//                                themeDisplay.getUserId(),
//                                taskId,
//                                assignUserId,
//                                comment,
//                                null,
//                                new HashMap<>()
//                        );
                    	reassignFolderTasks(themeDisplay, folderId, assignUserId, comment);
                    }
            }else if ("return".equalsIgnoreCase(action)) {
                //  Return: task assigned back to uploader (creator)
            	returnTask(themeDisplay, taskId, fileEntryId, comment);
            }
            DLFileEntry fileEntry=null;
           try {
            fileEntry = DLFileEntryLocalServiceUtil.getDLFileEntry(fileEntryId);
           }catch(Exception e) {}

            responseJSON.put("status", "success");
            if(Validator.isNotNull(fileEntry)) {
            responseJSON.put("creatorId", fileEntry.getUserId());
            }else {
            responseJSON.put("creatorId", "");
            }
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
    
   
    public void reassignFolderTasks(ThemeDisplay themeDisplay, long folderId, long assignUserId, String comment) {
        DLFolder folder = null;

        try {
            folder = DLFolderLocalServiceUtil.getDLFolder(folderId);
        } catch (PortalException e) {
            e.printStackTrace();
        }

        User assignee = null;
        try {
            assignee = UserLocalServiceUtil.getUser(assignUserId);
        } catch (PortalException e) {
            e.printStackTrace();
        }

        // 🔹 Update folder-level custom fields
        try {
            ExpandoBridge expandoBridge = folder.getExpandoBridge();
            expandoBridge.setAttribute("assignedUserId", String.valueOf(assignUserId));
            expandoBridge.setAttribute("assignedUserName", assignee.getFullName());
            expandoBridge.setAttribute("status", "Pending");

            DLFolderLocalServiceUtil.updateDLFolder(folder);
        } catch (Exception e) {
            e.printStackTrace();
        }

        try {
            // 🔹 Fetch all files inside the folder
            List<DLFileEntry> filesInFolder = DLFileEntryLocalServiceUtil.getFileEntries(
                themeDisplay.getScopeGroupId(),
                folderId,
                QueryUtil.ALL_POS,
                QueryUtil.ALL_POS,
                null
            );

            if (filesInFolder.isEmpty()) {
                _log.info("No files found in folderId: " + folderId);
                return;
            }

            // 🔹 Fetch all pending workflow tasks across the company
            List<WorkflowTask> allPendingWorkflowTasks = WorkflowTaskManagerUtil.getWorkflowTasks(
                themeDisplay.getCompanyId(),
                false, // not completed
                QueryUtil.ALL_POS,
                QueryUtil.ALL_POS,
                null
            );

            // 🔹 Loop through files
            for (DLFileEntry fileEntry : filesInFolder) {

                // ✅ Get *all versions* of this file
                List<DLFileVersion> allVersions = DLFileVersionLocalServiceUtil.getFileVersions(
                    fileEntry.getFileEntryId(),
                    WorkflowConstants.STATUS_ANY
                );

                for (DLFileVersion version : allVersions) {
                    long classPK = version.getFileVersionId();

                    // 🔹 Filter tasks related to this version
                    List<WorkflowTask> fileTasks = allPendingWorkflowTasks.stream()
                        .filter(task -> {
                            Map<String, Serializable> ctx = task.getOptionalAttributes();
                            Object pkObj = ctx.get(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK);
                            if (pkObj == null) return false;
                            long pk = 0;
                            if (pkObj instanceof Long) pk = (Long) pkObj;
                            else if (pkObj instanceof String) pk = Long.parseLong(pkObj.toString());
                            return pk == classPK;
                        })
                        .collect(Collectors.toList());

                    // 🔹 Assign tasks for each version
                    for (WorkflowTask task : fileTasks) {
                        try {
                            WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
                                themeDisplay.getCompanyId(),
                                themeDisplay.getUserId(),
                                task.getWorkflowTaskId(),
                                assignUserId,
                                comment,
                                null,
                                new HashMap<>()
                            );

                            _log.info("✅ Assigned taskId " + task.getWorkflowTaskId() +
                                    " of fileVersionId " + version.getFileVersionId() +
                                    " (fileEntryId: " + fileEntry.getFileEntryId() + ") to userId " + assignUserId);

                        } catch (Exception e) {
                            _log.error("❌ Failed to assign taskId " + task.getWorkflowTaskId() +
                                    " for fileVersionId " + version.getFileVersionId(), e);
                        }
                    }
                }
            }

        } catch (Exception e) {
            _log.error("Error reassigning tasks for folderId: " + folderId, e);
        }
    }

    
    public void approveFolderTasks(ThemeDisplay themeDisplay, long folderId, String comment) {

        DLFolder folder = null;
        try {
            folder = DLFolderLocalServiceUtil.getDLFolder(folderId);
        } catch (PortalException e) {
            e.printStackTrace();
        }

        try {
            ExpandoBridge expandoBridge = folder.getExpandoBridge();
            expandoBridge.setAttribute("assignedUserId", String.valueOf(folder.getUserId()));
            expandoBridge.setAttribute("assignedUserName", folder.getUserName());
            expandoBridge.setAttribute("status", "Approved");
            DLFolderLocalServiceUtil.updateDLFolder(folder);
        } catch (Exception e) {
            e.printStackTrace();
        }

        try {
            // 1️⃣ Get all files in the folder
            List<DLFileEntry> filesInFolder = DLFileEntryLocalServiceUtil.getFileEntries(
                    themeDisplay.getScopeGroupId(),
                    folderId,
                    QueryUtil.ALL_POS,
                    QueryUtil.ALL_POS,
                    null
            );

            if (filesInFolder.isEmpty()) {
                _log.info("No documents found in folderId: " + folderId);
                return;
            }

            // 2️⃣ Fetch all pending workflow tasks in company
            List<WorkflowTask> allPendingWorkflowTasks = WorkflowTaskManagerUtil.getWorkflowTasks(
                    themeDisplay.getCompanyId(),
                    false, // not completed
                    QueryUtil.ALL_POS,
                    QueryUtil.ALL_POS,
                    null
            );

            // 3️⃣ Loop through each file
            for (DLFileEntry fileEntry : filesInFolder) {

                // 🔁 Fetch all versions of this file entry
                List<DLFileVersion> allVersions =
                        DLFileVersionLocalServiceUtil.getFileVersions(fileEntry.getFileEntryId(), WorkflowConstants.STATUS_ANY);

                for (DLFileVersion fileVersion : allVersions) {

                    long fileVersionId = fileVersion.getFileVersionId();

                    // Filter tasks belonging to this file version
                    List<WorkflowTask> fileTasks = allPendingWorkflowTasks.stream()
                            .filter(task -> {
                                Map<String, Serializable> ctx = task.getOptionalAttributes();
                                Object pkObj = ctx.get(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK);
                                long pk = 0;
                                if (pkObj instanceof Long) pk = (Long) pkObj;
                                else if (pkObj instanceof String) pk = Long.parseLong(pkObj.toString());
                                return pk == fileVersionId;
                            })
                            .collect(Collectors.toList());

                    // 4️⃣ Complete each workflow task
                    for (WorkflowTask task : fileTasks) {
                        try {
                            WorkflowTaskManagerUtil.completeWorkflowTask(
                                    themeDisplay.getCompanyId(),
                                    themeDisplay.getUserId(),
                                    task.getWorkflowTaskId(),
                                    "final-approve",
                                    (comment != null && !comment.isEmpty())
                                            ? comment
                                            : ("Approved by " + themeDisplay.getUser().getFullName()),
                                    new HashMap<>()
                            );
                        } catch (Exception e) {
                            _log.error("Failed to complete workflow task for versionId: " + fileVersionId, e);
                        }
                    }

                    // 5️⃣ Update status to Approved
                    try {
                        int status = WorkflowConstants.STATUS_APPROVED;

                        ServiceContext serviceContext = new ServiceContext();
                        serviceContext.setCompanyId(themeDisplay.getCompanyId());
                        serviceContext.setScopeGroupId(themeDisplay.getScopeGroupId());
                        serviceContext.setUserId(themeDisplay.getUserId());

                        Map<String, Serializable> workflowContext = new HashMap<>();
                        workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_NAME, DLFileEntry.class.getName());
                        workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK, String.valueOf(fileVersionId));
                        workflowContext.put(WorkflowConstants.CONTEXT_USER_ID, fileEntry.getUserId());

                        DLFileEntryLocalServiceUtil.updateStatus(
                                themeDisplay.getUserId(),
                                fileVersionId,
                                status,
                                serviceContext,
                                workflowContext
                        );

                        _log.info("✅ Approved version " + fileVersion.getVersion() +
                                  " of document: " + fileEntry.getTitle());

                    } catch (Exception e) {
                        _log.error("Failed to approve version " + fileVersion.getVersion() +
                                   " for fileId " + fileEntry.getFileEntryId(), e);
                    }
                }
            }

        } catch (Exception e) {
            _log.error("Error approving tasks for folderId: " + folderId, e);
        }
    }


    public void rejectFolderTasks(ThemeDisplay themeDisplay, long folderId, String comment) {

        try {
            // Step 1: Fetch the folder
            DLFolder folder = DLFolderLocalServiceUtil.getDLFolder(folderId);

            // Step 2: Update Expando attributes for folder
            ExpandoBridge expandoBridge = folder.getExpandoBridge();
            expandoBridge.setAttribute("assignedUserId", String.valueOf(folder.getUserId()));
            expandoBridge.setAttribute("assignedUserName", folder.getUserName());
            expandoBridge.setAttribute("status", "Rejected");
            DLFolderLocalServiceUtil.updateDLFolder(folder);

            // Step 3: Fetch all documents under the folder
            List<DLFileEntry> filesInFolder = DLFileEntryLocalServiceUtil.getFileEntries(
                    themeDisplay.getScopeGroupId(),
                    folderId,
                    QueryUtil.ALL_POS,
                    QueryUtil.ALL_POS,
                    null
            );

            if (filesInFolder.isEmpty()) {
                _log.info("No documents found in folderId: " + folderId);
                return;
            }

            // Step 4: Fetch all pending workflow tasks in the company
            List<WorkflowTask> allPendingWorkflowTasks = WorkflowTaskManagerUtil.getWorkflowTasks(
                    themeDisplay.getCompanyId(),
                    false, // not completed
                    QueryUtil.ALL_POS,
                    QueryUtil.ALL_POS,
                    null
            );

            long folderCreatorUserId = folder.getUserId(); // folder ka creator

            // Step 5: Loop through each document
            for (DLFileEntry fileEntry : filesInFolder) {
                try {
                    // 🔁 Get **all versions** of the file (added loop here)
                    List<DLFileVersion> allVersions = DLFileVersionLocalServiceUtil.getFileVersions(
                            fileEntry.getFileEntryId(), WorkflowConstants.STATUS_ANY);

                    for (DLFileVersion fileVersion : allVersions) {
                        long fileVersionId = fileVersion.getFileVersionId();

                        // Step 6: Find all workflow tasks linked to this file version
                        List<WorkflowTask> fileTasks = allPendingWorkflowTasks.stream()
                                .filter(task -> {
                                    try {
                                        Map<String, Serializable> ctx = task.getOptionalAttributes();
                                        Object pkObj = ctx.get(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK);
                                        if (pkObj == null) return false;
                                        long pk = (pkObj instanceof Long)
                                                ? (Long) pkObj
                                                : Long.parseLong(pkObj.toString());
                                        return pk == fileVersionId;
                                    } catch (Exception e) {
                                        return false;
                                    }
                                })
                                .collect(Collectors.toList());

                        // Step 7: Assign & Reject each pending workflow task
                        for (WorkflowTask task : fileTasks) {
                            // Assign task to folder creator
                            WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
                                    themeDisplay.getCompanyId(),
                                    themeDisplay.getUserId(),
                                    task.getWorkflowTaskId(),
                                    folderCreatorUserId, // assign to folder creator
                                    comment,
                                    null,
                                    new HashMap<>()
                            );
                        }

                        // Step 8: Update file status to DENIED
                        ServiceContext serviceContext = new ServiceContext();
                        serviceContext.setCompanyId(themeDisplay.getCompanyId());
                        serviceContext.setScopeGroupId(themeDisplay.getScopeGroupId());
                        serviceContext.setUserId(themeDisplay.getUserId());

                        Map<String, Serializable> workflowContext = new HashMap<>();
                        workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_NAME, DLFileEntry.class.getName());
                        workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK, String.valueOf(fileVersionId));
                        workflowContext.put(WorkflowConstants.CONTEXT_USER_ID, folderCreatorUserId);

                        DLFileEntryLocalServiceUtil.updateStatus(
                                themeDisplay.getUserId(),
                                fileVersionId,
                                WorkflowConstants.STATUS_DENIED,
                                serviceContext,
                                workflowContext
                        );

                        _log.info("Rejected document: " + fileEntry.getTitle() +
                                " | Version: " + fileVersion.getVersion() +
                                " (Assigned to folder creator: " + folder.getUserName() + ")");
                    }

                } catch (Exception e) {
                    _log.error(" Error rejecting document: " + fileEntry.getTitle(), e);
                }
            }

        } catch (Exception e) {
            _log.error("Error rejecting folder tasks for folderId: " + folderId, e);
        }
    }


    public void returnTask(ThemeDisplay themeDisplay, long taskId, long fileEntryId, String comment) {
        try {
        	
        	 DLFileEntry fileEntry=null;
             try {
              fileEntry = DLFileEntryLocalServiceUtil.getDLFileEntry(fileEntryId);
             }catch(Exception e) {}
        	
            // Get latest file version
             DLFileVersion latestFileVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(
                     fileEntry.getUserId(), fileEntry.getFileEntryId());

            // Get the user who created the latest version (uploader of latest version)
            long latestUploaderUserId = latestFileVersion.getUserId();
            long folderId=latestFileVersion.getFolderId();
            
            DLFolder folder=null;
            try {
  				 folder = DLFolderLocalServiceUtil.getDLFolder(folderId);
  			} catch (PortalException e) {
  				e.printStackTrace();
  			}
            try {
                ExpandoBridge expandoBridge = folder.getExpandoBridge();
                expandoBridge.setAttribute("assignedUserId", String.valueOf(latestUploaderUserId));
                expandoBridge.setAttribute("assignedUserName", latestFileVersion.getUserName());
                expandoBridge.setAttribute("status", "Return For Correction");

                DLFolderLocalServiceUtil.updateDLFolder(folder);
                }catch(Exception e) {
                	e.printStackTrace();
                }

            // Assign the workflow task back to that uploader
            try {
                WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
                    themeDisplay.getCompanyId(),
                    themeDisplay.getUserId(),        // current user (performing return)
                    taskId,
                    latestUploaderUserId,            // assigned to uploader of latest version
                    "Returned for correction: " + comment,
                    null,
                    new HashMap<>()
                );
            } catch (Exception e) {
                e.printStackTrace();
            }

            // Reject the latest file version in workflow
            int status = WorkflowConstants.STATUS_DENIED;

            ServiceContext serviceContext = new ServiceContext();
            serviceContext.setCompanyId(themeDisplay.getCompanyId());
            serviceContext.setScopeGroupId(themeDisplay.getScopeGroupId());
            serviceContext.setUserId(themeDisplay.getUserId());

            Map<String, Serializable> workflowContext = new HashMap<>();
            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_NAME, DLFileEntry.class.getName());
            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK, String.valueOf(latestFileVersion.getFileVersionId()));
            workflowContext.put(WorkflowConstants.CONTEXT_USER_ID, latestUploaderUserId);

            // Update the status of latest version
            DLFileEntryLocalServiceUtil.updateStatus(
                    themeDisplay.getUserId(),
                    latestFileVersion.getFileVersionId(),
                    status,
                    serviceContext,
                    workflowContext
            );
            System.out.println("Task returned for correction to userId: " + latestUploaderUserId + " for fileVersionId: " + latestFileVersion.getFileVersionId());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }



    
    @Reference
    private DLFileEntryLocalService _dlFileEntryLocalService;
    
    @Reference
    private DLFileVersionLocalService _dlFileVersionLocalService;
    
    @Reference
    private UserLocalService _userLocalService;


}
