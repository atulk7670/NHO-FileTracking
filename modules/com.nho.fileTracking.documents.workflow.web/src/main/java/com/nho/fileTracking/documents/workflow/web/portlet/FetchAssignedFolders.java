package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.dao.orm.QueryUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Organization;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.OrganizationLocalServiceUtil;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
                "mvc.command.name=fetch/assigned/folders"
        },
        service = MVCResourceCommand.class
)
public class FetchAssignedFolders implements MVCResourceCommand {

    private static final Log _log = LogFactoryUtil.getLog(FetchAssignedFolders.class);

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
        User currentUser = themeDisplay.getUser();
        long userId = currentUser.getUserId();

        JSONArray jsonFolders = JSONFactoryUtil.createJSONArray();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

        try {
            // Fetch all folders in group
            List<DLFolder> folders = DLFolderLocalServiceUtil.getDLFolders(QueryUtil.ALL_POS,QueryUtil.ALL_POS);
            List<DLFolder> mutableFolders = new ArrayList<>(folders);

         // Sort descending by createDate (latest first)
            mutableFolders.sort((f1, f2) -> f2.getCreateDate().compareTo(f1.getCreateDate()));

            int serialNo = 1;
            for (DLFolder folder : mutableFolders) {

                ExpandoBridge expandoBridge = folder.getExpandoBridge();

                String createdByCodeStr = "";
                String assignedUserIdStr = (String) expandoBridge.getAttribute("assignedUserId");
                String approverUserIdStr = (String) expandoBridge.getAttribute("finalApprovedName");
                String approverOrgIdStr = (String) expandoBridge.getAttribute("finalApprovedDepartment");
                String fileIdStr = (String) expandoBridge.getAttribute("fileId");
                createdByCodeStr = (String) expandoBridge.getAttribute("createdByCode");
                String fileType = (String) expandoBridge.getAttribute("fileType");

				/* if (Validator.isNull(assignedUserIdStr)) continue; */

                long assignedUserId = 0;
                long approverUserId = 0;
                long approverOrgId = 0;

                if (assignedUserIdStr != null && !assignedUserIdStr.trim().isEmpty()) {
                    assignedUserId = Long.parseLong(assignedUserIdStr.trim());
                }
                if (approverUserIdStr != null && !approverUserIdStr.trim().isEmpty()) {
                    approverUserId = Long.parseLong(approverUserIdStr.trim());
                }
                if (approverOrgIdStr != null && !approverOrgIdStr.trim().isEmpty()) {
                    approverOrgId = Long.parseLong(approverOrgIdStr.trim());
                }


                // Show only folders assigned to current user or creator
				/* if (assignedUserId != userId && folder.getUserId() != userId) continue; */
                Role nhoAdminRole=null;
                try {
                 nhoAdminRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), "NHO Admin");
                }catch (Exception e) {
				}
                boolean isNhoAdmin = UserLocalServiceUtil.hasRoleUser(
                        nhoAdminRole.getRoleId(), userId
                );
                if ((!isNhoAdmin && assignedUserId != userId && folder.getUserId() != userId)
                        || !"true".equalsIgnoreCase(createdByCodeStr)) {
                    continue;
                }


                JSONObject jsonFolder = JSONFactoryUtil.createJSONObject();
                jsonFolder.put("sNo", serialNo++);
                jsonFolder.put("fileId", fileIdStr);
                jsonFolder.put("createDate", sdf.format(folder.getCreateDate()));
                jsonFolder.put("folderName", folder.getName());
                jsonFolder.put("isNhoAdmin", isNhoAdmin);
                jsonFolder.put("folderId", folder.getFolderId());
                jsonFolder.put("creatorId", folder.getUserId());
                jsonFolder.put("fileType", fileType);
                jsonFolder.put("approverUserId", approverUserId);

                // Uploaded By
                User uploader =null;
                try {
                    uploader = UserLocalServiceUtil.getUser(folder.getUserId());
                    jsonFolder.put("uploadedBy", uploader.getFullName());
                } catch (Exception e) {
                    jsonFolder.put("uploadedBy", "Unknown");
                }

                // Uploaded department
                try {
                    String uploadedDept = (String) uploader.getExpandoBridge().getAttribute("department");
                    jsonFolder.put("uploadedDepartment", uploadedDept != null ? uploadedDept : "Unknown");
                } catch (Exception e) {
                    jsonFolder.put("uploadedDepartment", "Unknown");
                }

                // Assigned To
                try {
                    User assignee = UserLocalServiceUtil.getUser(assignedUserId);
                    jsonFolder.put("assignedTo", assignee.getFullName());
                } catch (Exception e) {
                    jsonFolder.put("assignedTo", "Unknown");
                }
                // Final Approver Name
                try {
                	User approverName = UserLocalServiceUtil.getUser(approverUserId);
                	jsonFolder.put("approverName", approverName.getFullName());
                } catch (Exception e) {
                	jsonFolder.put("approverName", "Unknown");
                }
                // Final Approver Department
                try {
                	Organization approverOrg = OrganizationLocalServiceUtil.getOrganization(approverOrgId);
                	jsonFolder.put("approverDepartment", approverOrg.getName());
                } catch (Exception e) {
                	jsonFolder.put("approverDepartment", "Unknown");
                }

                // Status
                try {
                    String status = (String) expandoBridge.getAttribute("status");
                    jsonFolder.put("status", status != null ? status : "Pending");
                } catch (Exception e) {
                    jsonFolder.put("status", "Pending");
                }

                jsonFolders.put(jsonFolder);
            }

            resourceResponse.setContentType("application/json");
            PrintWriter out = resourceResponse.getWriter();
            out.write(jsonFolders.toString());
            out.flush();

        } catch (Exception e) {
            _log.error("Error fetching assigned folders", e);
        }

        return true;
    }
}
