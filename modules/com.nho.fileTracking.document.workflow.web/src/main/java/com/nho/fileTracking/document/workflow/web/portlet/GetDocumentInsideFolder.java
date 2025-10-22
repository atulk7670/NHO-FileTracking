package com.nho.fileTracking.document.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.document.workflow.web.constants.ComNhoFileTrackingDocumentWorkflowWebPortletKeys;

import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTWORKFLOWWEB,
                "mvc.command.name=get/document/inside/folder"
        },
        service = MVCResourceCommand.class
)
public class GetDocumentInsideFolder implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		
		long folderId = ParamUtil.getLong(resourceRequest, "folderId");
		
		  JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
	      JSONArray documentsArray = JSONFactoryUtil.createJSONArray();

	        try {
	        	
	        	 List<DLFileEntry> myFiles = DLFileEntryLocalServiceUtil.getFileEntries(
	                     themeDisplay.getScopeGroupId(),
	                     folderId
	             );

	            for (DLFileEntry fileEntry : myFiles) {
	                JSONObject docObj = JSONFactoryUtil.createJSONObject();
	                docObj.put("fileEntryId", fileEntry.getFileEntryId());
	                docObj.put("title", fileEntry.getTitle());
	                documentsArray.put(docObj);
	            }

	            responseJSON.put("documents", documentsArray);

	        } catch (Exception e) {
	            e.printStackTrace();
	            responseJSON.put("documents", JSONFactoryUtil.createJSONArray());
	        }

	        try {
	            resourceResponse.setContentType("application/json");
	            resourceResponse.getWriter().write(responseJSON.toString());
	        } catch (Exception e) {
	            throw new PortletException(e);
	        }

	        return false;
	    }
	

	}