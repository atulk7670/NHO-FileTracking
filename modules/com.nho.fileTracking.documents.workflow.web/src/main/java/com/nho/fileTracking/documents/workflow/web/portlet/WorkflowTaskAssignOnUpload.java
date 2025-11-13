package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileVersionLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.dao.orm.QueryUtil;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Organization;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.OrganizationLocalService;
import com.liferay.portal.kernel.service.RoleLocalService;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.UserLocalService;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.workflow.WorkflowConstants;
import com.liferay.portal.kernel.workflow.WorkflowException;
import com.liferay.portal.kernel.workflow.WorkflowTask;
import com.liferay.portal.kernel.workflow.WorkflowTaskManagerUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.PrintWriter;
import java.io.Serializable;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=/assign/Task/URL"
    },
    service = MVCResourceCommand.class
)
public class WorkflowTaskAssignOnUpload implements MVCResourceCommand {

    private static final Log _log = LogFactoryUtil.getLog(WorkflowTaskAssignOnUpload.class);

    @Reference
    private UserLocalService _userLocalService;

    @Reference
    private RoleLocalService _roleLocalService;
    
    @Reference
    private OrganizationLocalService _organizationLocalService;
    

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long fileEntryId = ParamUtil.getLong(resourceRequest, "fileEntryId");
        long uploaderUserId = ParamUtil.getLong(resourceRequest, "userId");
        String comment = ParamUtil.getString(resourceRequest, "comment");
        String extraInfo = ParamUtil.getString(resourceRequest, "extraInfo");
        System.out.println("-------comment"+comment);
        String commentStatus = "";

        if ("Upload".equals(comment)) {
            System.out.println("--------comment " + comment);
            commentStatus = "Assigned after upload";
        } else if ("ReUpload".equals(comment)) {
            commentStatus = "Assigned after re-upload following rejection";
        } else if ("Edit".equals(comment)) {
        	 commentStatus = "Assigned after Edit";
        }

        _log.info("Starting workflow task assignment for fileEntryId: " + fileEntryId + ", uploaderUserId: " + uploaderUserId);
        
     // Fetch uploader user
        User uploader;
        try {
            uploader = _userLocalService.getUser(uploaderUserId);
            _log.info("Uploader fetched: " + uploader.getFullName());
        } catch (PortalException e) {
            _log.error("Failed to fetch uploader with userId: " + uploaderUserId, e);
            return false;
        }

