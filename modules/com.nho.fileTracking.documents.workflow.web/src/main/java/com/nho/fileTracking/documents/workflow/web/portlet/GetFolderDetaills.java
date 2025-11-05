package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Organization;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.OrganizationLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.PrintWriter;
import java.text.SimpleDateFormat;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=get/folder/details"
    },
    service = MVCResourceCommand.class
)
public class GetFolderDetaills implements MVCResourceCommand {

    private static final Log _log = LogFactoryUtil.getLog(GetFolderDetaills.class);

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long folderId = ParamUtil.getLong(resourceRequest, "folderId");
        JSONObject jsonResponse = JSONFactoryUtil.createJSONObject();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

        try {
            DLFolder folder = DLFolderLocalServiceUtil.getDLFolder(folderId);
            ExpandoBridge expandoBridge = folder.getExpandoBridge();

            // Get Expando values
            String fileType = (String) expandoBridge.getAttribute("fileType");
            String status = (String) expandoBridge.getAttribute("status");
            String assignedUserIdStr = (String) expandoBridge.getAttribute("assignedUserId");
            String approverUserIdStr = (String) expandoBridge.getAttribute("finalApprovedName");
            String approverOrgIdStr = (String) expandoBridge.getAttribute("finalApprovedDepartment");

            long assignedUserId = 0;
            long approverUserId = 0;
            long approverOrgId = 0;
            
            if (Validator.isNotNull(assignedUserIdStr)) {
                assignedUserId = Long.parseLong(assignedUserIdStr);
            }
            if (approverUserIdStr != null && !approverUserIdStr.trim().isEmpty()) {
                approverUserId = Long.parseLong(approverUserIdStr.trim());
            }
            if (approverOrgIdStr != null && !approverOrgIdStr.trim().isEmpty()) {
                approverOrgId = Long.parseLong(approverOrgIdStr.trim());
            }


            // Folder creator
            User creator = UserLocalServiceUtil.getUser(folder.getUserId());

            // Assigned user
            User assignedUser = null;
            String assignedDept = "Unknown";
            if (assignedUserId > 0) {
                assignedUser = UserLocalServiceUtil.getUser(assignedUserId);
                Object deptObj = assignedUser.getExpandoBridge().getAttribute("department");
                if (deptObj != null && Validator.isNotNull(deptObj.toString())) {
                    assignedDept = deptObj.toString();
                }
            }
            // Final Approver Name
            try {
            	User approverName = UserLocalServiceUtil.getUser(approverUserId);
            	jsonResponse.put("approverName", approverName.getFullName());
            } catch (Exception e) {
            	jsonResponse.put("approverName", "Unknown");
            }
            // Final Approver Department
            try {
            	Organization approverOrg = OrganizationLocalServiceUtil.getOrganization(approverOrgId);
            	jsonResponse.put("approverDepartment", approverOrg.getName());
            } catch (Exception e) {
            	jsonResponse.put("approverDepartment", "Unknown");
            }
            
            //creator department
            
            String creatorDepartment = "Unknown";
            try {
                Object creatorDeptObj = creator.getExpandoBridge().getAttribute("department");
                if (Validator.isNotNull(creatorDeptObj)) {
                    creatorDepartment = creatorDeptObj.toString();
                }
            } catch (Exception e) {
                _log.error("Error fetching creator department for userId: " + creator.getUserId(), e);
            }

            // Prepare JSON response
            jsonResponse.put("folderId", folderId);
            jsonResponse.put("folderName", folder.getName());
            jsonResponse.put("fileType", Validator.isNotNull(fileType) ? fileType : "N/A");
            jsonResponse.put("createdBy", creator.getFullName());
            jsonResponse.put("creatorDepartment", creatorDepartment);
            jsonResponse.put("assignedUserName", assignedUser != null ? assignedUser.getFullName() : "Unassigned");
            jsonResponse.put("assignedDepartment", assignedDept);
            jsonResponse.put("status", Validator.isNotNull(status) ? status : "Pending");
            jsonResponse.put("submissionDate", sdf.format(folder.getCreateDate()));
            jsonResponse.put("documentYear", "2025");
            jsonResponse.put("financialYear", "2025-26");

            resourceResponse.setContentType("application/json");
            PrintWriter out = resourceResponse.getWriter();
            out.write(jsonResponse.toString());
            out.flush();

        } catch (Exception e) {
            _log.error("Error fetching folder details for ID: " + folderId, e);
        }

        return true;
    }
}
