package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.IOException;
import java.text.SimpleDateFormat;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=get/related/files"
    },
    service = MVCResourceCommand.class
)
public class GetRelatedFilesData implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long folderId = ParamUtil.getLong(resourceRequest, "folderId");

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();

        try {
            DLFolder currentFolder = DLFolderLocalServiceUtil.getFolder(folderId);

            // Get "relatedTo" Expando
            String relatedTo = String.valueOf(currentFolder.getExpandoBridge().getAttribute("relatedTo", false));

            if (Validator.isNotNull(relatedTo)) {

                String[] relatedFolderIds = relatedTo.split(","); // split by comma
                JSONArray relatedFoldersArray = JSONFactoryUtil.createJSONArray();

                for (String idStr : relatedFolderIds) {
                    idStr = idStr.trim();
                    if (Validator.isNotNull(idStr) && idStr.matches("\\d+")) {

                        try {
                            long relatedFolderId = Long.parseLong(idStr);
                            DLFolder relatedFolder = DLFolderLocalServiceUtil.getFolder(relatedFolderId);

                            // Check if approved
                            String status = String.valueOf(relatedFolder.getExpandoBridge().getAttribute("status", false));
                            if (Validator.isNotNull(status) && status.equalsIgnoreCase("Approved")) {

                                JSONObject folderInfo = JSONFactoryUtil.createJSONObject();

                                folderInfo.put("folderId", relatedFolder.getFolderId());
                                folderInfo.put("name", relatedFolder.getName());
                                folderInfo.put("description", relatedFolder.getDescription());
                                folderInfo.put("createdDate", new SimpleDateFormat("MMM dd, yyyy").format(relatedFolder.getCreateDate()));
                                folderInfo.put("modifiedDate", new SimpleDateFormat("MMM dd, yyyy").format(relatedFolder.getModifiedDate()));
                                folderInfo.put("createdByUserId", relatedFolder.getUserId());
                                folderInfo.put("createdByUserName", relatedFolder.getUserName());

                                // Final approver name
                                String finalApprovedUserId = String.valueOf(
                                    relatedFolder.getExpandoBridge().getAttribute("finalApprovedName", false)
                                );

                                String finalApprovedUserName = "Not Available";
                                if (Validator.isNotNull(finalApprovedUserId) && finalApprovedUserId.matches("\\d+")) {
                                    try {
                                        User user = UserLocalServiceUtil.getUser(Long.parseLong(finalApprovedUserId));
                                        finalApprovedUserName = user.getFullName();
                                    } catch (Exception e) {
                                        System.out.println("User not found for ID: " + finalApprovedUserId);
                                    }
                                }

                                folderInfo.put("finalApprovedName", finalApprovedUserName);

                                relatedFoldersArray.put(folderInfo);
                            }
                        } catch (Exception e) {
                            System.out.println("Error fetching folder for ID: " + idStr + " → " + e.getMessage());
                        }
                    }
                }

                if (relatedFoldersArray.length() > 0) {
                    responseJSON.put("relatedFolders", relatedFoldersArray);
                } else {
                    responseJSON.put("message", "No approved related folders found.");
                }

            } else {
                responseJSON.put("message", "No related folder found for this folder.");
            }

            resourceResponse.setContentType("application/json");
            resourceResponse.getWriter().write(responseJSON.toString());

        } catch (Exception e) {
            e.printStackTrace();
            try {
                resourceResponse.getWriter().write(
                    JSONFactoryUtil.createJSONObject()
                        .put("error", "Unable to fetch related folder: " + e.getMessage())
                        .toString()
                );
            } catch (IOException ioException) {
                ioException.printStackTrace();
            }
        }

        return false;
    }
}