            // Check if uploader has Department Head role
            Role departmentHeadRole=null;
			try {
				departmentHeadRole = _roleLocalService.getRole(uploader.getCompanyId(), "Department Head");
			} catch (PortalException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
            boolean isDeptHead=false;
			try {
				isDeptHead = _userLocalService.hasRoleUser(
				        uploader.getCompanyId(),
				        "Department Head",
				        uploader.getUserId(),
				        true 
				);
			} catch (PortalException e) {
				e.printStackTrace();
			}

            String department = null;

            if (isDeptHead) {
                _log.info("Uploader is a Department Head.");

                // Fetch organizations of uploader
                List<Organization> userOrgs = _organizationLocalService.getUserOrganizations(uploader.getUserId());

                if (userOrgs.isEmpty()) {
                    _log.error("Department Head has no organization assigned.");
                    return false;
                }

                // Assume uploader belongs to one department organization
                Organization departmentOrg = userOrgs.get(0);

                // Get parent organization of that department
                long parentOrgId = departmentOrg.getParentOrganizationId();

                if (parentOrgId == 0) {
                    _log.error("No parent organization found for department head's department: " + departmentOrg.getName());
                    return false;
                }

                Organization parentDepartment=null;
				try {
					parentDepartment = _organizationLocalService.getOrganization(parentOrgId);
				} catch (PortalException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
                department = parentDepartment.getName(); // parent department name
                _log.info("Department Head's parent department: " + department);

            } else {
                _log.info("Uploader is not a Department Head.");

                // Fetch department from custom field
                department = (String) uploader.getExpandoBridge().getAttribute("department");

                if (Validator.isNull(department)) {
                    _log.error("Uploader department is null for userId: " + uploaderUserId);
                    return false;
                }
                _log.info("Uploader department: " + department);
            }

          
            List<User> headUsers = _userLocalService.getRoleUsers(departmentHeadRole.getRoleId());

            final String departmentFinal = department;
            User departmentHead = headUsers.stream()
                    .filter(u -> departmentFinal.equals(u.getExpandoBridge().getAttribute("department")))
                    .findFirst()
                    .orElse(null);

            if (departmentHead == null) {
                _log.error("No department head found for department: " + department);
                return false;
            }

            _log.info("Department Head found: " + departmentHead.getFullName());

            DLFileEntry fileEntry=null;
			try {
				fileEntry = DLFileEntryLocalServiceUtil.getDLFileEntry(fileEntryId);
			} catch (PortalException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
            long folderId = fileEntry.getFolderId();

            if(!extraInfo.equals("MidWorkflow")) {
            DLFolder folder=null;
            try {
				 folder = DLFolderLocalServiceUtil.getDLFolder(folderId);
			} catch (PortalException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
            
            try {
            ExpandoBridge expandoBridge = folder.getExpandoBridge();
            expandoBridge.setAttribute("assignedUserId", String.valueOf(departmentHead.getUserId()));
            expandoBridge.setAttribute("assignedUserName", departmentHead.getFullName());
            expandoBridge.setAttribute("status", "Pending");

            DLFolderLocalServiceUtil.updateDLFolder(folder);
            }catch(Exception e) {
            	e.printStackTrace();
            }
            System.out.println("-----folder"+folder);
          }


        //  Prepare workflow context
        Map<String, Serializable> workflowContext = new HashMap<>();
        workflowContext.put(WorkflowConstants.CONTEXT_USER_ID, uploaderUserId);
        ServiceContext serviceContext = new ServiceContext();
        serviceContext.setScopeGroupId(uploader.getGroupId());
        serviceContext.setUserId(uploaderUserId);
//		FileEntry fileEntry=null;
//		try {
//			fileEntry = DLAppServiceUtil.getFileEntry(fileEntryId);
//		} catch (PortalException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}

		// Latest version
//	    FileVersion dlFileVersion=null;
//		try {
//			dlFileVersion = fileEntry.getFileVersion();
//		} catch (PortalException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//		long fileVersionId = dlFileVersion.getFileVersionId();
		
		  if ("ReUpload".equals(comment)) {
			//  Reset workflow status to PENDING after re-upload
			  DLFileVersion latestVersion=null;
			try {
				latestVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(fileEntryId, true);
			} catch (PortalException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			  latestVersion.setStatus(WorkflowConstants.STATUS_PENDING);
			  DLFileVersionLocalServiceUtil.updateDLFileVersion(latestVersion);
			  _log.info("Workflow status reset to PENDING for fileEntryId: " + fileEntryId);

		  }

//        try {
//			WorkflowHandlerRegistryUtil.startWorkflowInstance(
//				    uploader.getCompanyId(),
//				    uploader.getGroupId(),
//				    uploaderUserId,
//				    DLFileEntry.class.getName(),
//				    fileVersionId,
//				    dlFileVersion, // model
//				    serviceContext,
//				    new HashMap<>()
//				);
//		} catch (Exception e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}

     //  Fetch latest pending workflow task for uploader (retry loop)
        WorkflowTask latestTask = null;
        int attempts = 0;
        while (attempts < 20 && latestTask == null) {
            List<WorkflowTask> tasks = null;
            try {
                tasks = WorkflowTaskManagerUtil.getWorkflowTasksByUser(
                        uploader.getCompanyId(),
                        uploaderUserId,  // initiator
                        false,           // pending only
                        QueryUtil.ALL_POS, // start
                        QueryUtil.ALL_POS, // end         
                        null
                );
                _log.info("Pending tasks fetched for uploader: " + (tasks != null ? tasks.size() : 0));
            } catch (WorkflowException e) {
                _log.error("Failed to fetch workflow tasks for uploader: " + uploaderUserId, e);
            }

            if (tasks != null) {
                for (WorkflowTask task : tasks) {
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

                    if (DLFileEntry.class.getName().equals(entryClassName)) {
                        try {
                        	   DLFileVersion fileVersion=null;
                        	try {
                             fileVersion = DLFileVersionLocalServiceUtil.getFileVersion(entryClassPK);
                        	}catch(Exception e) {}
                            // Check latest fileVersionId + fileEntryId match
                         /*   if(comment.equals("Edit")) {
                            	 DLFileVersion latestVersion=null;
                     			try {
                     				latestVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(fileEntryId, true);
                     			} catch (PortalException e) {
                     				e.printStackTrace();
                     			}
                        	 if (fileVersion.getFileVersionId() == entryClassPK && latestVersion.getFileVersionId() == entryClassPK) {
                                 latestTask = task;
                                 break; // Latest task found
                             }
                            }else {*/
                            if (fileVersion.getFileVersionId() == entryClassPK && fileVersion.getFileEntryId() == fileEntryId) {
                                latestTask = task;
                                break; // Latest task found
                            }
							/* } */
                        } catch (Exception e) {
                            _log.error("Failed to fetch DLFileVersion for classPK: " + entryClassPK, e);
                        }
                    }
                }
            }

            if (latestTask == null) {
                // Wait 500ms and retry
                try {
                    Thread.sleep(500);
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                attempts++;
            }
        }
      
        // Assign the latest task to department head
        if (latestTask != null) {
            try {
                WorkflowTaskManagerUtil.assignWorkflowTaskToUser(
                        uploader.getCompanyId(),
                        uploaderUserId,
                        latestTask.getWorkflowTaskId(),
                        departmentHead.getUserId(),
                        commentStatus,
                        null,
                        new HashMap<>()
                );
                _log.info("Task " + latestTask.getWorkflowTaskId() +
                          " for fileEntryId " + fileEntryId +
                          " assigned to " + departmentHead.getFullName());
            } catch (PortalException e) {
                _log.error("Failed to assign workflow task " + latestTask.getWorkflowTaskId(), e);
            }
        } else {
            _log.info("No latest workflow task found for fileEntryId: " + fileEntryId);
        }


        _log.info("Workflow task assignment process completed for fileEntryId: " + fileEntryId);
        
        try {
            JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
            responseJSON.put("success", true);
            responseJSON.put("folderId", folderId);
            responseJSON.put("assignedUserId",   departmentHead.getUserId());

            resourceResponse.setContentType("application/json");
            PrintWriter writer = resourceResponse.getWriter();
            writer.write(responseJSON.toString());
            writer.close();
        } catch (Exception e) {
            _log.error("Error writing JSON response", e);
        }

        return true;
    }

}

