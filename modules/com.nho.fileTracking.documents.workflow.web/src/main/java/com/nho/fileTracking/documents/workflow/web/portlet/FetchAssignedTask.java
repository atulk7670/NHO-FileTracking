package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLAppLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileVersionLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.document.library.util.DLURLHelperUtil;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.dao.orm.DynamicQuery;
import com.liferay.portal.kernel.dao.orm.QueryUtil;
import com.liferay.portal.kernel.dao.orm.RestrictionsFactoryUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.model.FileEntry;
import com.liferay.portal.kernel.repository.model.FileVersion;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.liferay.portal.kernel.workflow.WorkflowConstants;
import com.liferay.portal.kernel.workflow.WorkflowTask;
import com.liferay.portal.kernel.workflow.WorkflowTaskManagerUtil;
import com.liferay.portal.workflow.kaleo.model.KaleoInstance;
import com.liferay.portal.workflow.kaleo.model.KaleoLog;
import com.liferay.portal.workflow.kaleo.model.KaleoTaskAssignmentInstance;
import com.liferay.portal.workflow.kaleo.model.KaleoTaskInstanceToken;
import com.liferay.portal.workflow.kaleo.service.KaleoInstanceLocalServiceUtil;
import com.liferay.portal.workflow.kaleo.service.KaleoLogLocalServiceUtil;
import com.liferay.portal.workflow.kaleo.service.KaleoTaskAssignmentInstanceLocalServiceUtil;
import com.liferay.portal.workflow.kaleo.service.KaleoTaskInstanceTokenLocalServiceUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.PrintWriter;
import java.io.Serializable;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;
import java.util.stream.Collectors;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
        immediate = true,
		 property = {
				    "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
			        "mvc.command.name=fetch/assigned/files"
			    },

        service = MVCResourceCommand.class
)
public class FetchAssignedTask implements MVCResourceCommand {

    private static final Log _log = LogFactoryUtil.getLog(FetchAssignedTask.class);

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
        long folderIdd = ParamUtil.getLong(resourceRequest, "folderId");
        User currentUser = themeDisplay.getUser();
        long userId = currentUser.getUserId();
        long companyId = currentUser.getCompanyId();

        JSONArray jsonTasks = JSONFactoryUtil.createJSONArray();

