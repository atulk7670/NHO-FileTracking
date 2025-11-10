package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.document.library.kernel.service.DLFileVersionLocalServiceUtil;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.workflow.WorkflowConstants;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.util.Comparator;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=discard/changes/url"
    },
    service = MVCResourceCommand.class
)
public class DiscardDraftChanges implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long fileEntryId = ParamUtil.getLong(resourceRequest, "fileEntryId");
        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();

        try {
            // Step 1: Get all versions
            List<DLFileVersion> versions =
                DLFileVersionLocalServiceUtil.getFileVersions(fileEntryId, WorkflowConstants.STATUS_ANY);

            if (versions == null || versions.isEmpty()) {
                responseJSON.put("status", "error");
                responseJSON.put("message", "No versions found for this file.");
                resourceResponse.getWriter().write(responseJSON.toString());
                return false;
            }

            // Step 2: Sort versions in descending order (latest first)
            versions.sort(Comparator.comparing(DLFileVersion::getVersion).reversed());

            System.out.println("------Total Versions: " + versions.size());
            for (DLFileVersion version : versions) {
                System.out.println("Version: " + version.getVersion() +
                                   ", Status: " + version.getStatus());
            }

            // Step 3: Delete the latest two versions if they exist
            int deleteCount = 0;
            for (int i = 0; i < versions.size() && deleteCount < 2; i++) {
                DLFileVersion version = versions.get(i);
                System.out.println("Checking version: " + version.getVersion());

                // Optional: You can limit to draft versions only
                if (version.getStatus() == WorkflowConstants.STATUS_DRAFT ||
                    version.getStatus() == WorkflowConstants.STATUS_PENDING) {

                    DLFileVersionLocalServiceUtil.deleteDLFileVersion(version);
                    System.out.println("Deleted version: " + version.getVersion());
                    deleteCount++;
                }
            }

            // Step 4: Cancel checkout (unlock document)
            DLAppServiceUtil.cancelCheckOut(fileEntryId);

            responseJSON.put("status", "success");
            responseJSON.put("message", "Latest two draft versions deleted successfully.");

        } catch (Exception e) {
            e.printStackTrace();
            responseJSON.put("status", "error");
            responseJSON.put("message", e.getMessage());
        }

        try {
            resourceResponse.getWriter().write(responseJSON.toString());
        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
