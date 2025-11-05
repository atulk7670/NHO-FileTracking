package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.IOException;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
                "mvc.command.name=get/file/history/url"
        },
        service = MVCResourceCommand.class
)
public class GetFileHistoryResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		 long folderId = ParamUtil.getLong(resourceRequest, "folderId");
		 
		 JSONArray allHistory = comNhoFileTrackingCommonsUtil.getApi(resourceRequest, comNhoFileTrackingCommonsUtil.constantsUtil("history"));
			
		 // Filter based on folderId
	        JSONArray filteredHistory = JSONFactoryUtil.createJSONArray();
	        if (allHistory != null) {
	            for (int i = 0; i < allHistory.length(); i++) {
	                JSONObject historyItem = allHistory.getJSONObject(i);

	                if (historyItem.has("folderId") && historyItem.getLong("folderId") == folderId) {
	                    filteredHistory.put(historyItem);
	                }
	            }
	        }

	        // Prepare JSON response object
	        JSONObject responseObj = JSONFactoryUtil.createJSONObject();
	        responseObj.put("history", filteredHistory);

	        System.out.println("---- Filtered Folder History ---- " + responseObj);

	        try {
	            resourceResponse.setContentType("application/json");
	            resourceResponse.getWriter().write(responseObj.toString());
	        } catch (IOException e) {
	            e.printStackTrace();
	        }

		 
		return false;
	}
	
	@Reference
	ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;


}