        try {
        	// Fetch pending + rejected tasks (false) 
//        	List<WorkflowTask> pendingTasks = WorkflowTaskManagerUtil.getWorkflowTasksByUser(
//        	        companyId,
//        	        userId,
//        	        false, // pending + rejected
//        	        QueryUtil.ALL_POS,
//        	        QueryUtil.ALL_POS,
//        	        null
//        	);

        	List<WorkflowTask> approvedTasksForCreator = getApprovedTasksForCreator(companyId, userId,themeDisplay,folderIdd);
            List<WorkflowTask> pendingTasksForCreator = getPendingTasksForCreator(companyId, userId, themeDisplay,folderIdd);
            List<DLFileEntry> draftFilesForCreator = getDraftFilesForCreator(companyId, userId, themeDisplay, folderIdd);

          

        	// Combine all lists
            List<WorkflowTask> allTasks = new ArrayList<>();
			/* if (pendingTasks != null) allTasks.addAll(pendingTasks); */
            if (pendingTasksForCreator != null) allTasks.addAll(pendingTasksForCreator);
            if (approvedTasksForCreator != null) allTasks.addAll(approvedTasksForCreator);

            // Remove duplicates based on workflowTaskId
            Map<Long, WorkflowTask> uniqueTasks = allTasks.stream()
                .collect(Collectors.toMap(
                    WorkflowTask::getWorkflowTaskId,
                    t -> t,
                    (existing, replacement) -> existing // keep first occurrence
                ));

            allTasks = new ArrayList<>(uniqueTasks.values());
            allTasks.sort((t1, t2) -> t2.getCreateDate().compareTo(t1.getCreateDate()));


            if (allTasks != null) {
                for (WorkflowTask task : allTasks) {
                    JSONObject jsonTask = JSONFactoryUtil.createJSONObject();
                    
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                    Date createdDate = task.getCreateDate(); // java.util.Date
                    // Task info
                    jsonTask.put("taskId", task.getWorkflowTaskId());
                    jsonTask.put("taskName", task.getName());
                    jsonTask.put("createdDate", sdf.format(createdDate));
                    jsonTask.put("assigneeUserId", task.getAssigneeUserId());

                    // Optional workflow attributes
                    Map<String, Serializable> ctx = task.getOptionalAttributes();
                    Object entryPKObj = ctx.get(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK);
                    Object entryClassNameObj = ctx.get(WorkflowConstants.CONTEXT_ENTRY_CLASS_NAME);
                    long entryClassPK = 0;
                    if (entryPKObj instanceof Long) {
                        entryClassPK = (Long) entryPKObj;
                    } else if (entryPKObj instanceof String) {
                        entryClassPK = Long.parseLong((String) entryPKObj);
                    }
                    String entryClassName = entryClassNameObj != null ? entryClassNameObj.toString() : "";

                    // Uploaded By / Assigned By
                    long uploaderUserId = 0;
                    long assignedByUserId = task.getAssigneeUserId();

                 // Only for DLFileEntry
                 // Check if we should show task for creator even if rejected
                    boolean showTaskForCreator = false;
                    String documentStatus="";
                    
                    long folderId=0;

                    if (DLFileEntry.class.getName().equals(entryClassName)) {
                        try {
                            DLFileVersion fileVersion = DLFileVersionLocalServiceUtil.getFileVersion(entryClassPK);
                            DLFileEntry fileEntry = DLFileEntryLocalServiceUtil.getDLFileEntry(fileVersion.getFileEntryId());

                             folderId = fileEntry.getFolderId();

	                        // Get Folder Object
	                        DLFolder folder = DLFolderLocalServiceUtil.getDLFolder(folderId);
	
	                        // Get Expando (custom fields)
	                        ExpandoBridge expandoBridge = folder.getExpandoBridge();
	                        
	                        String approverUserIdStr = (String) expandoBridge.getAttribute("finalApprovedName");
	                        String approverOrgIdStr = (String) expandoBridge.getAttribute("finalApprovedDepartment");

	                        Long approverUserId = null;
	                        Long approverOrgId = null;

	                        if (Validator.isNotNull(approverUserIdStr)) {
	                            approverUserId = Long.parseLong(approverUserIdStr);
	                        }

	                        if (Validator.isNotNull(approverOrgIdStr)) {
	                            approverOrgId = Long.parseLong(approverOrgIdStr);
	                        }

	                         
                            uploaderUserId = fileEntry.getUserId();

                            // fileEntry status check
                            int fileStatus = fileEntry.getStatus(); // assuming 4 = rejected/denied

                            System.out.println("-fileStatus---"+fileStatus);
                            if(fileStatus==4) {
                            	documentStatus="Rejected";
                            }else if(fileStatus==0) {
                            	documentStatus="Approved";
                            }else {
                            	documentStatus="Pending";
                            }
                            
                            if (uploaderUserId == userId && (fileStatus == 4 || fileStatus == 0)) {
                                showTaskForCreator = true;
                            }

                            JSONArray historyArray = getWorkflowActivityHistory(entryClassPK, task.getWorkflowTaskId());
                            jsonTask.put("history", historyArray);  

                            jsonTask.put("fileEntryId", fileEntry.getFileEntryId());
                            jsonTask.put("filefolderId", fileEntry.getFolderId());
                            jsonTask.put("fileName", fileEntry.getFileName());
                            jsonTask.put("approverUserId", approverUserId);
                            jsonTask.put("approverOrgId", approverOrgId);
                            jsonTask.put("documentName", fileEntry.getTitle());
                            jsonTask.put("documentDescription", fileEntry.getDescription());
                            jsonTask.put("previewUrl", "/documents/" + fileEntry.getGroupId() + "/" + fileEntry.getFolderId() + "/" + fileEntry.getTitle());
                            try {
                                FileEntry fileEntry1 = DLAppLocalServiceUtil.getFileEntry(fileEntry.getFileEntryId());
                                FileVersion latestFileVersion = fileEntry1.getLatestFileVersion();
                                String previewUrl = DLURLHelperUtil.getPreviewURL(
                                    fileEntry1,
                                    latestFileVersion,
                                    themeDisplay,
                                    StringPool.BLANK
                                );
                                String downloadUrl = DLURLHelperUtil.getDownloadURL(
                                        fileEntry1,
                                        latestFileVersion,
                                        themeDisplay,
                                        StringPool.BLANK
                                    );
                                jsonTask.put("previewUrl", previewUrl);
                                jsonTask.put("lastModified", sdf.format(latestFileVersion.getModifiedDate()));
                                jsonTask.put("version", latestFileVersion.getVersion());
                                jsonTask.put("fileSize", (latestFileVersion.getSize() / 1024) + " KB");
                                jsonTask.put("downloadUrl", downloadUrl);
                            } catch (Exception e) {
                                _log.error("Error getting preview URL for draft file: " + fileEntry.getTitle(), e);
                                jsonTask.put("previewUrl", "/documents/" + fileEntry.getGroupId() + "/" + fileEntry.getFolderId() + "/" + fileEntry.getTitle());
                            }

                        } catch (Exception e) {
                            _log.error("Failed to fetch file version or entry for classPK: " + entryClassPK, e);
                        }
                    }

                    // Skip task if uploader = assignee AND not creator+rejected

//                    if (uploaderUserId == assignedByUserId && !showTaskForCreator) {
//                        continue;
//                    }
//                    if (uploaderUserId != userId && task.getAssigneeUserId() != userId) {
//                        continue; // skip tasks neither uploaded nor assigned to current user
//                    }
                    if(folderId!=folderIdd) {
                    	continue;
                    }

                    // Uploaded By Name
                    try {
                        User uploader = UserLocalServiceUtil.getUser(uploaderUserId);
                        jsonTask.put("uploadedBy", uploader.getFullName());
                        jsonTask.put("uploaderUserId", uploaderUserId);
                    } catch (Exception e) {
                        jsonTask.put("uploadedBy", "Unknown");
                    }

                    // Assigned By Name
                    try {
                        User assignedBy = UserLocalServiceUtil.getUser(assignedByUserId);
                        jsonTask.put("assignedBy", assignedBy.getFullName());
                    } catch (Exception e) {
                        jsonTask.put("assignedBy", "Unknown");
                    }

                    // Department (Assuming from uploader)
                    try {
                        User uploader = UserLocalServiceUtil.getUser(uploaderUserId);
                        jsonTask.put("department", (String) uploader.getExpandoBridge().getAttribute("department")); // or custom attribute
                    } catch (Exception e) {
                        jsonTask.put("department", "Unknown");
                    }

                    // Roles (Assignee roles)
                    try {
                        List<Role> roles = RoleLocalServiceUtil.getUserRoles(uploaderUserId);
                        StringBuilder roleNames = new StringBuilder();
                        
                        for (Role role : roles) {
                            String roleName = role.getName();
                            // Skip unwanted roles
                            if (!"Portal Content Reviewer".equals(roleName) && !"User".equals(roleName)) {
                                roleNames.append(roleName).append(", ");
                            }
                        }
                        
                        if (roleNames.length() > 0) {
                            roleNames.setLength(roleNames.length() - 2); // remove last comma and space
                        }
                        
                        jsonTask.put("roles", roleNames.length() > 0 ? roleNames.toString() : "None");
                    } catch (Exception e) {
                        jsonTask.put("roles", "Unknown");
                    }


                    // Status
                    jsonTask.put("status", documentStatus);

                    // Comments
                    jsonTask.put("comments", task.getOptionalAttributes().getOrDefault("comment", ""));

                    jsonTasks.put(jsonTask);
                }
            }
            if (draftFilesForCreator != null && !draftFilesForCreator.isEmpty()) {
                for (DLFileEntry draftFile : draftFilesForCreator) {

                    try {
                        FileEntry fileEntry = DLAppLocalServiceUtil.getFileEntry(draftFile.getFileEntryId());
                        FileVersion latestFileVersion = fileEntry.getLatestFileVersion();

                        //  Only include if latest version uploader == current user
                        if (latestFileVersion.getUserId() == themeDisplay.getUserId()) {

                            JSONObject jsonDraft = JSONFactoryUtil.createJSONObject();
                            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

                            jsonDraft.put("taskId", "N/A");
                            jsonDraft.put("taskName", "Draft Document");
                            jsonDraft.put("createdDate", sdf.format(draftFile.getCreateDate()));
                            jsonDraft.put("assigneeUserId", themeDisplay.getUserId());
                            jsonDraft.put("fileEntryId", draftFile.getFileEntryId());
                            jsonDraft.put("filefolderId", draftFile.getFolderId());
                            jsonDraft.put("fileName", draftFile.getFileName());
                            jsonDraft.put("documentName", draftFile.getTitle());
                            jsonDraft.put("documentDescription", draftFile.getDescription());

                            String previewUrl = DLURLHelperUtil.getPreviewURL(
                                    fileEntry, latestFileVersion, themeDisplay, StringPool.BLANK);
                            String downloadUrl = DLURLHelperUtil.getDownloadURL(
                                    fileEntry, latestFileVersion, themeDisplay, StringPool.BLANK);

                            jsonDraft.put("previewUrl", previewUrl);
                            jsonDraft.put("lastModified", sdf.format(latestFileVersion.getModifiedDate()));
                            jsonDraft.put("version", latestFileVersion.getVersion());
                            jsonDraft.put("fileSize", (latestFileVersion.getSize() / 1024) + " KB");
                            jsonDraft.put("downloadUrl", downloadUrl);
                            jsonDraft.put("status", "Draft");

                            try {
                                User uploader = UserLocalServiceUtil.getUser(draftFile.getUserId());
                                jsonDraft.put("uploadedBy", uploader.getFullName());
                                jsonDraft.put("uploaderUserId", uploader.getUserId());
                                jsonDraft.put("assignedBy", uploader.getFullName());
                                jsonDraft.put("department",
                                        (String) uploader.getExpandoBridge().getAttribute("department"));
                            } catch (Exception e) {
                                jsonDraft.put("uploadedBy", "Unknown");
                                jsonDraft.put("department", "Unknown");
                            }

                            jsonDraft.put("roles", "None");
                            jsonDraft.put("comments", "");
                            jsonDraft.put("history", JSONFactoryUtil.createJSONArray());

                            //  Add only if user is the latest version creator
                            jsonTasks.put(jsonDraft);
                        }

                    } catch (Exception e) {
                        _log.error("Error processing draft file: " + draftFile.getTitle(), e);
                    }
                }
            }


            
            // Send JSON to frontend
            resourceResponse.setContentType("application/json");
            PrintWriter out = resourceResponse.getWriter();
            out.write(jsonTasks.toString());
            out.flush();

        } catch (Exception e) {
            _log.error("Error fetching assigned tasks", e);
        }

        return true;
    }
    
    public JSONArray getWorkflowActivityHistory(long fileEntryId, long taskId) {
        JSONArray historyArray = JSONFactoryUtil.createJSONArray();
        
        SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy hh:mm a");
        sdf.setTimeZone(TimeZone.getTimeZone("Asia/Kolkata"));

        try {
            //  Fetch KaleoInstance for the DLFileEntry
            DynamicQuery instanceQuery = KaleoInstanceLocalServiceUtil.dynamicQuery();
            instanceQuery.add(RestrictionsFactoryUtil.eq("className", DLFileEntry.class.getName()));
            instanceQuery.add(RestrictionsFactoryUtil.eq("classPK", fileEntryId));
            List<KaleoInstance> instances = KaleoInstanceLocalServiceUtil.dynamicQuery(instanceQuery);

            if (instances.isEmpty()) return historyArray;

            KaleoInstance kaleoInstance = instances.get(0);
            long kaleoInstanceId = kaleoInstance.getKaleoInstanceId();

            //  Fetch all KaleoLogs for this instance
            DynamicQuery logQuery = KaleoLogLocalServiceUtil.dynamicQuery();
            logQuery.add(RestrictionsFactoryUtil.eq("kaleoInstanceId", kaleoInstanceId));
            List<KaleoLog> logs = KaleoLogLocalServiceUtil.dynamicQuery(logQuery);

            //  Fetch all Task Tokens
            DynamicQuery tokenQuery = KaleoTaskInstanceTokenLocalServiceUtil.dynamicQuery();
            tokenQuery.add(RestrictionsFactoryUtil.eq("kaleoInstanceId", kaleoInstanceId));
            List<KaleoTaskInstanceToken> taskTokens = KaleoTaskInstanceTokenLocalServiceUtil.dynamicQuery(tokenQuery);

            for (KaleoTaskInstanceToken token : taskTokens) {
                if (taskId > 0 && token.getKaleoTaskInstanceTokenId() != taskId) continue;

                JSONObject taskObj = JSONFactoryUtil.createJSONObject();
                taskObj.put("taskId", token.getKaleoTaskInstanceTokenId());

                // Performed By
                User performedByUser = UserLocalServiceUtil.fetchUser(token.getUserId());
                String performedByName = performedByUser != null ? performedByUser.getFullName() : String.valueOf(token.getUserId());
                taskObj.put("performedBy", token.getUserId());
                taskObj.put("performedByName", performedByName);
                if (token.getCompletionDate() != null) {
                    taskObj.put("completedOn", sdf.format(token.getCompletionDate()));
                } else {
                    taskObj.put("completedOn", ""); 
                }
                // Fetch assignees
                DynamicQuery assignmentQuery = KaleoTaskAssignmentInstanceLocalServiceUtil.dynamicQuery();
                assignmentQuery.add(RestrictionsFactoryUtil.eq("kaleoTaskInstanceTokenId", token.getKaleoTaskInstanceTokenId()));
                List<KaleoTaskAssignmentInstance> assignments = KaleoTaskAssignmentInstanceLocalServiceUtil.dynamicQuery(assignmentQuery);

                JSONArray assigneesArray = JSONFactoryUtil.createJSONArray();
                for (KaleoTaskAssignmentInstance assignment : assignments) {
                    JSONObject assigneeObj = JSONFactoryUtil.createJSONObject();
                    assigneeObj.put("assigneeType", assignment.getAssigneeClassName());
                    assigneeObj.put("assigneeId", assignment.getAssigneeClassPK());

                    if (assignment.getAssigneeClassName().equals(User.class.getName())) {
                        User assigneeUser = UserLocalServiceUtil.fetchUser(assignment.getAssigneeClassPK());
                        if (assigneeUser != null) assigneeObj.put("assigneeName", assigneeUser.getFullName());
                    } else if (assignment.getAssigneeClassName().equals(Role.class.getName())) {
                        Role assigneeRole = RoleLocalServiceUtil.fetchRole(assignment.getAssigneeClassPK());
                        if (assigneeRole != null) assigneeObj.put("assigneeName", assigneeRole.getName());
                    }

                    assigneesArray.put(assigneeObj);
                }
                taskObj.put("assignees", assigneesArray);

                // Logs for this token
                JSONArray logArray = JSONFactoryUtil.createJSONArray();

                // Sort logs by createDate ascending
                List<KaleoLog> taskLogs = logs.stream()
                        .filter(l -> l.getKaleoTaskInstanceTokenId() == token.getKaleoTaskInstanceTokenId())
                        .sorted(Comparator.comparing(KaleoLog::getCreateDate))
                        .collect(Collectors.toList());

                String previousAssigneeName = null;

                for (int i = 0; i < taskLogs.size(); i++) {
                    KaleoLog log = taskLogs.get(i);
                    JSONObject logObj = JSONFactoryUtil.createJSONObject();

                    User logUser = UserLocalServiceUtil.fetchUser(log.getUserId());
                    String logUserName = logUser != null ? logUser.getFullName() : String.valueOf(log.getUserId());

                    // Determine target assignee
                    String targetAssigneeName = logUserName; // default
                    if (i + 1 < taskLogs.size()) {
                        KaleoLog nextLog = taskLogs.get(i + 1);
                        User nextUser = UserLocalServiceUtil.fetchUser(nextLog.getUserId());
                        if (nextUser != null) targetAssigneeName = nextUser.getFullName();
                    } else {
                        if (!assignments.isEmpty()) {
                            KaleoTaskAssignmentInstance lastAssignment = assignments.stream()
                                .sorted(Comparator.comparing(KaleoTaskAssignmentInstance::getCreateDate).reversed())
                                .findFirst()
                                .orElse(null);

                            if (lastAssignment != null && lastAssignment.getAssigneeClassName().equals(User.class.getName())) {
                                User lastUser = UserLocalServiceUtil.fetchUser(lastAssignment.getAssigneeClassPK());
                                if (lastUser != null) targetAssigneeName = lastUser.getFullName();
                            }
                        }
                    }

                    // Build sentence
                    String sentence;
                    String formattedComment = "[Comment: " + log.getComment() + "]";
                    
                    if ("TASK_COMPLETION".equals(log.getType())) {
                		 sentence = logUserName + " Completed the task " ;
                         targetAssigneeName = "None";
                    }else if (i == 0) {
                        // First log = task creation
						/* sentence = logUserName + " created the task. " + formattedComment; */
                        sentence = logUserName + " created the task. ";
                    } else {
//                        sentence = logUserName + " assigned the task to " + targetAssigneeName +
//                                   ". Previous assignee was " + (previousAssigneeName != null ? previousAssigneeName : "None") +
//                                   ". " + formattedComment;
                        sentence = logUserName + " assigned the task to " + targetAssigneeName;
                    }
                    
                    Date createDate = log.getCreateDate();

                    logObj.put("sentence", sentence);
                    logObj.put("previousAssigneeName", previousAssigneeName != null ? previousAssigneeName : "None");
                    logObj.put("targetAssigneeName", targetAssigneeName);
                    logObj.put("action", log.getType());
                    logObj.put("comment", log.getComment());
                    logObj.put("createDate", sdf.format(createDate));

                    // Update previous assignee for next iteration
                    previousAssigneeName = targetAssigneeName;

                    logArray.put(logObj);
                }



                taskObj.put("logs", logArray);
                historyArray.put(taskObj);
            }

            System.out.println(historyArray.toString(4));

        } catch (Exception e) {
            e.printStackTrace();
        }

        return historyArray;
    }
    
    public List<WorkflowTask> getApprovedTasksForCreator(long companyId, long userId, ThemeDisplay themeDisplay,long folderId) {
        List<WorkflowTask> allApprovedTasks = new ArrayList<>();
        try {
            List<DLFileEntry> myFiles = DLFileEntryLocalServiceUtil.getFileEntries(
                    themeDisplay.getScopeGroupId(),
                    folderId,
                    0,
                    QueryUtil.ALL_POS,
                    QueryUtil.ALL_POS,
                    null
            );

            // Fetch all completed tasks (approved) for the company (all users)
            List<WorkflowTask> completedTasks = WorkflowTaskManagerUtil.getWorkflowTasks(
                    companyId,
                    true, // completed tasks (approved)
                    QueryUtil.ALL_POS,
                    QueryUtil.ALL_POS,
                    null
            );
            

            for (DLFileEntry fileEntry : myFiles) {
                if (fileEntry.getStatus() == 0) { // creator + approved

                    DLFileVersion latestFileVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(userId,fileEntry.getFileEntryId());
                    long latestFileVersionId = latestFileVersion.getFileVersionId();


                    List<WorkflowTask> tasksForThisFile = completedTasks.stream()
                        .filter(t -> {
                            Map<String, Serializable> ctx = t.getOptionalAttributes();
                            Object pkObj = ctx.get(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK);
                            long pk = 0;
                            if (pkObj instanceof Long) {
                                pk = (Long) pkObj;
                            } else if (pkObj instanceof String) {
                                pk = Long.parseLong((String) pkObj);
                            }
                            return pk == fileEntry.getFileEntryId() || pk == latestFileVersionId;
                        })
                        .collect(Collectors.toList());


                    allApprovedTasks.addAll(tasksForThisFile);
                }
            }
            _log.info("Total Approved Tasks Found: " + allApprovedTasks.size());
        } catch (Exception e) {
            _log.error("Error fetching approved tasks for creator", e);
        }

        return allApprovedTasks;
    }
    
    public List<WorkflowTask> getPendingTasksForCreator(long companyId, long userId, ThemeDisplay themeDisplay,long folderId) {
        List<WorkflowTask> allPendingTasks = new ArrayList<>();

        try {
            // Fetch all DLFileEntries uploaded by this user (creator)
            List<DLFileEntry> myFiles = DLFileEntryLocalServiceUtil.getFileEntries(
                    themeDisplay.getScopeGroupId(),
                    folderId
            );
            
            // Fetch all workflow tasks that are still active (pending)
            List<WorkflowTask> allPendingWorkflowTasks = WorkflowTaskManagerUtil.getWorkflowTasks(
                companyId,
                false, // false = not completed
                QueryUtil.ALL_POS,
                QueryUtil.ALL_POS,
                null
            );

            for (DLFileEntry fileEntry : myFiles) {
            	if (fileEntry.getStatus() == 1 || fileEntry.getStatus() == 4) {
                    
                    DLFileVersion latestFileVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(userId,fileEntry.getFileEntryId());
                    long latestFileVersionId = latestFileVersion.getFileVersionId();


                    List<WorkflowTask> tasksForThisFile = allPendingWorkflowTasks.stream()
                        .filter(t -> {
                            Map<String, Serializable> ctx = t.getOptionalAttributes();
                            Object pkObj = ctx.get(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK);
                            long pk = 0;
                            if (pkObj instanceof Long) pk = (Long) pkObj;
                            else if (pkObj instanceof String) pk = Long.parseLong((String) pkObj);
                            return pk == latestFileVersionId;
                        })
                        .collect(Collectors.toList());

                    allPendingTasks.addAll(tasksForThisFile);
                }
            }
            
            _log.info("Total Pending Tasks Found: " + allPendingTasks.size());

        } catch (Exception e) {
            _log.error("Error fetching pending tasks for creator", e);
        }

        return allPendingTasks;
    }

    public List<DLFileEntry> getDraftFilesForCreator(long companyId, long userId, ThemeDisplay themeDisplay, long folderId) {
        List<DLFileEntry> draftFiles = new ArrayList<>();

        try {
            // Fetch all DLFileEntries uploaded by this user (creator)
            List<DLFileEntry> myFiles = DLFileEntryLocalServiceUtil.getFileEntries(
                    themeDisplay.getScopeGroupId(),
                    folderId
            );

            _log.info("Total files found in folder: " + myFiles.size());

            for (DLFileEntry fileEntry : myFiles) {
                try {
                    // Fetch latest file version
                    DLFileVersion latestFileVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(
                            fileEntry.getFileEntryId(),
                            false // ignore trash
                    );

                    // Check if latest version is DRAFT
                    if (latestFileVersion.getStatus() == WorkflowConstants.STATUS_DRAFT) {
                        _log.info("Draft version found for file: " + fileEntry.getTitle() + " | Version: " + latestFileVersion.getVersion());
                        draftFiles.add(fileEntry);
                    }

                } catch (Exception e) {
                    _log.warn("Could not fetch latest version for fileEntryId=" + fileEntry.getFileEntryId(), e);
                }
            }

            _log.info("Total Draft Files Found: " + draftFiles.size());

        } catch (Exception e) {
            _log.error("Error fetching draft files for creator", e);
        }

        return draftFiles;
    }


}
